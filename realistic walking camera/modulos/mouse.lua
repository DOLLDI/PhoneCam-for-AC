return (function(...)
    local K = {
    }
    local o = math.abs
    local H = math.min
    local d = math.max
    local s = math.sqrt
    local X = math.clamp
    local k = math.sign or function(K)
        return K > 0 and 1 or K < 0 and -1 or 0
    end
    local c = {
        smoothedDeltaX = 0,
        smoothedDeltaY = 0,
        tiltAmount = 0,
        tiltTarget = 0,
        tiltVelocity = 0,
        lastDeltaX = 0,
        lastDeltaY = 0,
        inputMagnitude = 0,
        inputMagnitudeSmooth = 0,
        accelerationX = 0,
        lastVelocityX = 0,
        intentionDirX = 0,
        intentionDirY = 0,
        intentionStrength = 0,
        intentionAccumX = 0,
        intentionAccumY = 0,
        pathHistory = {
        },
        pathHistoryIndex = 1,
        filteredTremorX = 0,
        filteredTremorY = 0,
    }
    local F = {
        mouseEffectsEnabled = true,
        mouseSmoothingEnabled = true,
        mouseSmoothingAmount = 0.3,
        mouseSmoothingResponsive = true,
        mouseTiltEnabled = true,
        mouseTiltAmount = 2,
        mouseTiltThreshold = 15,
        mouseTiltSpeed = 6,
        mouseTiltRecovery = 4,
        mouseAccelSmoothEnabled = false,
        mouseAccelSmoothAmount = 0.5,
        mouseIntentionFilterEnabled = true,
        mouseIntentionStrength = 0.6,
        mouseIntentionWindow = 8,
        mouseIntentionThreshold = 2,
        mouseIntentionPerpFilter = 0.7,
    }
    local G = {
    }
    for K, o in pairs(F) do
        G[K] = o
    end
    function K.setConfig(K)
        for o, H in pairs(F) do
            if K[o] ~= nil then
                G[o] = K[o]
            end
        end
    end
    function K.getConfig()
        return G
    end
    function K.getDefaultConfig()
        return F
    end
    function K.setEnabled(K)
        G.mouseEffectsEnabled = K
    end
    function K.isEnabled()
        return G.mouseEffectsEnabled
    end
    function K.setSmoothingEnabled(K)
        G.mouseSmoothingEnabled = K
    end
    function K.isSmoothingEnabled()
        return G.mouseSmoothingEnabled
    end
    function K.setSmoothingAmount(K)
        G.mouseSmoothingAmount = X(K, 0, 1)
    end
    function K.getSmoothingAmount()
        return G.mouseSmoothingAmount
    end
    function K.setSmoothingResponsive(K)
        G.mouseSmoothingResponsive = K
    end
    function K.isSmoothingResponsive()
        return G.mouseSmoothingResponsive
    end
    function K.setTiltEnabled(K)
        G.mouseTiltEnabled = K
    end
    function K.isTiltEnabled()
        return G.mouseTiltEnabled
    end
    function K.setTiltAmount(K)
        G.mouseTiltAmount = X(K, 0, 10)
    end
    function K.getTiltAmount()
        return G.mouseTiltAmount
    end
    function K.setTiltThreshold(K)
        G.mouseTiltThreshold = X(K, 1, 50)
    end
    function K.getTiltThreshold()
        return G.mouseTiltThreshold
    end
    function K.setTiltSpeed(K)
        G.mouseTiltSpeed = X(K, 1, 20)
    end
    function K.getTiltSpeed()
        return G.mouseTiltSpeed
    end
    function K.setTiltRecovery(K)
        G.mouseTiltRecovery = X(K, 1, 20)
    end
    function K.getTiltRecovery()
        return G.mouseTiltRecovery
    end
    function K.setAccelSmoothEnabled(K)
        G.mouseAccelSmoothEnabled = K
    end
    function K.isAccelSmoothEnabled()
        return G.mouseAccelSmoothEnabled
    end
    function K.setAccelSmoothAmount(K)
        G.mouseAccelSmoothAmount = X(K, 0, 1)
    end
    function K.getAccelSmoothAmount()
        return G.mouseAccelSmoothAmount
    end
    function K.setIntentionFilterEnabled(K)
        G.mouseIntentionFilterEnabled = K
    end
    function K.isIntentionFilterEnabled()
        return G.mouseIntentionFilterEnabled
    end
    function K.setIntentionStrength(K)
        G.mouseIntentionStrength = X(K, 0, 1)
    end
    function K.getIntentionStrength()
        return G.mouseIntentionStrength
    end
    function K.setIntentionWindow(K)
        G.mouseIntentionWindow = X(math.floor(K), 3, 20)
    end
    function K.getIntentionWindow()
        return G.mouseIntentionWindow
    end
    function K.setIntentionThreshold(K)
        G.mouseIntentionThreshold = X(K, 0.5, 10)
    end
    function K.getIntentionThreshold()
        return G.mouseIntentionThreshold
    end
    function K.setIntentionPerpFilter(K)
        G.mouseIntentionPerpFilter = X(K, 0, 1)
    end
    function K.getIntentionPerpFilter()
        return G.mouseIntentionPerpFilter
    end
    local function S(K, o, d)
        if not G.mouseIntentionFilterEnabled or G.mouseIntentionStrength <= 0 then
            c.filteredTremorX = 0
            c.filteredTremorY = 0
            return K, o
        end
        local X = G.mouseIntentionWindow or 8
        if #c.pathHistory < X then
            for K = 1, X, 1 do
                c.pathHistory[K] = c.pathHistory[K] or {
                    x = 0,
                    y = 0,
                }
            end
        end
        c.pathHistory[c.pathHistoryIndex].x = K
        c.pathHistory[c.pathHistoryIndex].y = o
        c.pathHistoryIndex = c.pathHistoryIndex % X + 1
        local k = 0
        local F = 0
        for K = 1, X, 1 do
            k = k + c.pathHistory[K].x
            F = F + c.pathHistory[K].y
        end
        local S = s(k * k + F * F)
        if S < G.mouseIntentionThreshold then
            c.intentionStrength = c.intentionStrength * 0.9
            c.filteredTremorX = 0
            c.filteredTremorY = 0
            return K, o
        end
        local g = k / S
        local P = F / S
        local i = H(1, 5 * d)
        c.intentionDirX = c.intentionDirX + (g - c.intentionDirX) * i
        c.intentionDirY = c.intentionDirY + (P - c.intentionDirY) * i
        local B = s(c.intentionDirX * c.intentionDirX + c.intentionDirY * c.intentionDirY)
        if B > 0.001 then
            c.intentionDirX = c.intentionDirX / B
            c.intentionDirY = c.intentionDirY / B
        end
        c.intentionStrength = c.intentionStrength + (1 - c.intentionStrength) * H(1, 3 * d)
        local R = K * c.intentionDirX + o * c.intentionDirY
        local u = R * c.intentionDirX
        local z = R * c.intentionDirY
        local E = K - u
        local T = o - z
        local t = (G.mouseIntentionStrength * G.mouseIntentionPerpFilter) * c.intentionStrength
        local x = E * (1 - t)
        local w = T * (1 - t)
        c.filteredTremorX = E - x
        c.filteredTremorY = T - w
        local V = u + x
        local J = z + w
        return V, J
    end
    function K.process(K, F, g)
        if not G.mouseEffectsEnabled then
            return K, F, 0
        end
        local P = K
        local i = F
        local B = s(P * P + i * i)
        c.inputMagnitude = B
        c.inputMagnitudeSmooth = c.inputMagnitudeSmooth + (B - c.inputMagnitudeSmooth) * H(1, 8 * g)
        P, i = S(P, i, g)
        if G.mouseAccelSmoothEnabled and G.mouseAccelSmoothAmount > 0 then
            local K = P / d(g, 0.001)
            local o = K - c.lastVelocityX
            local s = 1 - G.mouseAccelSmoothAmount
            c.accelerationX = c.accelerationX + (o - c.accelerationX) * H(1, (s * 10) * g)
            local X = c.lastVelocityX + c.accelerationX
            P = X * g
            c.lastVelocityX = K
        end
        if G.mouseSmoothingEnabled and G.mouseSmoothingAmount > 0 then
            local K = G.mouseSmoothingAmount
            if G.mouseSmoothingResponsive then
                local o = H(1, B / 30)
                K = K * (1 - o * 0.7)
            end
            local o = 1 - K
            o = X((o * 15) * g, 0.01, 1)
            c.smoothedDeltaX = c.smoothedDeltaX + (P - c.smoothedDeltaX) * o
            c.smoothedDeltaY = c.smoothedDeltaY + (i - c.smoothedDeltaY) * o
            P = c.smoothedDeltaX
            i = c.smoothedDeltaY
        else
            c.smoothedDeltaX = P
            c.smoothedDeltaY = i
        end
        local R = 0
        if G.mouseTiltEnabled and G.mouseTiltAmount > 0 then
            local s = o(K) / d(g, 0.001)
            if s > G.mouseTiltThreshold then
                local o = s - G.mouseTiltThreshold
                local d = H(1, o / 100)
                local X = -k(K)
                c.tiltTarget = (X * d) * G.mouseTiltAmount
            else
                c.tiltTarget = 0
            end
            local F = c.tiltTarget ~= 0 and G.mouseTiltSpeed or G.mouseTiltRecovery
            local S = H(1, F * g)
            c.tiltAmount = c.tiltAmount + (c.tiltTarget - c.tiltAmount) * S
            c.tiltAmount = X(c.tiltAmount, -G.mouseTiltAmount, G.mouseTiltAmount)
            R = c.tiltAmount
        else
            c.tiltAmount = 0
            c.tiltTarget = 0
        end
        c.lastDeltaX = K
        c.lastDeltaY = F
        return P, i, R
    end
    function K.reset()
        c.smoothedDeltaX = 0
        c.smoothedDeltaY = 0
        c.tiltAmount = 0
        c.tiltTarget = 0
        c.tiltVelocity = 0
        c.lastDeltaX = 0
        c.lastDeltaY = 0
        c.inputMagnitude = 0
        c.inputMagnitudeSmooth = 0
        c.accelerationX = 0
        c.lastVelocityX = 0
        c.intentionDirX = 0
        c.intentionDirY = 0
        c.intentionStrength = 0
        c.intentionAccumX = 0
        c.intentionAccumY = 0
        c.pathHistory = {
        }
        c.pathHistoryIndex = 1
        c.filteredTremorX = 0
        c.filteredTremorY = 0
    end
    function K.getDebugInfo()
        return {
            smoothedDeltaX = c.smoothedDeltaX,
            smoothedDeltaY = c.smoothedDeltaY,
            tiltAmount = c.tiltAmount,
            tiltTarget = c.tiltTarget,
            inputMagnitude = c.inputMagnitude,
            inputMagnitudeSmooth = c.inputMagnitudeSmooth,
            intentionDirX = c.intentionDirX,
            intentionDirY = c.intentionDirY,
            intentionStrength = c.intentionStrength,
            filteredTremorX = c.filteredTremorX,
            filteredTremorY = c.filteredTremorY,
        }
    end
    function K.getCurrentTilt()
        return c.tiltAmount
    end
    return K
end)(...)