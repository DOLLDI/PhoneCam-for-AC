return (function(...)
    local G = {
    }
    local n = math.sin
    local h = math.cos
    local w = math.sqrt
    local N = math.abs
    local I = math.min
    local W = math.max
    local A = math.deg
    local z = math.rad
    local u = math.atan2
    local P = math.asin
    local V = math.floor
    local e = math.random
    local j = math.pi
    local T = os.clock
    local l = j * 2
    local v = {
        enabled = false,
        heightOffset = 0.6,
        reactionDelay = 0.08,
        trackingSpeed = 4,
        rotationSmoothing = 0.92,
        overshootAmount = 0.15,
        overshootRecovery = 3,
        microCorrectionAmount = 0.3,
        microCorrectionSpeed = 2.5,
        predictionStrength = 0.3,
        predictionError = 0.2,
        driftAmount = 0.1,
        driftSpeed = 0.3,
        acquisitionTime = 0.5,
        randomness = 0.5,
        rollAmount = 2,
        rollSpeed = 3,
        rollRecovery = 2,
        rollRandomness = 0.3,
        smartTrackingEnabled = false,
        smartTrackingThreshold = 50,
        shakeAbsorption = 0.3,
    }
    local g = {
        trackedCarIndex = nil,
        rawTargetPitch = 0,
        rawTargetYaw = 0,
        delayedTargetPitch = 0,
        delayedTargetYaw = 0,
        smoothedPitch = 0,
        smoothedYaw = 0,
        smoothedRoll = 0,
        overshootPitch = 0,
        overshootYaw = 0,
        overshootVelPitch = 0,
        overshootVelYaw = 0,
        microPhase = 0,
        microOffsetPitch = 0,
        microOffsetYaw = 0,
        microOffsetRoll = 0,
        driftPhase = 0,
        driftOffsetPitch = 0,
        driftOffsetYaw = 0,
        driftOffsetRoll = 0,
        rollTarget = 0,
        rollCurrent = 0,
        rollRandomOffset = 0,
        noiseTime = 0,
        noiseSeed1 = e() * 1000,
        noiseSeed2 = e() * 1000,
        noiseSeed3 = e() * 1000,
        noiseSeed4 = e() * 1000,
        lastCarPos = nil,
        carVelocity = vec3(0, 0, 0),
        predictionOffset = vec3(0, 0, 0),
        acquisitionProgress = 0,
        targetHistory = {
        },
        historyIndex = 1,
        historySize = 30,
        transitionProgress = 0,
        isActive = false,
        prevYaw = 0,
        prevPitch = 0,
        yawVelocity = 0,
    }
    local function y(G)
        while G > 180 do
            G = G - 360
        end
        while G < -180 do
            G = G + 360
        end
        return G
    end
    local function p(G, n)
        local h = n - G
        return y(h)
    end
    local function D(G, n, h)
        local w = p(G, n)
        return y(G + w * h)
    end
    local function U()
        local G = ac.getSim()
        return G and G.focusedCar or 0
    end
    local function X(G)
        local n = ac.getCar(G)
        if not n or not n.position then
            return nil
        end
        return n.position
    end
    local function M(G)
        local n = ac.getCar(G)
        if not n or not n.velocity then
            return vec3(0, 0, 0)
        end
        return n.velocity
    end
    local function s(G, n)
        if not G or not n then
            return 0, 0
        end
        local h = n.x - G.x
        local N = n.y - G.y
        local I = n.z - G.z
        local W = w(h * h + I * I)
        if W < 0.001 then
            return 0, 0
        end
        local z = w((h * h + N * N) + I * I)
        if z < 0.001 then
            return 0, 0
        end
        local V = A(u(-h, -I))
        local e = A(P(N / z))
        return e, V
    end
    local function t()
        g.targetHistory = {
        }
        for G = 1, g.historySize, 1 do
            g.targetHistory[G] = {
                pitch = 0,
                yaw = 0,
                time = 0,
            }
        end
        g.historyIndex = 1
    end
    local function b(G, n)
        g.targetHistory[g.historyIndex] = {
            pitch = G,
            yaw = n,
            time = T(),
        }
        g.historyIndex = g.historyIndex % g.historySize + 1
    end
    local function a(G)
        local n = T()
        local h = n - G
        local w = g.targetHistory[1]
        local I = N(w.time - h)
        for G = 1, g.historySize, 1 do
            local n = g.targetHistory[G]
            if n and n.time > 0 then
                local G = N(n.time - h)
                if G < I then
                    I = G
                    w = n
                end
            end
        end
        return w.pitch, w.yaw
    end
    t()
    local function o(G, h)
        return ((n(G * 1 + h) + n(G * 2.3 + h * 1.7) * 0.5) + n(G * 4.1 + h * 0.3) * 0.25) + n(G * 7.9 + h * 2.1) * 0.125
    end
    local function C(G)
        local n = g.noiseTime
        if G == 1 then
            return o(n, g.noiseSeed1) / 1.875
        elseif G == 2 then
            return o(n * 1.1, g.noiseSeed2) / 1.875
        elseif G == 3 then
            return o(n * 0.9, g.noiseSeed3) / 1.875
        else
            return o(n * 1.2, g.noiseSeed4) / 1.875
        end
    end
    local function m(G)
        if v.microCorrectionAmount <= 0 then
            g.microOffsetPitch = 0
            g.microOffsetYaw = 0
            g.microOffsetRoll = 0
            return
        end
        g.microPhase = g.microPhase + G * v.microCorrectionSpeed
        local w = g.microPhase
        local N = v.randomness
        local I = n(w * 2.3) * 0.7 + n(w * 5.7) * 0.3
        local W = h(w * 1.9) * 0.8 + h(w * 4.3) * 0.2
        local A = n(w * 1.5) * 0.6 + h(w * 3.7) * 0.4
        local z = C(1) * N
        local u = C(2) * N
        local P = C(3) * N
        g.microOffsetPitch = (I + z * 0.5) * v.microCorrectionAmount
        g.microOffsetYaw = (W + u * 0.5) * v.microCorrectionAmount
        g.microOffsetRoll = ((A + P * 0.5) * v.microCorrectionAmount) * 0.5
    end
    local function H(G)
        if v.driftAmount <= 0 then
            g.driftOffsetPitch = 0
            g.driftOffsetYaw = 0
            g.driftOffsetRoll = 0
            return
        end
        g.driftPhase = g.driftPhase + G * v.driftSpeed
        local w = g.driftPhase
        local N = v.randomness
        local I = n(w * 0.7)
        local W = h(w * 0.5)
        local A = n(w * 0.3)
        local z = (C(1) * N) * 0.3
        local u = (C(2) * N) * 0.3
        local P = (C(4) * N) * 0.3
        local V = (I + z) * v.driftAmount
        local e = (W + u) * v.driftAmount
        local j = ((A + P) * v.driftAmount) * 0.5
        g.driftOffsetPitch = g.driftOffsetPitch + ((V - g.driftOffsetPitch) * G) * 2
        g.driftOffsetYaw = g.driftOffsetYaw + ((e - g.driftOffsetYaw) * G) * 2
        g.driftOffsetRoll = g.driftOffsetRoll + ((j - g.driftOffsetRoll) * G) * 2
    end
    local function O(G, n, h)
        if v.overshootAmount <= 0 then
            g.overshootPitch = 0
            g.overshootYaw = 0
            return
        end
        local w = p(g.prevPitch, G) / W(h, 0.001)
        local N = p(g.prevYaw, n) / W(h, 0.001)
        g.prevPitch = G
        g.prevYaw = n
        g.yawVelocity = N
        local I = v.randomness
        local A = 1 + (C(1) * I) * 0.5
        local z = ((w * v.overshootAmount) * 0.02) * A
        local u = ((N * v.overshootAmount) * 0.02) * A
        local P = 1 + (C(2) * I) * 0.3
        local V = (v.overshootRecovery * h) * P
        g.overshootPitch = g.overshootPitch + (z - g.overshootPitch) * V
        g.overshootYaw = g.overshootYaw + (u - g.overshootYaw) * V
    end
    local function L(G)
        if v.rollAmount <= 0 then
            g.rollCurrent = 0
            return
        end
        local n = g.yawVelocity or 0
        local h = (-n * v.rollAmount) * 0.01
        h = W(-v.rollAmount, I(v.rollAmount, h))
        local w = v.rollRandomness
        local A = ((C(4) * w) * v.rollAmount) * 0.3
        g.rollRandomOffset = g.rollRandomOffset + ((A - g.rollRandomOffset) * G) * 2
        g.rollTarget = h + g.rollRandomOffset
        local z = N(g.rollTarget) > N(g.rollCurrent) and v.rollSpeed or v.rollRecovery
        g.rollCurrent = g.rollCurrent + (g.rollTarget - g.rollCurrent) * I(1, z * G)
    end
    local function F(G, w, N)
        if v.predictionStrength <= 0 then
            g.predictionOffset = vec3(0, 0, 0)
            return vec3(0, 0, 0)
        end
        local W = M(G)
        if not W then
            return vec3(0, 0, 0)
        end
        local A = v.randomness
        local z = g.noiseTime * 1.3
        local u = n(z * 2.1) * v.predictionError + (C(1) * A) * 0.2
        local P = (h(z * 1.7) * v.predictionError) * 0.5 + (C(2) * A) * 0.1
        local V = n(z * 2.9) * v.predictionError + (C(3) * A) * 0.2
        local e = 0.3 * v.predictionStrength
        local j = vec3((W.x * e) * (1 + u), (W.y * e) * (1 + P), (W.z * e) * (1 + V))
        g.predictionOffset = g.predictionOffset + (j - g.predictionOffset) * I(1, N * 5)
        return g.predictionOffset
    end
    function G.calculateSmartTracking(G, n)
        if not v.enabled then
            return nil
        end
        g.noiseTime = g.noiseTime + n
        local h = U()
        if ac.highlightCar and h ~= g.trackedCarIndex then
            if g.trackedCarIndex then
                ac.highlightCar(g.trackedCarIndex, nil)
            end
            ac.highlightCar(h, rgb(0.3, 0.5, 1))
        end
        g.trackedCarIndex = h
        local N = ac.getCar(h)
        if not N or not N.position then
            return nil
        end
        local W = N.position
        local A = vec3(W.x, W.y + v.heightOffset, W.z)
        local z = F(h, G, n)
        A = A + z
        local u, P = s(G, A)
        b(u, P)
        local V, e = a(v.reactionDelay)
        g.delayedTargetPitch = V
        g.delayedTargetYaw = e
        m(n)
        H(n)
        O(V, e, n)
        L(n)
        if g.acquisitionProgress < 1 then
            g.acquisitionProgress = I(1, g.acquisitionProgress + n / v.acquisitionTime)
        end
        local j = v.rotationSmoothing
        if g.acquisitionProgress < 1 then
            local G = 1 - g.acquisitionProgress
            j = j * (1 - G * 0.5)
        end
        local T = 1 - j
        T = I(1, ((T * v.trackingSpeed) * n) * 60)
        g.smoothedPitch = D(g.smoothedPitch, V, T)
        g.smoothedYaw = D(g.smoothedYaw, e, T)
        local l = ((g.smoothedPitch + g.overshootPitch) + g.microOffsetPitch * g.acquisitionProgress) + g.driftOffsetPitch * g.acquisitionProgress
        local y = ((g.smoothedYaw + g.overshootYaw) + g.microOffsetYaw * g.acquisitionProgress) + g.driftOffsetYaw * g.acquisitionProgress
        local p = (g.rollCurrent + g.microOffsetRoll * g.acquisitionProgress) + g.driftOffsetRoll * g.acquisitionProgress
        local X = A.x - G.x
        local M = A.y - G.y
        local t = A.z - G.z
        local o = w((X * X + M * M) + t * t)
        return {
            pitch = l,
            yaw = y,
            roll = p,
            targetPos = A,
            distance = o,
            transition = g.transitionProgress,
            shakeAbsorption = v.shakeAbsorption,
            acquisitionProgress = g.acquisitionProgress,
        }
    end
    function G.calculateRotationToTrackedCar(n, h)
        return G.calculateSmartTracking(n, h)
    end
    function G.isEnabled()
        return v.enabled
    end
    function G.setEnabled(G)
        local n = v.enabled
        v.enabled = G
        if G and not n then
            g.acquisitionProgress = 0
            g.trackedCarIndex = U()
            g.transitionProgress = 0
            g.isActive = true
            g.smoothedPitch = 0
            g.smoothedYaw = 0
            g.overshootPitch = 0
            g.overshootYaw = 0
            g.microPhase = 0
            g.driftPhase = 0
            t()
            if ac.highlightCar and g.trackedCarIndex then
                ac.highlightCar(g.trackedCarIndex, rgb(0.3, 0.5, 1))
            end
        elseif not G then
            g.isActive = false
            if ac.highlightCar and g.trackedCarIndex then
                ac.highlightCar(g.trackedCarIndex, nil)
            end
        end
    end
    function G.toggle()
        G.setEnabled(not v.enabled)
    end
    function G.getConfig()
        return v
    end
    function G.setConfig(G, n)
        if v[G] ~= nil then
            v[G] = n
        end
    end
    function G.getState()
        return g
    end
    function G.getTrackedCarIndex()
        return g.trackedCarIndex
    end
    function G.setTrackedCarIndex(G)
        g.trackedCarIndex = G
    end
    function G.getHeightOffset()
        return v.heightOffset
    end
    function G.setHeightOffset(G)
        v.heightOffset = W(0, I(3, G))
    end
    function G.getReactionDelay()
        return v.reactionDelay
    end
    function G.setReactionDelay(G)
        v.reactionDelay = W(0, I(0.5, G))
    end
    function G.getTrackingSpeed()
        return v.trackingSpeed
    end
    function G.setTrackingSpeed(G)
        v.trackingSpeed = W(0.5, I(15, G))
    end
    function G.getRotationSmoothing()
        return v.rotationSmoothing
    end
    function G.setRotationSmoothing(G)
        v.rotationSmoothing = W(0, I(0.99, G))
    end
    function G.getOvershootAmount()
        return v.overshootAmount
    end
    function G.setOvershootAmount(G)
        v.overshootAmount = W(0, I(1, G))
    end
    function G.getOvershootRecovery()
        return v.overshootRecovery
    end
    function G.setOvershootRecovery(G)
        v.overshootRecovery = W(0.5, I(10, G))
    end
    function G.getMicroCorrectionAmount()
        return v.microCorrectionAmount
    end
    function G.setMicroCorrectionAmount(G)
        v.microCorrectionAmount = W(0, I(3, G))
    end
    function G.getMicroCorrectionSpeed()
        return v.microCorrectionSpeed
    end
    function G.setMicroCorrectionSpeed(G)
        v.microCorrectionSpeed = W(0.5, I(10, G))
    end
    function G.getPredictionStrength()
        return v.predictionStrength
    end
    function G.setPredictionStrength(G)
        v.predictionStrength = W(0, I(1, G))
    end
    function G.getPredictionError()
        return v.predictionError
    end
    function G.setPredictionError(G)
        v.predictionError = W(0, I(1, G))
    end
    function G.getDriftAmount()
        return v.driftAmount
    end
    function G.setDriftAmount(G)
        v.driftAmount = W(0, I(2, G))
    end
    function G.getDriftSpeed()
        return v.driftSpeed
    end
    function G.setDriftSpeed(G)
        v.driftSpeed = W(0.1, I(2, G))
    end
    function G.getAcquisitionTime()
        return v.acquisitionTime
    end
    function G.setAcquisitionTime(G)
        v.acquisitionTime = W(0.1, I(2, G))
    end
    function G.getRandomness()
        return v.randomness
    end
    function G.setRandomness(G)
        v.randomness = W(0, I(1, G))
    end
    function G.getRollAmount()
        return v.rollAmount
    end
    function G.setRollAmount(G)
        v.rollAmount = W(0, I(10, G))
    end
    function G.getRollSpeed()
        return v.rollSpeed
    end
    function G.setRollSpeed(G)
        v.rollSpeed = W(0.5, I(15, G))
    end
    function G.getRollRecovery()
        return v.rollRecovery
    end
    function G.setRollRecovery(G)
        v.rollRecovery = W(0.5, I(15, G))
    end
    function G.getRollRandomness()
        return v.rollRandomness
    end
    function G.setRollRandomness(G)
        v.rollRandomness = W(0, I(1, G))
    end
    function G.getShakeAbsorption()
        return v.shakeAbsorption
    end
    function G.setShakeAbsorption(G)
        v.shakeAbsorption = W(0, I(1, G))
    end
    function G.getSmartTrackingEnabled()
        return v.smartTrackingEnabled
    end
    function G.setSmartTrackingEnabled(G)
        v.smartTrackingEnabled = G
    end
    function G.getSmartTrackingThreshold()
        return v.smartTrackingThreshold
    end
    function G.setSmartTrackingThreshold(G)
        v.smartTrackingThreshold = W(10, I(200, G))
    end
    function G.getSmoothness()
        return V((1 - v.rotationSmoothing) * 50)
    end
    function G.setSmoothness(G)
        v.rotationSmoothing = 1 - G / 50
    end
    function G.getOffset()
        return v.predictionStrength - 0.5
    end
    function G.setOffset(G)
        v.predictionStrength = G + 0.5
    end
    function G.getAutoFOV()
        return false
    end
    function G.setAutoFOV(G)
    end
    function G.getCurrentFOV()
        return 60
    end
    function G.update(G)
        if not v.enabled then
            g.transitionProgress = W(0, g.transitionProgress - G * 4)
            return
        end
        g.transitionProgress = I(1, g.transitionProgress + G * 3)
    end
    function G.applyConfig(G)
        if not G then
            return
        end
        if G.trackingEnabled ~= nil then
            v.enabled = G.trackingEnabled
        end
        if G.trackingHeightOffset then
            v.heightOffset = G.trackingHeightOffset
        end
        if G.trackingReactionDelay then
            v.reactionDelay = G.trackingReactionDelay
        end
        if G.trackingSpeed then
            v.trackingSpeed = G.trackingSpeed
        end
        if G.trackingRotationSmoothing then
            v.rotationSmoothing = G.trackingRotationSmoothing
        end
        if G.trackingOvershootAmount then
            v.overshootAmount = G.trackingOvershootAmount
        end
        if G.trackingOvershootRecovery then
            v.overshootRecovery = G.trackingOvershootRecovery
        end
        if G.trackingMicroCorrectionAmount then
            v.microCorrectionAmount = G.trackingMicroCorrectionAmount
        end
        if G.trackingMicroCorrectionSpeed then
            v.microCorrectionSpeed = G.trackingMicroCorrectionSpeed
        end
        if G.trackingPredictionStrength then
            v.predictionStrength = G.trackingPredictionStrength
        end
        if G.trackingPredictionError then
            v.predictionError = G.trackingPredictionError
        end
        if G.trackingDriftAmount then
            v.driftAmount = G.trackingDriftAmount
        end
        if G.trackingDriftSpeed then
            v.driftSpeed = G.trackingDriftSpeed
        end
        if G.trackingAcquisitionTime then
            v.acquisitionTime = G.trackingAcquisitionTime
        end
        if G.trackingShakeAbsorption then
            v.shakeAbsorption = G.trackingShakeAbsorption
        end
        if G.trackingSmartEnabled ~= nil then
            v.smartTrackingEnabled = G.trackingSmartEnabled
        end
        if G.trackingSmartThreshold then
            v.smartTrackingThreshold = G.trackingSmartThreshold
        end
        if G.trackingRandomness then
            v.randomness = G.trackingRandomness
        end
        if G.trackingRollAmount then
            v.rollAmount = G.trackingRollAmount
        end
        if G.trackingRollSpeed then
            v.rollSpeed = G.trackingRollSpeed
        end
        if G.trackingRollRecovery then
            v.rollRecovery = G.trackingRollRecovery
        end
        if G.trackingRollRandomness then
            v.rollRandomness = G.trackingRollRandomness
        end
    end
    function G.getFullConfig()
        return {
            trackingEnabled = v.enabled,
            trackingHeightOffset = v.heightOffset,
            trackingReactionDelay = v.reactionDelay,
            trackingSpeed = v.trackingSpeed,
            trackingRotationSmoothing = v.rotationSmoothing,
            trackingOvershootAmount = v.overshootAmount,
            trackingOvershootRecovery = v.overshootRecovery,
            trackingMicroCorrectionAmount = v.microCorrectionAmount,
            trackingMicroCorrectionSpeed = v.microCorrectionSpeed,
            trackingPredictionStrength = v.predictionStrength,
            trackingPredictionError = v.predictionError,
            trackingDriftAmount = v.driftAmount,
            trackingDriftSpeed = v.driftSpeed,
            trackingAcquisitionTime = v.acquisitionTime,
            trackingShakeAbsorption = v.shakeAbsorption,
            trackingSmartEnabled = v.smartTrackingEnabled,
            trackingSmartThreshold = v.smartTrackingThreshold,
            trackingRandomness = v.randomness,
            trackingRollAmount = v.rollAmount,
            trackingRollSpeed = v.rollSpeed,
            trackingRollRecovery = v.rollRecovery,
            trackingRollRandomness = v.rollRandomness,
        }
    end
    return G
end)(...)