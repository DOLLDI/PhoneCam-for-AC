return (function(...)
    local x = {
    }
    local C = math.sin
    local u = math.cos
    local h = math.floor
    local X = math.abs
    local D = math.min
    local g = math.max
    local o = math.random
    local Q = math.clamp
    local Z = math.pi
    local d = vec3(0, 0, 0)
    local E = vec3(0, 0, 0)
    local j = vec3(0, 0, 0)
    local S = vec3(0, 0, 0)
    local r = vec3(0, 0, 0)
    local A = vec3(0, 0, 0)
    local L = vec3(0, 0, 0)
    local a = {
        151,
        160,
        137,
        91,
        90,
        15,
        131,
        13,
        201,
        95,
        96,
        53,
        194,
        233,
        7,
        225,
        140,
        36,
        103,
        30,
        69,
        142,
        8,
        99,
        37,
        240,
        21,
        10,
        23,
        190,
        6,
        148,
        247,
        120,
        234,
        75,
        0,
        26,
        197,
        62,
        94,
        252,
        219,
        203,
        117,
        35,
        11,
        32,
        57,
        177,
        33,
        88,
        237,
        149,
        56,
        87,
        174,
        20,
        125,
        136,
        171,
        168,
        68,
        175,
        74,
        165,
        71,
        134,
        139,
        48,
        27,
        166,
        77,
        146,
        158,
        231,
        83,
        111,
        229,
        122,
        60,
        211,
        133,
        230,
        220,
        105,
        92,
        41,
        55,
        46,
        245,
        40,
        244,
        102,
        143,
        54,
        65,
        25,
        63,
        161,
        1,
        216,
        80,
        73,
        209,
        76,
        132,
        187,
        208,
        89,
        18,
        169,
        200,
        196,
        135,
        130,
        116,
        188,
        159,
        86,
        164,
        100,
        109,
        198,
        173,
        186,
        3,
        64,
        52,
        217,
        226,
        250,
        124,
        123,
        5,
        202,
        38,
        147,
        118,
        126,
        255,
        82,
        85,
        212,
        207,
        206,
        59,
        227,
        47,
        16,
        58,
        17,
        182,
        189,
        28,
        42,
        223,
        183,
        170,
        213,
        119,
        248,
        152,
        2,
        44,
        154,
        163,
        70,
        221,
        153,
        101,
        155,
        167,
        43,
        172,
        9,
        129,
        22,
        39,
        253,
        19,
        98,
        108,
        110,
        79,
        113,
        224,
        232,
        178,
        185,
        112,
        104,
        218,
        246,
        97,
        228,
        251,
        34,
        242,
        193,
        238,
        210,
        144,
        12,
        191,
        179,
        162,
        241,
        81,
        51,
        145,
        235,
        249,
        14,
        239,
        107,
        49,
        192,
        214,
        31,
        181,
        199,
        106,
        157,
        184,
        84,
        204,
        176,
        115,
        121,
        50,
        45,
        127,
        4,
        150,
        254,
        138,
        236,
        205,
        93,
        222,
        114,
        67,
        29,
        24,
        72,
        243,
        141,
        128,
        195,
        78,
        66,
        215,
        61,
        156,
        180,
    }
    local F = {
    }
    for x = 0, 255, 1 do
        F[x] = a[x + 1]
        F[x + 256] = a[x + 1]
    end
    local function H(x)
        return ((x * x) * x) * (x * (x * -9) + 10)
    end
    local function m(x, C, u)
        return C + x * (u - C)
    end
    local function l(x, C)
        local u = x % 4
        if u == 0 then
            return C
        end
        if u == 1 then
            return -C
        end
        if u == 2 then
            return C * 0.5
        end
        return -C * 0.5
    end
    local function f(x)
        local C = h(x) % 256
        x = x - h(x)
        local u = H(x)
        return m(u, l(F[C], x), l(F[C + 1], x - 1))
    end
    local function s(x, C, u, h)
        C = C or 4
        u = u or 0.5
        h = h or 2
        local X = 0
        local D = 1
        local g = 1
        local o = 0
        for C = 1, C, 1 do
            X = X + f(x * g) * D
            o = o + D
            D = D * u
            g = g * h
        end
        return X / o
    end
    x.perlin1d = f
    x.perlinFractal = s
    local R = 1.6180339887499
    local y = 1.4142135623731
    local T = 1.7320508075689
    local k = 0.31830988618379
    local function K(x, h)
        h = h or 0
        local X = (C((x * 0.23) * R + h * 1.1) * 0.5 + C((x * 0.17) * y + h * 2.3) * 0.3) + C((x * 0.11) * T + h * 0.7) * 0.2
        local D = (C(((x * 0.41) * R + h * 3.1) + 1.7) * 0.4 + u(((x * 0.31) * y + h * 1.9) + 0.5) * 0.35) + C(((x * 0.19) * k + h * 2.7) + 2.1) * 0.25
        local g = 1 * C((x * 0.07) * R + h)
        return X * g + D * (1 - g)
    end
    local function n(x, h)
        h = h or 0
        return (C((x * 2.1) * R + h) * 0.4 + u((x * 1.7) * y + h * 1.3) * 0.35) + C((x * 3.3) * T + h * 0.9) * 0.25
    end
    x.organicWave = K
    x.microTremor = n
    function x.calculateHeadBob(x, u, h)
        u.headBobSmooth = u.headBobSmooth or vec3(0, 0, 0)
        u.stepPhase = u.stepPhase or 0
        u.lastStepSide = u.lastStepSide or 1
        local g = u.movementIntensitySmooth or 0
        if g <= 0.01 then
            local x = 1 - h * 5
            u.headBobSmooth.x = u.headBobSmooth.x * x
            u.headBobSmooth.y = u.headBobSmooth.y * x
            u.headBobSmooth.z = u.headBobSmooth.z * x
            d.x = u.headBobSmooth.x
            d.y = u.headBobSmooth.y
            d.z = u.headBobSmooth.z
            return d
        end
        local Q = u.rawRunSpeed or u.actualRunSpeed or 0
        local E = x.runEffectsThreshold or 0.5
        local j = Q > E
        local S = u.fatigue or 0
        local r = x.walkCycleFrequency or 1.8
        if j then
            local x = (Q - E) / (1 - E)
            r = r * (1 + x * 0.4)
        end
        u.walkTime = (u.walkTime or 0) + (h * r) * g
        local A = u.swayNoiseTime or u.walkTime
        local L = 1 + K(A * 0.5, 3000) * 0.3
        local a = C(u.walkTime * Z)
        if a > 0.9 and u.lastStepSide == -1 then
            u.lastStepSide = 1
            u.stepVariation = 0.9 + o() * 0.2
        elseif a < -0.9 and u.lastStepSide == 1 then
            u.lastStepSide = -1
            u.stepVariation = 0.9 + o() * 0.2
        end
        local F = u.stepVariation or 1
        local H = (x.stepBounceAmount or 1) * (1 + S * 0.3)
        local m = (x.headBobAmount or 0.03) * H
        local l = C((u.walkTime * Z) * 2)
        local f = X(l)
        f = f * f
        local s = (((f * m) * g) * L) * F
        local R = (n(A * 2, 4000) * 0.002) * g
        s = s + R
        local y = (x.headSwayAmount or 0.015) * H
        local T = ((C(u.walkTime * Z) * y) * g) * L
        local k = K(A * 0.3, 5000) * 0.15
        T = T * (1 + k * u.lastStepSide)
        local V = 8
        local B = D(1, V * h)
        u.headBobSmooth.x = u.headBobSmooth.x + (T - u.headBobSmooth.x) * B
        u.headBobSmooth.y = u.headBobSmooth.y + (s - u.headBobSmooth.y) * B
        d.x = u.headBobSmooth.x
        d.y = u.headBobSmooth.y
        d.z = 0
        return d
    end
    function x.calculateHeadBobRotation(x, h, X)
        h.headBobRotSmooth = h.headBobRotSmooth or vec3(0, 0, 0)
        local g = h.movementIntensitySmooth or 0
        if g <= 0.01 then
            local x = 1 - X * 5
            h.headBobRotSmooth.x = h.headBobRotSmooth.x * x
            h.headBobRotSmooth.y = h.headBobRotSmooth.y * x
            h.headBobRotSmooth.z = h.headBobRotSmooth.z * x
            E.x = h.headBobRotSmooth.x
            E.y = h.headBobRotSmooth.y
            E.z = h.headBobRotSmooth.z
            return E
        end
        local o = h.rawRunSpeed or h.actualRunSpeed or 0
        local Q = x.runEffectsThreshold or 0.5
        local d = h.fatigue or 0
        local j = (x.stepBounceAmount or 1) * (1 + d * 0.2)
        local S = h.swayNoiseTime or h.walkTime or 0
        local r = h.walkTime or 0
        local A = 1 + K(S * 0.4, 6000) * 0.25
        local L = (r * Z) * 2
        local a = r * Z
        local F = C(L)
        local H = u(L)
        local m = C(a)
        local l = ((x.rotationShake or 0.015) * j) * g
        local f = (F * l) * A
        local s = ((H * l) * 0.4) * A
        local R = ((m * l) * 0.6) * (h.lastStepSide or 1)
        local y = D(1, 8 * X)
        h.headBobRotSmooth.x = h.headBobRotSmooth.x + (f - h.headBobRotSmooth.x) * y
        h.headBobRotSmooth.y = h.headBobRotSmooth.y + (s - h.headBobRotSmooth.y) * y
        h.headBobRotSmooth.z = h.headBobRotSmooth.z + (R - h.headBobRotSmooth.z) * y
        E.x = h.headBobRotSmooth.x
        E.y = h.headBobRotSmooth.y
        E.z = h.headBobRotSmooth.z
        return E
    end
    function x.initSwayState(x)
        x.swaySmoothPitch = x.swaySmoothPitch or 0
        x.swaySmoothYaw = x.swaySmoothYaw or 0
        x.swaySmoothRoll = x.swaySmoothRoll or 0
        x.swayVariation = x.swayVariation or 1
        x.swayVariationTime = x.swayVariationTime or 0
        x.swayTime = x.swayTime or 0
        x.swayRandomPhase = x.swayRandomPhase or 0
        x.swayRandomTargets = x.swayRandomTargets or {
        }
        x.swayRandomTargets.pitch = x.swayRandomTargets.pitch or 0
        x.swayRandomTargets.yaw = x.swayRandomTargets.yaw or 0
        x.swayRandomTargets.roll = x.swayRandomTargets.roll or 0
        x.swayRandomCurrent = x.swayRandomCurrent or {
        }
        x.swayRandomCurrent.pitch = x.swayRandomCurrent.pitch or 0
        x.swayRandomCurrent.yaw = x.swayRandomCurrent.yaw or 0
        x.swayRandomCurrent.roll = x.swayRandomCurrent.roll or 0
        x.swayPhaseOffsets = x.swayPhaseOffsets or {
        }
        x.swayPhaseOffsets.pitch = x.swayPhaseOffsets.pitch or 0.33
        x.swayPhaseOffsets.yaw = x.swayPhaseOffsets.yaw or 0.67
        x.swayPhaseOffsets.roll = x.swayPhaseOffsets.roll or 0
        x.swayMomentum = x.swayMomentum or {
        }
        x.swayMomentum.pitch = x.swayMomentum.pitch or 0
        x.swayMomentum.yaw = x.swayMomentum.yaw or 0
        x.swayMomentum.roll = x.swayMomentum.roll or 0
        x.swayMicroMovements = x.swayMicroMovements or {
        }
        x.swayMicroMovements.pitch = x.swayMicroMovements.pitch or 0
        x.swayMicroMovements.yaw = x.swayMicroMovements.yaw or 0
        x.swayMicroMovements.roll = x.swayMicroMovements.roll or 0
        x.swayWeightShift = x.swayWeightShift or {
        }
        x.swayWeightShift.pitch = x.swayWeightShift.pitch or 0
        x.swayWeightShift.roll = x.swayWeightShift.roll or 0
        x.swayWeightShift.phase = x.swayWeightShift.phase or 0
        x.swayTerrain = x.swayTerrain or {
        }
        x.swayTerrain.pitch = x.swayTerrain.pitch or 0
        x.swayTerrain.roll = x.swayTerrain.roll or 0
        x.swayTerrain.timer = x.swayTerrain.timer or 0
        x.swayBreathingPhase = x.swayBreathingPhase or 0
        x.swayStepAsymmetry = x.swayStepAsymmetry or {
        }
        x.swayStepAsymmetry.leftStrength = x.swayStepAsymmetry.leftStrength or 1
        x.swayStepAsymmetry.rightStrength = x.swayStepAsymmetry.rightStrength or 1
        x.swayStepAsymmetry.timer = x.swayStepAsymmetry.timer or 0
    end
    local V = {
        pitch = 0,
        yaw = 0,
        roll = 0,
    }
    function x.calculateSway(C, u, h, X)
        if not u.swayInitialized then
            x.initSwayState(u)
            u.swayInitialized = true
        end
        X = X or 0
        local g = u.movementIntensitySmooth or 0
        local Q = u.rawRunSpeed or u.actualRunSpeed or 0
        local Z = u.fatigue or 0
        local d = C.breathingEnabled ~= false
        if not d and g < 0.01 then
            u.swaySmoothPitch = (u.swaySmoothPitch or 0) * 0.9
            u.swaySmoothYaw = (u.swaySmoothYaw or 0) * 0.9
            u.swaySmoothRoll = (u.swaySmoothRoll or 0) * 0.9
            V.pitch = u.swaySmoothPitch
            V.yaw = u.swaySmoothYaw
            V.roll = u.swaySmoothRoll
            return V
        end
        u.runIntensitySmooth = u.runIntensitySmooth or 0
        local E = Q > u.runIntensitySmooth and 4 or 1.5
        u.runIntensitySmooth = u.runIntensitySmooth + (Q - u.runIntensitySmooth) * D(1, E * h)
        local j = C.breathingFrequency or 0.8
        local S = (j + g * 0.8) + u.runIntensitySmooth * 0.4
        u.swayNoiseTime = (u.swayNoiseTime or o() * 100) + h * S
        local r = 1 + Z * 0.5
        local A = (1 + u.runIntensitySmooth * 0.8) + Z * 0.3
        local L = (C.breathingAmount or 2) * r
        local a = (C.breathingRollAmount or 1.5) * L
        local F = (C.breathingPitchAmount or 2) * L
        local H = (C.breathingYawAmount or 0.5) * L
        local m = (C.naturalRollAmount or 8) * A
        local l = (C.naturalPitchAmount or 8) * A
        local f = (C.naturalYawAmount or 8) * A
        local R = a + g * (m - a)
        local y = F + g * (l - F)
        local T = H + g * (f - H)
        local k = C.breathingOctaves or 4
        local K = C.breathingPersistence or 0.5
        local n = u.swayNoiseTime
        local B = 0
        local q = 1000
        local P = 2000
        local J = s(n * 0.2 + B, k, K, 2)
        local p = s((n * 0.5 + B) + 100, 3, K, 2)
        local W = s((n * 1 + B) + 200, 2, 0.6, 2)
        local i = ((J * 0.6 + p * 0.3) + W * 0.1) * R
        local e = s(n * 0.18 + q, k, K, 2)
        local b = s((n * 0.45 + q) + 100, 3, K, 2)
        local I = s((n * 0.9 + q) + 200, 2, 0.6, 2)
        local U = ((e * 0.6 + b * 0.3) + I * 0.1) * y
        local w = s(n * 0.15 + P, k, K, 2)
        local G = s((n * 0.4 + P) + 100, 3, K, 2)
        local O = s((n * 0.8 + P) + 200, 2, 0.6, 2)
        local z = ((w * 0.6 + G * 0.3) + O * 0.1) * T
        local c = 2.5
        local v = D(1, c * h)
        u.swaySmoothPitch = u.swaySmoothPitch + (U - u.swaySmoothPitch) * v
        u.swaySmoothYaw = u.swaySmoothYaw + (z - u.swaySmoothYaw) * v
        u.swaySmoothRoll = u.swaySmoothRoll + (i - u.swaySmoothRoll) * v
        V.pitch = u.swaySmoothPitch
        V.yaw = u.swaySmoothYaw
        V.roll = u.swaySmoothRoll
        local M = X * (C.crouchCameraShake or 0.4)
        if M > 0.01 then
            local x = u.swayNoiseTime * 5
            V.pitch = V.pitch + (s(x + 5000, 2, 0.5, 2) * M) * 0.3
            V.yaw = V.yaw + (s(x + 6000, 2, 0.5, 2) * M) * 0.2
        end
        local xA = u.lookVelocitySmooth or 0
        local CA = C.swayLookMultiplier or 0.5
        local uA = C.swayLookThreshold or 5
        if xA > uA and CA > 0 then
            local x = D(1, (xA - uA) / 50) * CA
            local C = u.swayNoiseTime * 8
            V.pitch = V.pitch + (s(C + 7000, 2, 0.6, 2) * x) * 3
            V.yaw = V.yaw + (s(C + 8000, 2, 0.6, 2) * x) * 2.5
            V.roll = V.roll + (s(C + 9000, 2, 0.6, 2) * x) * 2
        end
        return V
    end
    function x.calculateBreathing(x, C)
        if not x.breathingEnabled then
            j.x = 0
            j.y = 0
            j.z = 0
            return j, S
        end
        local u = C.movementIntensitySmooth or 0
        local h = 1 - u
        h = (h * h) * (1 * h)
        local X = C.fatigue or 0
        local D = 1 + X * 0.5
        if h < 0.01 then
            j.x = 0
            j.y = 0
            j.z = 0
            return j, S
        end
        local g = C.swayNoiseTime or 0
        local o = ((x.breathingAmount or 0.32) * h) * D
        local Q = K(g * 1, 3000)
        j.x = 0
        j.y = (Q * (x.breathingVerticalAmount or 0.025)) * o
        j.z = 0
        S.x = 0
        S.y = 0
        S.z = 0
        return j, S
    end
    function x.calculateHandheldShake(x, C, u, h, X)
        if not x.handheldShakeEnabled then
            r.x = 0
            r.y = 0
            r.z = 0
            A.x = 0
            A.y = 0
            A.z = 0
            return r, A
        end
        local g = Q(C.movementIntensitySmooth or 0, 0, 1)
        if g > 0.01 then
            C.fatigue = (C.fatigue or 0) + ((h and 1 or -1) * u) * 0.05
            C.fatigue = Q(C.fatigue, 0, 1)
            C.handheldShakeTime = (C.handheldShakeTime or 0) + u
            local Z = C.velocity and C.velocity:length() or 0
            local d = (x.handheldShakeAmount or 0.002) * g
            if X and ac.isKeyDown(X.SHIFT) then
                d = d * (x.fastFactor or 1.35)
            end
            local E = 1
            if x.crouchAllowInstability and (C.crouchProgress or 0) > 0.1 then
                E = 1 + ((x.crouchInstabilityMultiplier or 1.5) - 1) * C.crouchProgress
            end
            local j = D(1, Z)
            local S = ((d * E) * (1.6 * j)) * (1.8 * C.fatigue)
            C.handNoise = C.handNoise or vec3(0, 0, 0)
            C.handNoiseVel = C.handNoiseVel or vec3(0, 0, 0)
            L.x = (o() * 1) * S
            L.y = (o() * 1) * S
            L.z = (o() * 1) * S
            local a = (x.handheldShakeSpeed or 6) * u
            C.handNoiseVel.x = C.handNoiseVel.x + (L.x - C.handNoiseVel.x) * a
            C.handNoiseVel.y = C.handNoiseVel.y + (L.y - C.handNoiseVel.y) * a
            C.handNoiseVel.z = C.handNoiseVel.z + (L.z - C.handNoiseVel.z) * a
            local F = 1 - D(1, 3 * u)
            C.handNoiseVel.x = C.handNoiseVel.x * F
            C.handNoiseVel.y = C.handNoiseVel.y * F
            C.handNoiseVel.z = C.handNoiseVel.z * F
            C.handNoise.x = C.handNoise.x + C.handNoiseVel.x * u
            C.handNoise.y = C.handNoise.y + C.handNoiseVel.y * u
            C.handNoise.z = C.handNoise.z + C.handNoiseVel.z * u
            C.handNoise.x = Q(C.handNoise.x, -S, S)
            C.handNoise.y = Q(C.handNoise.y, -S, S)
            C.handNoise.z = Q(C.handNoise.z, -S, S)
            r.x = C.handNoise.x
            r.y = C.handNoise.y
            r.z = C.handNoise.z
            A.x = C.handNoise.x * 0.5
            A.y = C.handNoise.y * 0.5
            A.z = C.handNoise.z * 0.5
        else
            local x = 1 - D(1, 5 * u)
            local h = 1 - D(1, 8 * u)
            if C.handNoise then
                C.handNoise.x = C.handNoise.x * x
                C.handNoise.y = C.handNoise.y * x
                C.handNoise.z = C.handNoise.z * x
            end
            if C.handNoiseVel then
                C.handNoiseVel.x = C.handNoiseVel.x * h
                C.handNoiseVel.y = C.handNoiseVel.y * h
                C.handNoiseVel.z = C.handNoiseVel.z * h
            end
            r.x = 0
            r.y = 0
            r.z = 0
            A.x = 0
            A.y = 0
            A.z = 0
        end
        return r, A
    end
    local B = vec2(0, 0)
    function x.calculateFocusDrift(x, C, u)
        C.focusDriftOffset = C.focusDriftOffset or vec2(0, 0)
        C.focusDriftTarget = C.focusDriftTarget or vec2(0, 0)
        C.focusDriftChangeTime = C.focusDriftChangeTime or 0
        if not x.focusDriftEnabled then
            C.focusDriftOffset.x = 0
            C.focusDriftOffset.y = 0
            B.x = 0
            B.y = 0
            return B
        end
        local h = Q(C.movementIntensitySmooth or 0, 0, 1)
        if h > 0.05 then
            C.focusDriftChangeTime = C.focusDriftChangeTime + u
            if C.focusDriftChangeTime > 2 + o() * 3 then
                local u = (x.focusDriftAmount or 0.5) * h
                C.focusDriftTarget.x = (o() * 1) * u
                C.focusDriftTarget.y = (o() * 1) * u
                C.focusDriftChangeTime = 0
            end
            local X = u * (x.focusDriftSpeed or 0.15)
            C.focusDriftOffset.x = C.focusDriftOffset.x + (C.focusDriftTarget.x - C.focusDriftOffset.x) * X
            C.focusDriftOffset.y = C.focusDriftOffset.y + (C.focusDriftTarget.y - C.focusDriftOffset.y) * X
        else
            C.focusDriftTarget.x = 0
            C.focusDriftTarget.y = 0
            local x = 1 - D(1, 3 * u)
            C.focusDriftOffset.x = C.focusDriftOffset.x * x
            C.focusDriftOffset.y = C.focusDriftOffset.y * x
        end
        B.x = C.focusDriftOffset.x
        B.y = C.focusDriftOffset.y
        return B
    end
    function x.updateMovementIntensity(x, C, u, h)
        C.movementIntensitySmooth = C.movementIntensitySmooth or 0
        local X = Q(u / (x.moveSpeed or 1.5), 0, 1)
        local g = u > 0.01 and X or 0
        if g > C.movementIntensitySmooth then
            C.movementIntensitySmooth = C.movementIntensitySmooth + (g - C.movementIntensitySmooth) * D(1, h * 3.5)
        else
            C.movementIntensitySmooth = C.movementIntensitySmooth + (g - C.movementIntensitySmooth) * D(1, h * 2)
        end
        if C.movementIntensitySmooth < 0.005 then
            C.movementIntensitySmooth = 0
        end
        return C.movementIntensitySmooth
    end
    function x.applyStabilization(x, C)
        if not x.enableStabilization then
            return C
        end
        local u = x.stabilizationStrength or 0.3
        return {
            headBobOffset = C.headBobOffset * (1 - u),
            headBobRot = C.headBobRot * (1 - u),
            breathingOffset = C.breathingOffset * (1 - u * 0.5),
            handheldOffset = C.handheldOffset * (1 - u),
            handheldRot = C.handheldRot * (1 - u),
        }
    end
    return x
end)(...)