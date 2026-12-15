return (function(...)
    local T = {
    }
    local w = math.min
    local L = math.max
    local O = math.abs
    local u = math.sin
    local Y = math.cos
    local b = math.rad
    local m = math.pow
    local p = math.random
    local function k(T)
        if T > 0 then
            return 1
        elseif T < 0 then
            return -1
        else
            return 0
        end
    end
    local function W(T, O, u)
        return L(O, w(u, T))
    end
    local B = vec3(0, 0, 0)
    local J = vec3(0, 0, 0)
    local C = vec2(0, 0)
    function T.getMovementInput(T)
        J.x = 0
        J.y = 0
        J.z = 0
        if ac.isKeyDown(T.W) then
            J.z = J.z + 1
        end
        if ac.isKeyDown(T.S) then
            J.z = J.z - 1
        end
        if ac.isKeyDown(T.A) then
            J.x = J.x - 1
        end
        if ac.isKeyDown(T.D) then
            J.x = J.x + 1
        end
        local w = J:length()
        if w > 1 then
            J.x = J.x / w
            J.z = J.z / w
        end
        return J
    end
    function T.updateRunSpeed(T, O, u, Y, b)
        O.runSpeedProgress = O.runSpeedProgress or 0
        O.actualRunSpeed = O.actualRunSpeed or 0
        if u and Y > 0.1 then
            local L = T.runSpeedBuildupTime or 1.2
            local u = 1 / L
            O.runSpeedProgress = w(1, O.runSpeedProgress + u * b)
            local Y = T.runSpeedBuildupCurve or 2
            O.actualRunSpeed = m(O.runSpeedProgress, Y)
        else
            local w = 1 / (T.runToWalkTransition or 0.6)
            O.runSpeedProgress = L(0, O.runSpeedProgress - w * b)
            local u = m(O.runSpeedProgress, T.runSpeedBuildupCurve or 2)
            O.actualRunSpeed = O.actualRunSpeed + ((u - O.actualRunSpeed) * 10) * b
        end
        return O.actualRunSpeed
    end
    function T.calculateSpeed(T, L, u, Y)
        local b = T.moveSpeed or 0.77
        local m = 0
        if u > 0.01 then
            local w = 1 + (L.actualRunSpeed or 0) * ((T.runSpeedMultiplier or 2) - 1)
            local O = 1 - (L.crouchTrigger or 0) * (1 - (T.crouchSpeedMultiplier or 0.5))
            local Y = L.fatigue or 0
            local p = T.fatigueMaxSpeedReduction or T.fatigueSpeedPenalty or 0.5
            local k = 1 - Y * p
            m = (((b * u) * w) * O) * k
        end
        local p = L.deepCrouchProgress or 0
        if p > 0 then
            local L = T.deepCrouchMaxSpeed or 0.08
            local O = w(m, L)
            m = m + (O - m) * p
        end
        L.smoothedSpeed = L.smoothedSpeed or 0
        local W = T.speedTransitionSmoothing or 0.88
        local B = T.speedAcceleration or 3.5
        local J = m - L.smoothedSpeed
        local C = B * Y
        if O(J) > C then
            L.smoothedSpeed = L.smoothedSpeed + k(J) * C
        else
            L.smoothedSpeed = L.smoothedSpeed + J * (1 - W)
        end
        L.currentSpeed = L.smoothedSpeed
        return L.currentSpeed
    end
    function T.updateCrouch(T, u, Y, b, k)
        u.crouchProgress = u.crouchProgress or 0
        u.crouchDirection = u.crouchDirection or 0
        u.crouchHeightOffset = u.crouchHeightOffset or 0
        u.crouchShakePhase = u.crouchShakePhase or 0
        u.lastCrouchProgress = u.lastCrouchProgress or 0
        u.crouchVelocity = u.crouchVelocity or 0
        u.crouchMovingBlend = u.crouchMovingBlend or 0
        local B = 0
        local J = T.crouchSpeed or 5
        local C = 1
        if b > 0.1 then
            u.crouchMovingBlend = w(1, u.crouchMovingBlend + k * 3)
        else
            u.crouchMovingBlend = L(0, u.crouchMovingBlend - k * 4)
        end
        C = 1 - u.crouchMovingBlend * (1 - (T.crouchSpeedWhileMoving or 0.6))
        local h = O(Y - u.crouchProgress)
        local s = 0.3 + h * 0.7
        local Q = (J * C) * s
        local r = 0
        if Y > u.crouchProgress + 0.01 then
            r = 1
        elseif Y < u.crouchProgress - 0.01 then
            r = -1
        end
        if r ~= u.crouchDirection and r ~= 0 then
            u.crouchDirection = r
            if O(Y - u.crouchProgress) > 0.3 then
                local w = T.crouchHeightVariation or 0.2
                u.crouchHeightOffset = (p() * 1) * w
            end
        end
        if O(Y - u.crouchProgress) > 0.001 then
            local w = Q * 2
            local L = Y - u.crouchProgress
            local O = 1
            if r == 1 then
                O = m(1 - u.crouchProgress, T.crouchDownEase or 0.8)
            elseif r == -1 then
                O = m(u.crouchProgress, T.crouchUpEase or 0.6)
            end
            local b = ((L * w) * (0.5 + O * 0.5)) * k
            u.crouchProgress = u.crouchProgress + b
        end
        u.crouchProgress = W(u.crouchProgress, 0, 1)
        B = O(u.crouchProgress - u.lastCrouchProgress) / L(k, 0.001)
        u.lastCrouchProgress = u.crouchProgress
        if B > 0.01 then
            u.crouchShakePhase = u.crouchShakePhase + ((k * (T.crouchShakeFrequency or 2)) * B) * 10
        end
        u.crouchVelocity = B
        return B
    end
    function T.applyInertia(T, L, O, u, Y)
        L.velocity = L.velocity or vec3(0, 0, 0)
        local b = (L.actualRunSpeed or 0) > 0.3
        L.wasRunning = L.wasRunning or false
        local m
        if u > 0.01 then
            m = T.acceleration or 3
            local w = L.fatigue or 0
            m = m * (1 - w * 0.2)
            L.wasRunning = b
        else
            m = T.deceleration or 4
            if L.wasRunning and (L.runSpeedProgress or 0) > 0.1 then
                m = m / (T.runStopInertia or 1.5)
            end
            if L.velocity:length() < 0.01 then
                L.wasRunning = false
            end
        end
        local p = w(1, m * Y)
        L.velocity = L.velocity + (O - L.velocity) * p
        return L.velocity
    end
    function T.applyPathDeviation(T, L, O, b, m, p)
        if not T.enablePathDeviation or L.currentSpeed <= 0.1 then
            if L.pathDeviationOffset then
                L.pathDeviationOffset.x = 0
                L.pathDeviationOffset.y = 0
            else
                L.pathDeviationOffset = vec2(0, 0)
            end
            return O
        end
        L.pathDeviationPhase = (L.pathDeviationPhase or 0) + p * (T.pathDeviationFreq or 0.3)
        L.pathDeviationOffset = L.pathDeviationOffset or vec2(0, 0)
        C.x = u(L.pathDeviationPhase * 1.7) + Y(L.pathDeviationPhase * 3.1) * 0.3
        C.y = Y(L.pathDeviationPhase * 2.3) + u(L.pathDeviationPhase * 2.9) * 0.4
        local k = C:length()
        if k > 0.01 then
            local w = (T.pathDeviationAmount or 0.008) / k
            C.x = C.x * w
            C.y = C.y * w
        end
        L.pathDeviationOffset.x = L.pathDeviationOffset.x + (C.x - L.pathDeviationOffset.x) * w(1, 3 * p)
        L.pathDeviationOffset.y = L.pathDeviationOffset.y + (C.y - L.pathDeviationOffset.y) * w(1, 3 * p)
        local W = m * L.pathDeviationOffset.x + b * L.pathDeviationOffset.y
        local B = 1 - w(1, L.currentSpeed / ((T.moveSpeed or 0.77) * 2))
        return O + (W * B) * L.currentSpeed
    end
    function T.updateDirection(T, w, L)
        local O = b(L)
        local m = u(O)
        local p = Y(O)
        local k = vec3(-m, 0, -p)
        local W = vec3(p, 0, -m)
        return k, W
    end
    function T.smoothTriggers(T, L, O, u, Y)
        L.runTrigger = L.runTrigger or 0
        L.crouchTrigger = L.crouchTrigger or 0
        local b = T.triggerSmoothness or 0.85
        local m = (1 - b) * w(1, Y * 10)
        L.runTrigger = L.runTrigger + (O - L.runTrigger) * m
        L.crouchTrigger = L.crouchTrigger + (u - L.crouchTrigger) * m
        return L.runTrigger, L.crouchTrigger
    end
    function T.updatePosition(T, w)
        B.x = T.velocity.x * w
        B.y = 0
        B.z = T.velocity.z * w
        T.position = T.position + B
        return T.position
    end
    return T
end)(...)