return (function(...)
    local g = {
    }
    g.Mode = {
        REPLAY = "REPLAY",
        PRACTICE = "PRACTICE",
        ONLINE = "ONLINE",
        UNKNOWN = "UNKNOWN",
    }
    local M = {
        onlineAllowed = true,
        onlineDriverHideLocalOnly = true,
        onlineMaxRadius = 50,
        onlineBlockWorldInteraction = true,
        maxExitSpeedKmh = 5,
        inputTransitionDeadZone = 0.15,
        inputTransitionTime = 0.3,
    }
    local U = {
        currentMode = g.Mode.UNKNOWN,
        lastModeCheck = 0,
        modeCheckInterval = 0.5,
        lastStateChangeTime = 0,
        isInTransition = false,
    }
    local function x()
        local M = ac.getSim()
        if not M then
            return g.Mode.UNKNOWN
        end
        if M.isReplayActive or M.isReplayOnlyMode then
            return g.Mode.REPLAY
        end
        if M.isOnlineRace then
            return g.Mode.ONLINE
        end
        return g.Mode.PRACTICE
    end
    function g.update(g)
        local B = os.clock()
        if B - U.lastModeCheck >= U.modeCheckInterval then
            U.lastModeCheck = B
            U.currentMode = x()
        end
        if U.isInTransition then
            local g = B - U.lastStateChangeTime
            if g >= M.inputTransitionTime then
                U.isInTransition = false
            end
        end
    end
    function g.getCurrentMode()
        if U.currentMode == g.Mode.UNKNOWN then
            U.currentMode = x()
        end
        return U.currentMode
    end
    function g.getModeDisplayName()
        local M = g.getCurrentMode()
        if M == g.Mode.REPLAY then
            return "REPLAY"
        elseif M == g.Mode.PRACTICE then
            return "PRACTICE"
        elseif M == g.Mode.ONLINE then
            return "ONLINE"
        else
            return "UNKNOWN"
        end
    end
    function g.canExitCar()
        local M = g.getCurrentMode()
        if M == g.Mode.REPLAY then
            return true, nil
        elseif M == g.Mode.PRACTICE then
            return g.isSpeedSafeForExit()
        elseif M == g.Mode.ONLINE then
            return g.isSpeedSafeForExit()
        end
        return false, "Unknown game mode"
    end
    function g.isSpeedSafeForExit()
        local g = ac.getCar(0)
        if not g then
            return false, "Cannot detect car"
        end
        local U = g.speedKmh or 0
        if U > M.maxExitSpeedKmh then
            return false, string.format("Speed too high (%.0f km/h > %.0f km/h)", U, M.maxExitSpeedKmh)
        end
        return true, nil
    end
    function g.shouldApplyPhysics()
        local M = g.getCurrentMode()
        if M == g.Mode.REPLAY then
            return false
        end
        return true
    end
    function g.shouldChangeDriverVisibility()
        local M = g.getCurrentMode()
        if M == g.Mode.REPLAY then
            return false
        end
        return true
    end
    function g.isDriverHideLocalOnly()
        local U = g.getCurrentMode()
        return U == g.Mode.ONLINE and M.onlineDriverHideLocalOnly
    end
    function g.shouldApplyHandbrake()
        local M = g.getCurrentMode()
        if M == g.Mode.REPLAY then
            return false
        end
        return true
    end
    function g.shouldOverrideControls()
        local M = g.getCurrentMode()
        if M == g.Mode.REPLAY then
            return false
        end
        return true
    end
    function g.getMaxWalkingRadius()
        local U = g.getCurrentMode()
        if U == g.Mode.ONLINE then
            return M.onlineMaxRadius
        end
        return math.huge
    end
    function g.shouldBlockWorldInteraction()
        local U = g.getCurrentMode()
        return U == g.Mode.ONLINE and M.onlineBlockWorldInteraction
    end
    function g.markStateChange()
        U.lastStateChangeTime = os.clock()
        U.isInTransition = true
    end
    function g.isInInputTransition()
        return U.isInTransition
    end
    function g.getTransitionDeadZone()
        if U.isInTransition then
            return M.inputTransitionDeadZone
        end
        return 0
    end
    function g.getOnlineAllowed()
        return M.onlineAllowed
    end
    function g.setOnlineAllowed(g)
        M.onlineAllowed = g
    end
    function g.getOnlineMaxRadius()
        return M.onlineMaxRadius
    end
    function g.setOnlineMaxRadius(g)
        M.onlineMaxRadius = math.max(10, math.min(200, g))
    end
    function g.getMaxExitSpeedKmh()
        return M.maxExitSpeedKmh
    end
    function g.setMaxExitSpeedKmh(g)
        M.maxExitSpeedKmh = math.max(0, math.min(30, g))
    end
    function g.getInputTransitionTime()
        return M.inputTransitionTime
    end
    function g.setInputTransitionTime(g)
        M.inputTransitionTime = math.max(0.1, math.min(1, g))
    end
    function g.loadConfig(g)
        if not g then
            return
        end
        if g.gameModeOnlineAllowed ~= nil then
            M.onlineAllowed = g.gameModeOnlineAllowed
        end
        if g.gameModeOnlineMaxRadius then
            M.onlineMaxRadius = g.gameModeOnlineMaxRadius
        end
        if g.gameModeMaxExitSpeedKmh then
            M.maxExitSpeedKmh = g.gameModeMaxExitSpeedKmh
        end
        if g.gameModeInputTransitionTime then
            M.inputTransitionTime = g.gameModeInputTransitionTime
        end
    end
    function g.getFullConfig()
        return {
            gameModeOnlineAllowed = M.onlineAllowed,
            gameModeOnlineMaxRadius = M.onlineMaxRadius,
            gameModeMaxExitSpeedKmh = M.maxExitSpeedKmh,
            gameModeInputTransitionTime = M.inputTransitionTime,
        }
    end
    function g.getDebugInfo()
        local M = ac.getCar(0)
        local x = M and M.speedKmh or 0
        return {
            mode = g.getModeDisplayName(),
            speedKmh = x,
            canExit = g.canExitCar(),
            physicsEnabled = g.shouldApplyPhysics(),
            inTransition = U.isInTransition,
        }
    end
    return g
end)(...)