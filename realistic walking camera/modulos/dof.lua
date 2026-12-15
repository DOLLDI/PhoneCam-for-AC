return (function(...)
    local Q = {
    }
    local L = require("modulos/raycast")
    local t = math.abs
    local z = math.min
    local O = math.max
    local E = math.sqrt
    local y = 1
    local p = 2
    local M = 3
    local V = 4
    Q.MODE_AUTO = y
    Q.MODE_SINGLE = p
    Q.MODE_MANUAL = M
    Q.MODE_TRACK = V
    local N = {
        enabled = false,
        initialized = false,
        currentFocusDistance = 10,
        targetFocusDistance = 10,
        rawFocusDistance = 10,
        currentMode = y,
        focusLocked = false,
        lockedDistance = 10,
        singleFocusAcquired = false,
        trackedCarIndex = 0,
        lastRaycastTime = 0,
        raycastInterval = 0.033,
        stableDistance = 10,
        stableTime = 0,
        huntingThreshold = 0.5,
        grabbedCamera = nil,
        rayOrigin = vec3(0, 0, 0),
        rayDirection = vec3(0, 0, -1),
    }
    local s = {
        dofEnabled = false,
        dofMode = y,
        dofIntensity = 0.7,
        dofFocusSpeed = 5,
        dofManualDistance = 10,
        dofLockKey = 76,
        dofMinDistance = 0.5,
        dofMaxDistance = 500,
        dofShowDistance = true,
        dofTrackedCar = 0,
        dofHuntingPrevention = true,
        dofHuntingThreshold = 0.3,
        dofHuntingStableTime = 0.15,
        dofRaycastFrequency = 30,
    }
    local T = {
    }
    for Q, L in pairs(s) do
        T[Q] = L
    end
    local function r(Q, L, t)
        return Q + (L - Q) * z(1, O(0, t))
    end
    local function P(Q, L, t)
        local E = z(1, O(0, (t - Q) / (L - Q)))
        return (E * E) * (1 * E)
    end
    function Q.initialize(Q)
        if Q then
            for Q, L in pairs(Q) do
                if T[Q] ~= nil then
                    T[Q] = L
                end
            end
        end
        N.initialized = true
        N.enabled = T.dofEnabled
        N.currentMode = T.dofMode
        N.currentFocusDistance = T.dofManualDistance
        N.targetFocusDistance = T.dofManualDistance
        N.raycastInterval = 1 / O(1, T.dofRaycastFrequency)
    end
    function Q.setConfig(Q)
        if Q then
            for Q, L in pairs(Q) do
                if T[Q] ~= nil then
                    T[Q] = L
                end
            end
            N.enabled = T.dofEnabled
            N.currentMode = T.dofMode
            N.raycastInterval = 1 / O(1, T.dofRaycastFrequency)
        end
    end
    local function c(Q, t)
        N.rayOrigin.x = Q.x
        N.rayOrigin.y = Q.y
        N.rayOrigin.z = Q.z
        N.rayDirection.x = t.x
        N.rayDirection.y = t.y
        N.rayDirection.z = t.z
        local z = L.castRayWithCars(N.rayOrigin, N.rayDirection, T.dofMaxDistance)
        if z and z.hit then
            return O(T.dofMinDistance, z.distance)
        end
        return T.dofMaxDistance
    end
    local function j(Q)
        local L = ac.getCar(N.trackedCarIndex)
        if not L or not L.position then
            return T.dofMaxDistance
        end
        local t = L.position.x - Q.x
        local z = L.position.y - Q.y
        local y = L.position.z - Q.z
        local p = E((t * t + z * z) + y * y)
        return O(T.dofMinDistance, p)
    end
    function Q.updateFocus(Q, L, E)
        if not N.enabled or not N.initialized then
            return N.currentFocusDistance
        end
        local s = os.clock()
        if N.focusLocked then
            N.targetFocusDistance = N.lockedDistance
        else
            if N.currentMode == y then
                if s - N.lastRaycastTime >= N.raycastInterval then
                    N.lastRaycastTime = s
                    N.rawFocusDistance = c(L, E)
                    if T.dofHuntingPrevention then
                        local Q = t(N.rawFocusDistance - N.stableDistance)
                        if Q < T.dofHuntingThreshold then
                            N.stableTime = N.stableTime + N.raycastInterval
                            if N.stableTime > T.dofHuntingStableTime then
                                N.targetFocusDistance = N.rawFocusDistance
                                N.stableDistance = N.rawFocusDistance
                            end
                        else
                            N.targetFocusDistance = N.rawFocusDistance
                            N.stableDistance = N.rawFocusDistance
                            N.stableTime = 0
                        end
                    else
                        N.targetFocusDistance = N.rawFocusDistance
                    end
                end
            elseif N.currentMode == p then
                if not N.singleFocusAcquired then
                    N.rawFocusDistance = c(L, E)
                    N.targetFocusDistance = N.rawFocusDistance
                    N.singleFocusAcquired = true
                end
            elseif N.currentMode == M then
                N.targetFocusDistance = T.dofManualDistance
            elseif N.currentMode == V then
                if s - N.lastRaycastTime >= N.raycastInterval then
                    N.lastRaycastTime = s
                    N.targetFocusDistance = j(L)
                end
            end
        end
        local P = T.dofFocusSpeed * Q
        local o = t(N.targetFocusDistance - N.currentFocusDistance)
        if o > 50 then
            P = P * 2
        elseif o < 1 then
            P = P * 0.7
        end
        N.currentFocusDistance = r(N.currentFocusDistance, N.targetFocusDistance, P)
        N.currentFocusDistance = O(T.dofMinDistance, z(T.dofMaxDistance, N.currentFocusDistance))
        return N.currentFocusDistance
    end
    function Q.checkDofAvailability()
        local Q = ac.getSim()
        return {
            available = true,
            yebisActive = Q and Q.isPostProcessingActive or false,
            ppDofEnabled = true,
            ppDofActive = true,
            message = "DOF active",
        }
    end
    function Q.applyToGrabbedCamera(Q)
        if not Q then
            ac.log("[DOF] ERROR: No camera provided!")
            return
        end
        if not N.enabled then
            Q.dofFactor = 0
            Q.dofDistance = 0
            return
        end
        Q.dofDistance = N.currentFocusDistance
        Q.dofFactor = T.dofIntensity or 1
    end
    function Q.applyDOF(L)
        Q.applyToGrabbedCamera(L)
    end
    function Q.toggleLock()
        N.focusLocked = not N.focusLocked
        if N.focusLocked then
            N.lockedDistance = N.currentFocusDistance
        else
        end
        return N.focusLocked
    end
    function Q.setLock(Q)
        N.focusLocked = Q
        if Q then
            N.lockedDistance = N.currentFocusDistance
        end
    end
    function Q.triggerSingleFocus()
        if N.currentMode == p then
            N.singleFocusAcquired = false
        end
    end
    function Q.setMode(Q)
        N.currentMode = Q
        T.dofMode = Q
        if Q == p then
            N.singleFocusAcquired = false
        end
        N.focusLocked = false
    end
    function Q.setTrackedCar(Q)
        N.trackedCarIndex = Q
        T.dofTrackedCar = Q
    end
    function Q.setEnabled(Q)
        N.enabled = Q
        T.dofEnabled = Q
    end
    function Q.isEnabled()
        return N.enabled
    end
    function Q.getState()
        local L = Q.checkDofAvailability()
        return {
            enabled = N.enabled,
            mode = N.currentMode,
            focusDistance = N.currentFocusDistance,
            targetDistance = N.targetFocusDistance,
            rawDistance = N.rawFocusDistance,
            locked = N.focusLocked,
            intensity = T.dofIntensity,
            trackedCar = N.trackedCarIndex,
            dofAvailable = L.available,
            yebisActive = L.yebisActive,
            ppDofEnabled = L.ppDofEnabled,
            ppDofActive = L.ppDofActive,
            availabilityMessage = L.message,
        }
    end
    function Q.getRequirementsMessage()
        return nil
    end
    function Q.getManualDistance()
        return T.dofManualDistance
    end
    function Q.setManualDistance(Q)
        T.dofManualDistance = O(T.dofMinDistance, z(T.dofMaxDistance, Q))
        if N.currentMode == M then
            N.targetFocusDistance = T.dofManualDistance
        end
    end
    function Q.getIntensity()
        return T.dofIntensity
    end
    function Q.setIntensity(Q)
        T.dofIntensity = O(0, z(1, Q))
    end
    function Q.getFocusSpeed()
        return T.dofFocusSpeed
    end
    function Q.setFocusSpeed(Q)
        T.dofFocusSpeed = O(0.1, z(20, Q))
    end
    function Q.checkInput()
    end
    function Q.getModeName(Q)
        Q = Q or N.currentMode
        if Q == y then
            return "Auto (AF-C)"
        elseif Q == p then
            return "Single (AF-S)"
        elseif Q == M then
            return "Manual"
        elseif Q == V then
            return "Track Car"
        else
            return "Unknown"
        end
    end
    function Q.reset()
        N.currentFocusDistance = 10
        N.targetFocusDistance = 10
        N.rawFocusDistance = 10
        N.focusLocked = false
        N.singleFocusAcquired = false
        N.stableDistance = 10
        N.stableTime = 0
    end
    function Q.cleanup()
        N.enabled = false
        N.initialized = false
    end
    return Q
end)(...)