return (function(...)
    local k = {
    }
    k.MODE_OFF = 1
    k.MODE_PAN_FOLLOW = 2
    k.MODE_LOCK = 3
    k.MODE_FPV = 4
    k.MODE_PAN_TILT_FOLLOW = 5
    k.MODE_VORTEX = 6
    k.MODE_NAMES = {
        "Off",
        "Pan Follow",
        "Lock",
        "FPV",
        "Pan + Tilt Follow",
        "Vortex",
    }
    k.MODE_DESCRIPTIONS = {
        [1] = "Gimbal disabled",
        [2] = "Yaw follows movement, pitch and roll stabilized.\
        Best for: walking shots, turning corners.\
        This is the DEFAULT mode on most professional gimbals.",
        [3] = "All axes locked to current direction.\
        Camera stays pointing the same way regardless of movement.\
        Best for: tracking a fixed point, interviews.",
        [4] = "All axes follow movement freely.\
        Minimal stabilization, maximum responsiveness.\
        Best for: dynamic shots, racing, action scenes.",
        [5] = "Yaw and pitch follow movement, roll stabilized.\
        Best for: looking up/down while walking, exploring environments.",
        [6] = "Continuous 360-degree roll while following pan and tilt.\
        Creative inception-style spinning effect.",
    }
    local I = {
        pitch = 0,
        yaw = 0,
        roll = 0,
        height = 0,
        heightOffset = 0,
        dolly = 0,
        crane = 0,
        orbitX = 0,
        orbitZ = 0,
    }
    local n = {
        pitch = 0,
        yaw = 0,
        roll = 0,
        height = 0,
        heightOffset = 0,
        dolly = 0,
        crane = 0,
        orbitX = 0,
        orbitZ = 0,
    }
    local m = {
        currentPitch = 0,
        currentYaw = 0,
        currentRoll = 0,
        velocityPitch = 0,
        velocityYaw = 0,
        velocityRoll = 0,
        currentHeight = 0,
        heightVelocity = 0,
        floatTime = 0,
        floatOffset = 0,
        modeIndex = 2,
        refPitch = 0,
        refYaw = 0,
        refRoll = 0,
        motorPitch = 0,
        motorYaw = 0,
        motorRoll = 0,
        motorVelPitch = 0,
        motorVelYaw = 0,
        motorVelRoll = 0,
        accumPitch = 0,
        accumYaw = 0,
        accumRoll = 0,
        deadzoneExceededPitch = false,
        deadzoneExceededYaw = false,
        vortexAngle = 0,
        trickActive = false,
        trickType = nil,
        trickProgress = 0,
        trickStartRoll = 0,
        trickTargetRoll = 0,
        trickRollOffset = 0,
        inceptionSpeed = 0,
        inceptionDirection = 1,
        arcPanDirection = 0,
        arcTiltDirection = 0,
        arcRollDirection = 0,
        arcOrbitDirection = 0,
        arcDollyDirection = 0,
        arcCraneDirection = 0,
        arcPanVelocity = 0,
        arcTiltVelocity = 0,
        arcRollVelocity = 0,
        arcOrbitVelocity = 0,
        arcDollyVelocity = 0,
        arcCraneVelocity = 0,
        arcPanOffset = 0,
        arcTiltOffset = 0,
        arcRollOffset = 0,
        arcOrbitAngle = 0,
        arcDollyOffset = 0,
        arcCraneOffset = 0,
    }
    local V = math.abs
    local o = math.min
    local W = math.max
    local t = math.sin
    local F = math.cos
    local L = math.rad
    local e = math.deg
    local U = math.pow
    local function X(k)
        while k > 180 do
            k = k - 360
        end
        while k < -180 do
            k = k + 360
        end
        return k
    end
    local function i(k)
        if k < 0.5 then
            return ((4 * k) * k) * k
        else
            return 1 - U(-2 * k + 2, 3) / 2
        end
    end
    local function B(k)
        local I = 1.70158
        local n = I + 1
        return (1 + n * U(k - 1, 3)) + I * U(k - 1, 2)
    end
    local function f(k, I, n, m, V, o)
        local W = I - k
        local t = W * m
        n = n + t * o
        n = n * V
        k = k + n * o
        return k, n
    end
    local function r(k, I, n, m, V)
        local o = m * 6
        local W = 2 * o
        local t = o * o
        local F = I - k
        local L = t * F - W * n
        n = n + L * V
        k = k + n * V
        return k, n
    end
    local function R(k, I, n, m, o)
        k = k + n
        local W = false
        if V(k) >= m then
            I = true
            W = true
        end
        if I then
            k = k * (1 - o * 2)
            if V(k) < m * 0.3 then
                I = false
            end
            W = true
        end
        return W, k, I
    end
    local function G(k, I, n, m, V, t)
        local F = I * n
        if I ~= 0 then
            local I = m * t
            if k < F then
                k = o(k + I, F)
            else
                k = W(k - I, F)
            end
        else
            local I = V * t
            if k > 0 then
                k = W(0, k - I)
            elseif k < 0 then
                k = o(0, k + I)
            end
        end
        return k
    end
    local function Q(I, n, t)
        local F = m
        local L = F.modeIndex
        if L == k.MODE_OFF then
            return 0, 0, 0
        end
        local e = I.gimbalMotorSpeed or 3
        local U = I.gimbalDeadzoneAngle or 3
        local X = I.gimbalPanSmoothing or 0.5
        local i = I.gimbalTiltSmoothing or 0.5
        local B = I.gimbalPanLimit or 120
        local f = I.gimbalTiltLimit or 45
        local G = I.gimbalHorizonLock or false
        local Q = n.pitch
        local T = n.yaw
        local K = n.roll
        local u = 0
        local E = 0
        local P = 0
        if L == k.MODE_PAN_FOLLOW then
            local k, I, n = R(F.accumYaw, F.deadzoneExceededYaw, T, U, t)
            F.accumYaw = I
            F.deadzoneExceededYaw = n
            if k then
                F.refYaw = F.refYaw + T * X
            end
            F.accumPitch = F.accumPitch + Q
            if V(F.accumPitch) > U * 3 then
                F.refPitch = F.refPitch + (Q * i) * 0.15
                F.accumPitch = F.accumPitch * (1 - t * 1)
            end
            u = F.refPitch
            E = F.refYaw
            P = 0
        elseif L == k.MODE_LOCK then
            F.accumPitch = F.accumPitch + Q
            F.accumYaw = F.accumYaw + T
            if V(F.accumPitch) > U * 4 then
                F.refPitch = F.refPitch + (Q * i) * 0.1
                F.accumPitch = F.accumPitch * (1 - t * 0.8)
            end
            if V(F.accumYaw) > U * 4 then
                F.refYaw = F.refYaw + (T * X) * 0.1
                F.accumYaw = F.accumYaw * (1 - t * 0.8)
            end
            u = F.refPitch
            E = F.refYaw
            P = 0
        elseif L == k.MODE_FPV then
            local k, I, n = R(F.accumYaw, F.deadzoneExceededYaw, T, U * 0.5, t)
            F.accumYaw = I
            F.deadzoneExceededYaw = n
            local m, V, o = R(F.accumPitch, F.deadzoneExceededPitch, Q, U * 0.5, t)
            F.accumPitch = V
            F.deadzoneExceededPitch = o
            F.refYaw = F.refYaw + T * X
            F.refPitch = F.refPitch + Q * i
            if G then
                P = 0
            else
                F.refRoll = F.refRoll + K * 0.7
                F.refRoll = F.refRoll * (1 - t * 0.5)
                P = F.refRoll
            end
            u = F.refPitch
            E = F.refYaw
        elseif L == k.MODE_PAN_TILT_FOLLOW then
            local k, I, n = R(F.accumYaw, F.deadzoneExceededYaw, T, U, t)
            F.accumYaw = I
            F.deadzoneExceededYaw = n
            if k then
                F.refYaw = F.refYaw + T * X
            end
            local m, V, o = R(F.accumPitch, F.deadzoneExceededPitch, Q, U, t)
            F.accumPitch = V
            F.deadzoneExceededPitch = o
            if m then
                F.refPitch = F.refPitch + Q * i
            end
            u = F.refPitch
            E = F.refYaw
            P = 0
        elseif L == k.MODE_VORTEX then
            local k, n, m = R(F.accumYaw, F.deadzoneExceededYaw, T, U, t)
            F.accumYaw = n
            F.deadzoneExceededYaw = m
            if k then
                F.refYaw = F.refYaw + T * X
            end
            local V, o, W = R(F.accumPitch, F.deadzoneExceededPitch, Q, U, t)
            F.accumPitch = o
            F.deadzoneExceededPitch = W
            if V then
                F.refPitch = F.refPitch + Q * i
            end
            local L = I.gimbalVortexSpeed or 90
            F.vortexAngle = F.vortexAngle + L * t
            if F.vortexAngle > 360 then
                F.vortexAngle = F.vortexAngle - 360
            end
            if F.vortexAngle < -360 then
                F.vortexAngle = F.vortexAngle + 360
            end
            u = F.refPitch
            E = F.refYaw
            P = F.vortexAngle
        end
        u = W(-f, o(f, u))
        E = W(-B, o(B, E))
        if V(F.refPitch) > f then
            F.refPitch = W(-f, o(f, F.refPitch))
        end
        if V(F.refYaw) > B then
            F.refYaw = W(-B, o(B, F.refYaw))
        end
        local Z = e
        if L == k.MODE_FPV then
            Z = e * 1.5
        end
        F.motorPitch, F.motorVelPitch = r(F.motorPitch, u, F.motorVelPitch, Z, t)
        F.motorYaw, F.motorVelYaw = r(F.motorYaw, E, F.motorVelYaw, Z, t)
        if L == k.MODE_VORTEX then
            F.motorRoll, F.motorVelRoll = r(F.motorRoll, P, F.motorVelRoll, Z * 0.8, t)
        else
            F.motorRoll, F.motorVelRoll = r(F.motorRoll, P, F.motorVelRoll, Z, t)
        end
        local y
        if L == k.MODE_FPV and G then
            y = -K - F.motorRoll
        elseif L == k.MODE_VORTEX then
            y = F.motorRoll
        else
            y = -F.motorRoll
        end
        return -F.motorPitch + u, -F.motorYaw + E, y
    end
    function k.recenter()
        m.refPitch = 0
        m.refYaw = 0
        m.refRoll = 0
        m.motorPitch = 0
        m.motorYaw = 0
        m.motorRoll = 0
        m.motorVelPitch = 0
        m.motorVelYaw = 0
        m.motorVelRoll = 0
        m.accumPitch = 0
        m.accumYaw = 0
        m.accumRoll = 0
        m.deadzoneExceededPitch = false
        m.deadzoneExceededYaw = false
        m.vortexAngle = 0
    end
    function k.update(k, V, U, X)
        if not k.gimbalEnabled then
            return I
        end
        local i = m
        local r = n
        r.pitch = 0
        r.yaw = 0
        r.roll = 0
        r.height = 0
        r.heightOffset = 0
        r.dolly = 0
        r.crane = 0
        r.orbitX = 0
        r.orbitZ = 0
        local R = k.gimbalFloatAmount or 0.02
        local T = k.gimbalFloatSpeed or 0.8
        i.floatTime = i.floatTime + X * T
        local K = t(i.floatTime * 1) * 0.6
        local u = t(i.floatTime * 3) * 0.3
        local E = t(i.floatTime * 3.2) * 0.1
        i.floatOffset = ((K + u) + E) * R
        local P = k.gimbalHeightReduction or 0.08
        r.heightOffset = -P + i.floatOffset
        local Z, y, s = Q(k, V, X)
        r.pitch = r.pitch + Z
        r.yaw = r.yaw + y
        r.roll = r.roll + s
        if k.gimbalStabilizeHeight then
            i.currentHeight, i.heightVelocity = f(i.currentHeight, U, i.heightVelocity, k.gimbalHeightSmoothness or 6, k.gimbalHeightDamping or 0.88, X)
            r.height = i.currentHeight - U
        end
        local x = k.gimbalArcAcceleration or 30
        local O = k.gimbalArcDeceleration or 45
        local l = k.gimbalArcPanSpeed or 25
        i.arcPanVelocity = G(i.arcPanVelocity, i.arcPanDirection, l, x, O, X)
        i.arcPanOffset = i.arcPanOffset + i.arcPanVelocity * X
        r.yaw = r.yaw + i.arcPanOffset
        local v = k.gimbalArcTiltSpeed or 20
        i.arcTiltVelocity = G(i.arcTiltVelocity, i.arcTiltDirection, v, x, O, X)
        i.arcTiltOffset = i.arcTiltOffset + i.arcTiltVelocity * X
        i.arcTiltOffset = W(-60, o(60, i.arcTiltOffset))
        r.pitch = r.pitch + i.arcTiltOffset
        local Y = k.gimbalArcRollSpeed or 30
        i.arcRollVelocity = G(i.arcRollVelocity, i.arcRollDirection, Y, x, O, X)
        i.arcRollOffset = i.arcRollOffset + i.arcRollVelocity * X
        r.roll = r.roll + i.arcRollOffset
        local p = k.gimbalArcOrbitSpeed or 15
        i.arcOrbitVelocity = G(i.arcOrbitVelocity, i.arcOrbitDirection, p, x, O, X)
        i.arcOrbitAngle = i.arcOrbitAngle + L(i.arcOrbitVelocity * X)
        local d = k.gimbalArcOrbitRadius or 0.5
        r.orbitX = t(i.arcOrbitAngle) * d
        r.orbitZ = (1 - F(i.arcOrbitAngle)) * d
        r.yaw = r.yaw - e(i.arcOrbitAngle) * 0.5
        local H = k.gimbalArcDollySpeed or 0.5
        i.arcDollyVelocity = G(i.arcDollyVelocity, i.arcDollyDirection, H, x * 0.1, O * 0.1, X)
        i.arcDollyOffset = i.arcDollyOffset + i.arcDollyVelocity * X
        r.dolly = i.arcDollyOffset
        local D = k.gimbalArcCraneSpeed or 0.3
        i.arcCraneVelocity = G(i.arcCraneVelocity, i.arcCraneDirection, D, x * 0.1, O * 0.1, X)
        i.arcCraneOffset = i.arcCraneOffset + i.arcCraneVelocity * X
        r.crane = i.arcCraneOffset
        local A = k.gimbalTrickSpeed or 2
        if i.trickActive then
            if i.trickType == "inception" then
                local I = k.gimbalInceptionSpeed or 45
                i.inceptionSpeed = i.inceptionSpeed + (X * I) * 0.5
                i.inceptionSpeed = o(i.inceptionSpeed, I)
                i.trickRollOffset = i.trickRollOffset + (i.inceptionSpeed * i.inceptionDirection) * X
                if i.trickRollOffset > 360 then
                    i.trickRollOffset = i.trickRollOffset - 360
                end
                if i.trickRollOffset < -360 then
                    i.trickRollOffset = i.trickRollOffset + 360
                end
            else
                i.trickProgress = i.trickProgress + X * A
                if i.trickProgress >= 1 then
                    i.trickProgress = 1
                    i.trickRollOffset = i.trickTargetRoll
                    i.trickActive = false
                    i.trickType = nil
                else
                    local k = B(i.trickProgress)
                    i.trickRollOffset = i.trickStartRoll + (i.trickTargetRoll - i.trickStartRoll) * k
                end
            end
        end
        r.roll = r.roll + i.trickRollOffset
        return r
    end
    function k.arcPanLeft()
        m.arcPanDirection = -1
    end
    function k.arcPanRight()
        m.arcPanDirection = 1
    end
    function k.arcPanStop()
        m.arcPanDirection = 0
    end
    function k.arcPanSet(k)
        m.arcPanDirection = k
    end
    function k.arcTiltUp()
        m.arcTiltDirection = 1
    end
    function k.arcTiltDown()
        m.arcTiltDirection = -1
    end
    function k.arcTiltStop()
        m.arcTiltDirection = 0
    end
    function k.arcTiltSet(k)
        m.arcTiltDirection = k
    end
    function k.arcRollLeft()
        m.arcRollDirection = -1
    end
    function k.arcRollRight()
        m.arcRollDirection = 1
    end
    function k.arcRollStop()
        m.arcRollDirection = 0
    end
    function k.arcRollSet(k)
        m.arcRollDirection = k
    end
    function k.arcOrbitLeft()
        m.arcOrbitDirection = -1
    end
    function k.arcOrbitRight()
        m.arcOrbitDirection = 1
    end
    function k.arcOrbitStop()
        m.arcOrbitDirection = 0
    end
    function k.arcOrbitSet(k)
        m.arcOrbitDirection = k
    end
    function k.arcDollyForward()
        m.arcDollyDirection = 1
    end
    function k.arcDollyBack()
        m.arcDollyDirection = -1
    end
    function k.arcDollyStop()
        m.arcDollyDirection = 0
    end
    function k.arcDollySet(k)
        m.arcDollyDirection = k
    end
    function k.arcCraneUp()
        m.arcCraneDirection = 1
    end
    function k.arcCraneDown()
        m.arcCraneDirection = -1
    end
    function k.arcCraneStop()
        m.arcCraneDirection = 0
    end
    function k.arcCraneSet(k)
        m.arcCraneDirection = k
    end
    function k.arcResetAll()
        m.arcPanDirection = 0
        m.arcTiltDirection = 0
        m.arcRollDirection = 0
        m.arcOrbitDirection = 0
        m.arcDollyDirection = 0
        m.arcCraneDirection = 0
        m.arcPanVelocity = 0
        m.arcTiltVelocity = 0
        m.arcRollVelocity = 0
        m.arcOrbitVelocity = 0
        m.arcDollyVelocity = 0
        m.arcCraneVelocity = 0
        m.arcPanOffset = 0
        m.arcTiltOffset = 0
        m.arcRollOffset = 0
        m.arcOrbitAngle = 0
        m.arcDollyOffset = 0
        m.arcCraneOffset = 0
    end
    function k.getArcState()
        return {
            pan = {
                dir = m.arcPanDirection,
                vel = m.arcPanVelocity,
                offset = m.arcPanOffset,
            },
            tilt = {
                dir = m.arcTiltDirection,
                vel = m.arcTiltVelocity,
                offset = m.arcTiltOffset,
            },
            roll = {
                dir = m.arcRollDirection,
                vel = m.arcRollVelocity,
                offset = m.arcRollOffset,
            },
            orbit = {
                dir = m.arcOrbitDirection,
                vel = m.arcOrbitVelocity,
                angle = m.arcOrbitAngle,
            },
            dolly = {
                dir = m.arcDollyDirection,
                vel = m.arcDollyVelocity,
                offset = m.arcDollyOffset,
            },
            crane = {
                dir = m.arcCraneDirection,
                vel = m.arcCraneVelocity,
                offset = m.arcCraneOffset,
            },
        }
    end
    function k.trickRoll90Left()
        m.trickActive = true
        m.trickType = "roll90L"
        m.trickProgress = 0
        m.trickStartRoll = m.trickRollOffset
        m.trickTargetRoll = m.trickRollOffset - 90
    end
    function k.trickRoll90Right()
        m.trickActive = true
        m.trickType = "roll90R"
        m.trickProgress = 0
        m.trickStartRoll = m.trickRollOffset
        m.trickTargetRoll = m.trickRollOffset + 90
    end
    function k.trickRoll180()
        m.trickActive = true
        m.trickType = "roll180"
        m.trickProgress = 0
        m.trickStartRoll = m.trickRollOffset
        m.trickTargetRoll = m.trickRollOffset + 180
    end
    function k.trickRoll360()
        m.trickActive = true
        m.trickType = "roll360"
        m.trickProgress = 0
        m.trickStartRoll = m.trickRollOffset
        m.trickTargetRoll = m.trickRollOffset + 360
    end
    function k.trickInception(I)
        if m.trickType == "inception" then
            k.trickReset()
        else
            m.trickActive = true
            m.trickType = "inception"
            m.inceptionSpeed = 0
            m.inceptionDirection = I or 1
        end
    end
    function k.trickReset()
        m.trickActive = true
        m.trickType = "reset"
        m.trickProgress = 0
        m.trickStartRoll = m.trickRollOffset
        m.trickTargetRoll = 0
        m.inceptionSpeed = 0
    end
    function k.isTrickActive()
        return m.trickActive
    end
    function k.getTrickType()
        return m.trickType
    end
    function k.getTrickRollOffset()
        return m.trickRollOffset
    end
    function k.getState()
        return m
    end
    function k.getModeIndex()
        return m.modeIndex
    end
    function k.getModeName()
        return k.MODE_NAMES[m.modeIndex] or "Off"
    end
    function k.getModeDescription(I)
        return k.MODE_DESCRIPTIONS[I or m.modeIndex] or ""
    end
    function k.setModeIndex(I)
        if I >= 1 and I <= #k.MODE_NAMES then
            m.modeIndex = I
            k.recenter()
        end
    end
    function k.setMode(I)
        if I == "pan_follow" or I == "follow" then
            m.modeIndex = k.MODE_PAN_FOLLOW
        elseif I == "lock" then
            m.modeIndex = k.MODE_LOCK
        elseif I == "fpv" or I == "free" then
            m.modeIndex = k.MODE_FPV
        elseif I == "pan_tilt" or I == "pan_tilt_follow" or I == "pov" then
            m.modeIndex = k.MODE_PAN_TILT_FOLLOW
        elseif I == "vortex" then
            m.modeIndex = k.MODE_VORTEX
        elseif I == "off" then
            m.modeIndex = k.MODE_OFF
        end
        k.recenter()
    end
    function k.cycleMode()
        local I = {
            k.MODE_PAN_FOLLOW,
            k.MODE_LOCK,
            k.MODE_FPV,
            k.MODE_PAN_TILT_FOLLOW,
            k.MODE_VORTEX,
        }
        local n = 1
        for k, I in ipairs(I) do
            if I == m.modeIndex then
                n = k
                break
            end
        end
        n = n % #I + 1
        m.modeIndex = I[n]
        k.recenter()
        return k.MODE_NAMES[m.modeIndex]
    end
    function k.setVortexDirection(k)
        local I = V(m.vortexAngle > 0 and 1 or -1)
    end
    function k.reset()
        m.currentPitch = 0
        m.currentYaw = 0
        m.currentRoll = 0
        m.velocityPitch = 0
        m.velocityYaw = 0
        m.velocityRoll = 0
        m.currentHeight = 0
        m.heightVelocity = 0
        m.floatTime = 0
        m.floatOffset = 0
        m.trickActive = false
        m.trickType = nil
        m.trickProgress = 0
        m.trickRollOffset = 0
        m.inceptionSpeed = 0
        m.vortexAngle = 0
        k.recenter()
        k.arcResetAll()
    end
    return k
end)(...)