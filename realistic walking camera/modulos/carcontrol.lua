return (function(...)
    local V = {
    }
    local n = false
    local z = require("modulos/gamemode")
    local f = {
        hideOwnDriver = true,
        hideOtherDrivers = false,
        applyHandbrake = true,
        handbrakeStrength = 1,
        blockGameInputs = false,
        enterDistance = 3,
        exitKey = 69,
        gamepadButton = ac.GamepadButton.Y,
        gamepadIndex = 0,
    }
    if n then
        ac.log("CarControl: Module loaded v4 with GameMode integration")
    end
    local j = {
        isOutsideCar = false,
        controls = nil,
        exitedCarPosition = nil,
        characterPosition = nil,
        lastInputTime = 0,
        inputCooldown = 0.5,
        prevYButtonState = false,
        prevEKeyState = false,
    }
    local function Y()
        local V = ac.getSim()
        return V and V.carsCount or 1
    end
    local function i()
        local V = ac.getCar(0)
        if not V or not V.position then
            return math.huge
        end
        if j.characterPosition then
            local n = j.characterPosition.x - V.position.x
            local z = j.characterPosition.y - V.position.y
            local f = j.characterPosition.z - V.position.z
            return math.sqrt((n * n + z * z) + f * f)
        end
        if V.distanceToCamera then
            return V.distanceToCamera
        end
        local n = ac.getCameraPosition()
        if n then
            local z = n.x - V.position.x
            local f = n.y - V.position.y
            local j = n.z - V.position.z
            return math.sqrt((z * z + f * f) + j * j)
        end
        return math.huge
    end
    local function s()
        if not z.shouldOverrideControls() then
            if n then
                ac.log("CarControl: Skipping control override (game mode restriction)")
            end
            return
        end
        j.controls = ac.overrideCarControls()
        if j.controls then
            if n then
                ac.log("CarControl: Control override started")
            end
            j.controls.steer = 0
            j.controls.gas = 0
            j.controls.brake = 0
            j.controls.clutch = 1
            if f.applyHandbrake and z.shouldApplyHandbrake() then
                j.controls.handbrake = f.handbrakeStrength
            else
                j.controls.handbrake = 0
            end
        else
            ac.log("CarControl: ERROR - ac.overrideCarControls() returned nil!")
        end
    end
    local function S()
        if j.controls then
            if n then
                ac.log("CarControl: Releasing control override")
            end
            j.controls.handbrake = 0
            j.controls = nil
        end
    end
    local function e()
        if not j.isOutsideCar then
            return
        end
        if not z.shouldOverrideControls() then
            return
        end
        if not j.controls then
            j.controls = ac.overrideCarControls()
        end
        if j.controls then
            j.controls.steer = 0
            j.controls.gas = 0
            j.controls.brake = 0
            j.controls.clutch = 1
            if f.applyHandbrake and z.shouldApplyHandbrake() then
                j.controls.handbrake = f.handbrakeStrength
            end
        end
    end
    local function v()
        if not z.shouldChangeDriverVisibility() then
            if n then
                ac.log("CarControl: Skipping driver hide (game mode restriction)")
            end
            return
        end
        ac.setDriverVisible(0, false)
        if n then
            ac.log("CarControl: Driver 0 hidden with ac.setDriverVisible")
        end
        if z.isDriverHideLocalOnly() then
            if n then
                ac.log("CarControl: Online mode - only local driver hidden, others always visible")
            end
            return
        end
        if f.hideOtherDrivers then
            local V = Y()
            for V = 1, V - 1, 1 do
                ac.setDriverVisible(V, false)
            end
            if n then
                ac.log("CarControl: Other drivers hidden")
            end
        end
    end
    local function Z()
        if not z.shouldChangeDriverVisibility() then
            if n then
                ac.log("CarControl: Skipping driver show (game mode restriction)")
            end
            return
        end
        if n then
            ac.log("CarControl: Showing all drivers with ac.setDriverVisible")
        end
        local V = Y()
        for V = 1, V - 1, 1 do
            ac.setDriverVisible(V, true)
        end
        ac.setDriverVisible(0, false)
    end
    function V.exitCar()
        if j.isOutsideCar then
            return false
        end
        local V, f = z.canExitCar()
        if not V then
            ac.log("CarControl: Cannot exit car - " .. (f or "unknown reason"))
            return false, f
        end
        if n then
            ac.log("CarControl: === EXIT CAR === (mode: " .. (z.getModeDisplayName() .. ")"))
        end
        local Y = ac.getCar(0)
        if Y and Y.position then
            j.exitedCarPosition = Y.position:clone()
        end
        j.isOutsideCar = true
        z.markStateChange()
        v()
        return true
    end
    function V.enterCar()
        if not j.isOutsideCar then
            return false
        end
        if n then
            ac.log("CarControl: === ENTER CAR === (mode: " .. (z.getModeDisplayName() .. ")"))
        end
        j.isOutsideCar = false
        z.markStateChange()
        Z()
        j.exitedCarPosition = nil
        return true
    end
    function V.canEnterCar()
        if not j.isOutsideCar then
            return false
        end
        local V = i()
        return V <= f.enterDistance
    end
    function V.toggle()
        if j.isOutsideCar then
            return V.enterCar()
        else
            return V.exitCar()
        end
    end
    local B = nil
    local I = nil
    function V.checkInput()
        local Y = os.clock()
        local s = V.canEnterCar()
        if n and (j.isOutsideCar ~= B or s ~= I) then
            B = j.isOutsideCar
            I = s
            local V = i()
            ac.log(string.format("CarControl: isOutside=%s, distance=%.1fm, canEnter=%s", tostring(j.isOutsideCar), V, tostring(s)))
        elseif not n then
            B = j.isOutsideCar
            I = s
        end
        if Y - j.lastInputTime < j.inputCooldown then
            return false, nil
        end
        local S = ui.keyboardButtonPressed(f.exitKey) or ac.isKeyDown(f.exitKey)
        local e = S and not j.prevEKeyState
        j.prevEKeyState = S
        local v = false
        if ac.isGamepadButtonPressed then
            v = ac.isGamepadButtonPressed(f.gamepadIndex, f.gamepadButton)
        end
        local Z = v and not j.prevYButtonState
        j.prevYButtonState = v
        local U = e or Z
        if U then
            j.lastInputTime = Y
            if j.isOutsideCar then
                if V.canEnterCar() then
                    if n then
                        ac.log("CarControl: Input detected - ENTER (distance OK)")
                    end
                    return true, "enter"
                else
                    if n then
                        ac.log("CarControl: Input detected - TOO FAR (distance: " .. (string.format("%.1f", i()) .. "m)"))
                    end
                    return false, "too_far"
                end
            else
                local V, f = z.canExitCar()
                if V then
                    if n then
                        ac.log("CarControl: Input detected - EXIT")
                    end
                    return true, "exit"
                else
                    if n then
                        ac.log("CarControl: Input detected - EXIT BLOCKED: " .. (f or "unknown"))
                    end
                    return false, "blocked", f
                end
            end
        end
        return false, nil
    end
    function V.update(V)
        z.update(V)
    end
    function V.shouldBlockGameInputs()
        return j.isOutsideCar and f.blockGameInputs
    end
    function V.isOutsideCar()
        return j.isOutsideCar
    end
    function V.isInsideCar()
        return not j.isOutsideCar
    end
    function V.getDistanceToCar()
        return i()
    end
    function V.getHideOwnDriver()
        return f.hideOwnDriver
    end
    function V.setHideOwnDriver(V)
        f.hideOwnDriver = V
    end
    function V.getHideOtherDrivers()
        return f.hideOtherDrivers
    end
    function V.setHideOtherDrivers(V)
        f.hideOtherDrivers = V
    end
    function V.getApplyHandbrake()
        return f.applyHandbrake
    end
    function V.setApplyHandbrake(V)
        f.applyHandbrake = V
    end
    function V.getHandbrakeStrength()
        return f.handbrakeStrength
    end
    function V.setHandbrakeStrength(V)
        f.handbrakeStrength = math.max(0, math.min(1, V))
    end
    function V.getBlockGameInputs()
        return f.blockGameInputs
    end
    function V.setBlockGameInputs(V)
        f.blockGameInputs = V
    end
    function V.getEnterDistance()
        return f.enterDistance
    end
    function V.setEnterDistance(V)
        f.enterDistance = math.max(1, math.min(20, V))
    end
    function V.getGamepadIndex()
        return f.gamepadIndex
    end
    function V.setGamepadIndex(V)
        f.gamepadIndex = math.max(0, math.floor(V))
    end
    function V.getCurrentGameMode()
        return z.getCurrentMode()
    end
    function V.getGameModeDisplayName()
        return z.getModeDisplayName()
    end
    function V.isReplayMode()
        return z.getCurrentMode() == z.Mode.REPLAY
    end
    function V.isPracticeMode()
        return z.getCurrentMode() == z.Mode.PRACTICE
    end
    function V.isOnlineMode()
        return z.getCurrentMode() == z.Mode.ONLINE
    end
    function V.getMaxExitSpeed()
        return z.getMaxExitSpeedKmh()
    end
    function V.setMaxExitSpeed(V)
        z.setMaxExitSpeedKmh(V)
    end
    function V.getOnlineAllowed()
        return z.getOnlineAllowed()
    end
    function V.setOnlineAllowed(V)
        z.setOnlineAllowed(V)
    end
    function V.getOnlineMaxRadius()
        return z.getOnlineMaxRadius()
    end
    function V.setOnlineMaxRadius(V)
        z.setOnlineMaxRadius(V)
    end
    function V.setCharacterPosition(V)
        j.characterPosition = V
    end
    function V.isInInputTransition()
        return z.isInInputTransition()
    end
    function V.getTransitionDeadZone()
        return z.getTransitionDeadZone()
    end
    function V.getGameModeDebugInfo()
        return z.getDebugInfo()
    end
    function V.loadConfig(V)
        if not V then
            return
        end
        if V.carControlHideOwnDriver ~= nil then
            f.hideOwnDriver = V.carControlHideOwnDriver
        end
        if V.carControlHideOtherDrivers ~= nil then
            f.hideOtherDrivers = V.carControlHideOtherDrivers
        end
        if V.carControlApplyHandbrake ~= nil then
            f.applyHandbrake = V.carControlApplyHandbrake
        end
        if V.carControlHandbrakeStrength then
            f.handbrakeStrength = V.carControlHandbrakeStrength
        end
        if V.carControlBlockGameInputs ~= nil then
            f.blockGameInputs = V.carControlBlockGameInputs
        end
        if V.carControlEnterDistance then
            f.enterDistance = V.carControlEnterDistance
        end
        if V.carControlGamepadIndex then
            f.gamepadIndex = V.carControlGamepadIndex
        end
        z.loadConfig(V)
    end
    function V.getFullConfig()
        local V = {
            carControlHideOwnDriver = f.hideOwnDriver,
            carControlHideOtherDrivers = f.hideOtherDrivers,
            carControlApplyHandbrake = f.applyHandbrake,
            carControlHandbrakeStrength = f.handbrakeStrength,
            carControlBlockGameInputs = f.blockGameInputs,
            carControlEnterDistance = f.enterDistance,
            carControlGamepadIndex = f.gamepadIndex,
        }
        local n = z.getFullConfig()
        for n, z in pairs(n) do
            V[n] = z
        end
        return V
    end
    function V.reset()
        if j.isOutsideCar then
            V.enterCar()
        end
    end
    function V.cleanup()
        V.reset()
    end
    ac.onRelease(function()
        V.cleanup()
    end)
    return V
end)(...)