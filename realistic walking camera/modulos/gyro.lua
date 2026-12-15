return (function(...)
    local j = {
    }
    local i = vec2(0, 0)
    local h = vec2(0, 0)
    local Q = {
        connected = false,
        controllerType = "None",
        lastGyro = vec3(0, 0, 0),
        smoothedGyro = vec3(0, 0, 0),
        controllerIndex = nil,
        cachedController = nil,
        cacheTime = 0,
        cacheInterval = 0.1,
    }
    local function L()
        for j = 4, 7, 1 do
            local i = ac.getDualSense(j)
            if i and i.connected then
                return j, "DualSense", i
            end
        end
        for j = 4, 7, 1 do
            local i = ac.getDualShock(j)
            if i and i.connected then
                local h = "DualShock"
                if i.type then
                    if i.type == ac.GamepadDualShockType.JoyConLeft then
                        h = "Joy-Con L"
                    elseif i.type == ac.GamepadDualShockType.JoyConRight then
                        h = "Joy-Con R"
                    elseif i.type == ac.GamepadDualShockType.SwitchPro then
                        h = "Switch Pro"
                    end
                end
                return j, h, i
            end
        end
        return nil, "None", nil
    end
    function j.update(j, F)
        if not F.gyroEnabled then
            Q.connected = false
            Q.controllerType = "None"
            Q.cachedController = nil
            return h
        end
        Q.cacheTime = Q.cacheTime + j
        local O = Q.cachedController
        if not O or Q.cacheTime >= Q.cacheInterval then
            Q.cacheTime = 0
            local j, i, F = L()
            if F then
                Q.connected = true
                Q.controllerType = i
                Q.controllerIndex = j
                Q.cachedController = F
                O = F
            else
                Q.connected = false
                Q.controllerType = "None"
                Q.cachedController = nil
                return h
            end
        end
        if not O then
            return h
        end
        local z = O.gyroscope or vec3(0, 0, 0)
        local I = F.gyroDeadzone or 0.02
        if math.abs(z.x) < I then
            z.x = 0
        end
        if math.abs(z.y) < I then
            z.y = 0
        end
        if math.abs(z.z) < I then
            z.z = 0
        end
        local y = F.gyroSmoothing or 0.7
        Q.smoothedGyro.x = Q.smoothedGyro.x + (z.x - Q.smoothedGyro.x) * (1 - y)
        Q.smoothedGyro.y = Q.smoothedGyro.y + (z.y - Q.smoothedGyro.y) * (1 - y)
        Q.smoothedGyro.z = Q.smoothedGyro.z + (z.z - Q.smoothedGyro.z) * (1 - y)
        local A = F.gyroSensitivity or 1
        local S = ((Q.smoothedGyro.x * A) * j) * 60
        local D = ((Q.smoothedGyro.y * A) * j) * 60
        if F.gyroInvertPitch then
            S = -S
        end
        if F.gyroInvertYaw then
            D = -D
        end
        Q.lastGyro = z
        i.x = S
        i.y = D
        return i
    end
    function j.isConnected()
        return Q.connected
    end
    function j.getControllerType()
        return Q.controllerType
    end
    function j.getControllerIndex()
        return Q.controllerIndex
    end
    function j.getRawGyro()
        return Q.lastGyro
    end
    function j.getSmoothedGyro()
        return Q.smoothedGyro
    end
    function j.getControllerInfo()
        if not Q.connected then
            return {
                connected = false,
                type = "None",
                battery = 0,
                charging = false,
            }
        end
        local j, i, h = L()
        if not h then
            return {
                connected = false,
                type = "None",
                battery = 0,
                charging = false,
            }
        end
        return {
            connected = true,
            type = i,
            battery = h.battery or 0,
            charging = h.batteryCharging or false,
            index = j,
        }
    end
    return j
end)(...)