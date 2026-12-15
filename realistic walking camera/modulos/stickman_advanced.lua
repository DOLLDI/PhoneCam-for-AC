return (function(...)
    local H = {
    }
    local A = {
    }
    local function M(H, A, M)
        return H + (A - H) * math.min(1, math.max(0, M))
    end
    local function t(H)
        H = math.min(1, math.max(0, H))
        return (H * H) * (1 * H)
    end
    local function q(H)
        H = math.min(1, math.max(0, H))
        return ((H * H) * H) * (H * (H * -9) + 10)
    end
    local function J(H)
        return 1 - (1 - H) * (1 - H)
    end
    local function b(H)
        return -(math.cos(math.pi * H) - 1) / 2
    end
    function H.getAnimState(H)
        if not A[H] then
            A[H] = {
                time = 0,
                walkPhase = 0,
                breathPhase = (math.random() * math.pi) * 2,
                idlePhase = (math.random() * math.pi) * 2,
                currentSpeed = 0,
                smoothedSpeed = 0,
                momentumSpeed = 0,
                speedVelocity = 0,
                isMoving = false,
                isRunning = false,
                isCrouching = false,
                wasMoving = false,
                wasRunning = false,
                crouchProgress = 0,
                crouchVelocity = 0,
                yaw = 0,
                lastYaw = 0,
                yawVelocity = 0,
                turnAmount = 0,
                smoothTurnAmount = 0,
                idleTimer = 0,
                weightShiftPhase = 0,
                weightShiftAmount = 0,
                weightShiftTarget = 0,
                nextWeightShiftTime = 2 + math.random() * 3,
                fidgetTimer = 0,
                fidgetType = 0,
                fidgetProgress = 0,
                leanForward = 0,
                leanSide = 0,
                bodyTwist = 0,
                fatigue = 0,
                lastStepSign = 1,
                stepImpact = 0,
                headPitch = 0,
                headYaw = 0,
                headTilt = 0,
                headLookTarget = 0,
                armSwingMomentum = 0,
                microTime = math.random() * 100,
                microOffset = vec3(0, 0, 0),
                breathDepth = 1,
                breathRate = 1,
            }
        end
        return A[H]
    end
    function H.updateFromWalkingState(A, t, q)
        local J = H.getAnimState(A)
        if not t then
            return J
        end
        q = q or 0.016
        J.time = J.time + q
        local b = t.currentSpeed or 0
        local w = b - J.smoothedSpeed
        J.speedVelocity = J.speedVelocity + (w * q) * 8
        J.speedVelocity = J.speedVelocity * (1 - q * 4)
        J.smoothedSpeed = J.smoothedSpeed + (J.speedVelocity * q) * 60
        J.smoothedSpeed = math.max(0, J.smoothedSpeed)
        J.currentSpeed = J.smoothedSpeed
        J.wasMoving = J.isMoving
        J.wasRunning = J.isRunning
        J.isMoving = J.currentSpeed > 0.1
        J.isRunning = J.currentSpeed > 1
        local R = t.crouchProgress or 0
        local U = R - J.crouchProgress
        J.crouchVelocity = J.crouchVelocity + (U * q) * 12
        J.crouchVelocity = J.crouchVelocity * (1 - q * 6)
        J.crouchProgress = J.crouchProgress + (J.crouchVelocity * q) * 30
        J.crouchProgress = math.max(0, math.min(1, J.crouchProgress))
        J.isCrouching = J.crouchProgress > 0.3
        local X = t.yaw or 0
        local I = X - J.yaw
        if I > 180 then
            I = I - 360
        end
        if I < -180 then
            I = I + 360
        end
        J.yawVelocity = M(J.yawVelocity, I, q * 8)
        J.yaw = J.yaw + (J.yawVelocity * q) * 10
        J.turnAmount = J.yawVelocity
        J.smoothTurnAmount = M(J.smoothTurnAmount, J.turnAmount, q * 5)
        J.feetYaw = J.feetYaw or J.yaw
        if J.isMoving then
            J.feetYaw = J.yaw
        else
            local H = J.yaw - J.feetYaw
            if H > 180 then
                H = H - 360
            end
            if H < -180 then
                H = H + 360
            end
            if math.abs(H) > 30 then
                J.feetYaw = J.feetYaw + (H * q) * 0.8
            end
        end
        J.bodyToHeadTwist = J.yaw - J.feetYaw
        if J.bodyToHeadTwist > 180 then
            J.bodyToHeadTwist = J.bodyToHeadTwist - 360
        end
        if J.bodyToHeadTwist < -180 then
            J.bodyToHeadTwist = J.bodyToHeadTwist + 360
        end
        if J.isMoving then
            local H = 8 + J.currentSpeed * 1.5
            J.walkPhase = J.walkPhase + H * q
            local A = math.sin(J.walkPhase) > 0 and 1 or -1
            if A ~= J.lastStepSign then
                J.stepImpact = 0.5 + J.currentSpeed * 0.1
                J.lastStepSign = A
            end
        else
            J.walkPhase = J.walkPhase * (1 - q * 2)
        end
        J.stepImpact = J.stepImpact * (1 - q * 10)
        local m = b - J.momentumSpeed
        J.momentumSpeed = M(J.momentumSpeed, b, q * 3)
        local g = m * 0.02 + J.currentSpeed * 0.015
        J.leanForward = M(J.leanForward, g, q * 5)
        local S = (-J.smoothTurnAmount * 0.003) * (1 + J.currentSpeed * 0.3)
        J.leanSide = M(J.leanSide, S, q * 4)
        local L = J.smoothTurnAmount * 0.02
        J.bodyTwist = M(J.bodyTwist, L, q * 6)
        J.fatigue = t.fatigue or 0
        J.breathRate = (1 + J.fatigue * 0.5) + (J.isRunning and 0.3 or 0)
        J.breathDepth = (1 + J.fatigue * 0.3) + (J.isRunning and 0.2 or 0)
        J.breathPhase = J.breathPhase + (q * 2.5) * J.breathRate
        J.idleLookTimer = J.idleLookTimer or 0
        J.idleLookTarget = J.idleLookTarget or 0
        J.idleLookCurrent = J.idleLookCurrent or 0
        J.idleBodySway = J.idleBodySway or 0
        if not J.isMoving then
            J.idleTimer = J.idleTimer + q
            J.idlePhase = J.idlePhase + q * 0.5
            if J.idleTimer > J.nextWeightShiftTime then
                local H = J.weightShiftTarget > 0 and 1 or -1
                J.weightShiftTarget = -H * (0.8 + math.random() * 0.4)
                J.nextWeightShiftTime = (J.idleTimer + 1.5) + math.random() * 2
            end
            local H = 0.8 + math.abs(J.weightShiftTarget - J.weightShiftAmount) * 0.5
            J.weightShiftAmount = M(J.weightShiftAmount, J.weightShiftTarget, q * H)
            J.idleLookTimer = J.idleLookTimer + q
            if J.idleLookTimer > 4 + math.random() * 6 then
                J.idleLookTimer = 0
                J.idleLookTarget = (math.random() - 0.5) * 40
            end
            J.idleLookCurrent = M(J.idleLookCurrent, J.idleLookTarget, q * 0.5)
            local A = math.sin(J.idlePhase * 0.3) * 0.04 + J.weightShiftAmount * 0.03
            J.idleBodySway = M(J.idleBodySway, A, q * 2.5)
            if J.fidgetTimer <= 0 then
                if math.random() < 0.015 then
                    J.fidgetType = math.random(1, 4)
                    J.fidgetProgress = 0
                    J.fidgetTimer = 2 + math.random() * 3
                end
            else
                J.fidgetTimer = J.fidgetTimer - q
                J.fidgetProgress = math.min(1, J.fidgetProgress + q * 1.5)
            end
        else
            J.idleTimer = 0
            J.weightShiftAmount = M(J.weightShiftAmount, 0, q * 4)
            J.idleLookCurrent = M(J.idleLookCurrent, 0, q * 3)
            J.idleBodySway = M(J.idleBodySway, 0, q * 4)
            J.fidgetTimer = 0
            J.fidgetProgress = 0
        end
        J.microTime = J.microTime + q
        local B = J.isMoving and 0.002 or 0.006
        J.microOffset = vec3(math.sin(J.microTime * 1.1) * B + (math.sin(J.microTime * 3.2) * B) * 0.3, (math.sin(J.microTime * 2.2) * B) * 0.5 + (math.sin(J.microTime * 4) * B) * 0.2, math.sin(J.microTime * 3.9) * B + (math.sin(J.microTime * 3.5) * B) * 0.25)
        J.headYaw = M(J.headYaw, J.smoothTurnAmount * 0.3 + J.idleLookCurrent * 0.02, q * 3)
        J.headTilt = M(J.headTilt, J.leanSide * 20 + J.weightShiftAmount * 5, q * 4)
        if J.isMoving then
            J.headPitch = (math.sin(J.walkPhase * 2) * 0.02) * math.min(1, J.currentSpeed * 0.3)
        else
            local H = math.sin(J.idlePhase * 0.8) * 0.008
            H = H + math.sin(J.idlePhase * 0.15) * 0.005
            J.headPitch = H
        end
        return J
    end
    function H.updateFromSimple(A, M, t, q, J, b, w)
        local R = H.getAnimState(A)
        w = w or 0.016
        R.time = R.time + w
        local U = {
            currentSpeed = J or t and 5 or M and 1.5 or 0,
            crouchProgress = q and 1 or 0,
            yaw = b or 0,
            fatigue = 0,
        }
        return H.updateFromWalkingState(A, U, w)
    end
    local function w(H, A, M, t)
        render.debugSphere(H, M, t)
        render.debugSphere(A, M, t)
        render.debugLine(H, A, t)
    end
    local function R(H, A, M)
        local t = rgbm(0, 0, 0, M * 0.3)
        render.debugSphere(vec3(H.x, H.y + 0.02, H.z), A, t)
    end
    function H.draw(H, A, q, J, b, R)
        if not A or not q then
            return
        end
        local U = {
            NONE = 0,
            WAVE = 1,
            POINT = 2,
            THUMBS_UP = 3,
            STOP = 4,
            DANCE = 5,
        }
        b = b or 0
        R = R or U.NONE
        local X = q.walkPhase
        local I = t(q.currentSpeed / 5)
        local m = I
        local g = math.sin(q.breathPhase) * q.breathDepth
        local S = q.isMoving
        local L = math.sin(X)
        local B = math.sin(X * 2)
        local Z = math.cos(X)
        local h = 1.75
        local c = 1.15
        local V = M(h, c, q.crouchProgress)
        local a = 0.45
        local l = 0.42
        local T = 0.4
        local d = M(0.5, 0.4, q.crouchProgress)
        local j = 0.12
        local r = 0.11
        local D = 0.28
        local G = 0.26
        local f = 0.18
        local p = 0.22
        local x = 0.04
        local P = 0.035
        local o = 0.06
        local F = rgbm(0.96, 0.8, 0.69, 1)
        local z = q.isRunning and rgbm(0.9, 0.4, 0.2, 1) or rgbm(0.3, 0.5, 0.8, 1)
        local E = rgbm(0.25, 0.25, 0.35, 1)
        local u = rgbm(0.15, 0.15, 0.15, 1)
        local e = math.rad(q.yaw)
        local n = vec3(-math.sin(e), 0, -math.cos(e))
        local N = vec3(-n.z, 0, n.x)
        local K = math.rad(q.feetYaw or q.yaw)
        local O = vec3(-math.sin(K), 0, -math.cos(K))
        local Y = vec3(-O.z, 0, O.x)
        local y = (q.bodyToHeadTwist or 0) / 90
        local k = A.y - V
        local Q = 0.35 + I * 0.35
        local v = 0.25 + I * 0.3
        local W = 0.03 + I * 0.05
        local H2 = 0.025 + I * 0.025
        local A2 = (m * math.abs(B)) * W
        A2 = A2 + q.stepImpact * 0.02
        local M2 = 1 + g * 0.06
        local t2 = g * 0.02
        local q2 = (1 - m) * (math.sin(q.idlePhase * 0.7) * 0.06 + math.sin(q.idlePhase * 3.1) * 0.04)
        local J2 = q.weightShiftAmount * 0.15
        local b2 = ((m * L) * H2 + q2) + J2
        local w2 = (((k + a) + T * 0.95) + A2) + t2
        local R2 = vec3((A.x + N.x * b2) + q.microOffset.x, w2 + q.microOffset.y, (A.z + N.z * b2) + q.microOffset.z)
        local C2 = (L * Q) * m
        local s2 = (-L * Q) * m
        local U2 = math.max(0, L)
        local i2 = math.max(0, -L)
        local X2 = (m * t(U2)) * 0.15 + q.stepImpact * 0.015
        local I2 = (m * t(i2)) * 0.15 + q.stepImpact * 0.015
        if q.isRunning then
            X2 = X2 * 1.5
            I2 = I2 * 1.5
        end
        X2 = X2 * (1 - q.crouchProgress * 0.6)
        I2 = I2 * (1 - q.crouchProgress * 0.6)
        local m2 = vec3(R2.x - Y.x * f, R2.y, R2.z - Y.z * f)
        local g2 = (math.sin(C2) * l) * 1.5
        if L < -0.3 then
            g2 = g2 * 0.3
        end
        local S2 = vec3(m2.x + O.x * g2, k + X2, m2.z + O.z * g2)
        local L2 = m2.y - l * 0.9
        local B2 = 0.08 + (m * t(math.abs(L))) * 0.18
        B2 = B2 + q.stepImpact * 0.15
        B2 = B2 + q.crouchProgress * 0.3
        if not S then
            local H = q.weightShiftAmount or 0
            B2 = (B2 + 0.12) + math.max(0, H) * 0.2
        end
        local Z2 = vec3(((m2.x + S2.x) * 0.5 + O.x * B2) - Y.x * 0.025, (L2 + X2 * 0.4) - q.crouchProgress * 0.15, ((m2.z + S2.z) * 0.5 + O.z * B2) - Y.z * 0.025)
        local h2 = S2
        local c2 = vec3(R2.x + Y.x * f, R2.y, R2.z + Y.z * f)
        local V2 = (math.sin(s2) * l) * 1.5
        if L > 0.3 then
            V2 = V2 * 0.3
        end
        local a2 = vec3(c2.x + O.x * V2, k + I2, c2.z + O.z * V2)
        local l2 = c2.y - l * 0.9
        local T2 = 0.08 + (m * t(math.abs(-L))) * 0.18
        T2 = T2 + q.stepImpact * 0.15
        T2 = T2 + q.crouchProgress * 0.3
        if not S then
            local H = q.weightShiftAmount or 0
            T2 = (T2 + 0.12) + math.max(0, -H) * 0.2
        end
        local d2 = vec3(((c2.x + a2.x) * 0.5 + O.x * T2) + Y.x * 0.025, (l2 + I2 * 0.4) - q.crouchProgress * 0.15, ((c2.z + a2.z) * 0.5 + O.z * T2) + Y.z * 0.025)
        local j2 = a2
        local r2 = q.idleBodySway or 0
        local D2 = (m * L) * 0.025 + q.bodyTwist * 0.3
        local G2 = y * 0.15
        local f2 = vec3(Y.x * 0.6 + N.x * 0.4, 0, Y.z * 0.6 + N.z * 0.4)
        local p2 = vec3(R2.x + f2.x * (((D2 + q.leanSide * 0.1) + r2) + G2), R2.y + (d * 0.6) * M2, R2.z + f2.z * (((D2 + q.leanSide * 0.1) + r2) + G2))
        local x2 = vec3(Y.x * 0.3 + N.x * 0.7, 0, Y.z * 0.3 + N.z * 0.7)
        local P2 = vec3(p2.x + (x2.x * D2) * 0.2, R2.y + d * M2, p2.z + (x2.z * D2) * 0.2)
        local o2 = (-m * L) * 0.08 - q.bodyTwist * 0.5
        local F2 = g * 0.012
        local z2 = vec3((P2.x - N.x * p) + n.x * o2, P2.y + F2, (P2.z - N.z * p) + n.z * o2)
        local E2 = vec3((P2.x + N.x * p) - n.x * o2, P2.y + F2, (P2.z + N.z * p) - n.z * o2)
        local u2 = vec3(P2.x, P2.y + j * 0.3, P2.z)
        local e2 = (m * B) * 0.01 + q.headPitch
        local n2 = (q.idleLookCurrent or 0) * 0.01
        local N2 = ((m * L) * 0.015 + q.headYaw * 0.05) + n2
        if not S then
            e2 = e2 + math.sin(q.idlePhase * 0.6) * 0.004
            e2 = e2 + math.sin(q.idlePhase * 1.45) * 0.003
            N2 = N2 + math.sin(q.idlePhase * 1.9) * 0.006
            N2 = N2 + math.sin(q.idlePhase * 0.85) * 0.004
        end
        local K2 = (q.weightShiftAmount or 0) * 0.02
        local O2 = vec3(u2.x + N.x * (N2 + K2), ((u2.y + j) + r) + e2, u2.z + N.z * (N2 + K2))
        local Y2 = (-L * v) * m
        local y2 = (L * v) * m
        local k2 = 0.25 + (m * math.abs(-L)) * 0.45
        local Q2 = 0.25 + (m * math.abs(L)) * 0.45
        local v2 = 0.08
        local W2 = 0.08
        if not S then
            Y2 = 0.15 + math.sin(q.idlePhase * 0.25) * 0.08
            y2 = 0.15 + math.sin(q.idlePhase * 0.78) * 0.08
            k2 = 0.35 + math.sin(q.idlePhase * 0.3) * 0.1
            Q2 = 0.35 + math.sin(q.idlePhase * 1.35) * 0.1
            v2 = 0.18 + (q.weightShiftAmount or 0) * 0.08
            W2 = 0.18 - (q.weightShiftAmount or 0) * 0.08
            if q.fidgetType == 4 and q.fidgetProgress < 1 then
                local H = math.sin(q.fidgetProgress * math.pi)
                W2 = W2 + H * 0.08
                Q2 = Q2 + H * 0.15
            end
        end
        local HK = 0
        local AK = 0
        local MK = 0
        local tK = 0
        local qK = 0
        local JK = 0
        local bK = math.sin(b * math.pi)
        if R == U.WAVE then
            HK = bK * 0.9
            AK = bK * 0.3
            tK = (math.sin((b * math.pi) * 8) * bK) * 0.3
            Q2 = 0.7 + bK * 0.2
            qK = bK * 0.1
        elseif R == U.POINT then
            MK = bK * 0.8
            HK = bK * 0.2
            Q2 = 0.1
            JK = bK * 0.15
        elseif R == U.THUMBS_UP then
            HK = bK * 0.5
            MK = bK * 0.4
            Q2 = 0.6
            qK = bK * 0.2
        elseif R == U.STOP then
            HK = bK * 1
            MK = bK * 0.1
            Q2 = 0.15
            qK = bK * 0.15
        elseif R == U.DANCE then
            local H = (b * math.pi) * 4
            HK = 0.3 + (math.sin(H) * 0.3) * bK
            AK = 0.2 + (math.cos(H * 0.5) * 0.2) * bK
            Y2 = Y2 + (math.sin(H + math.pi) * 0.4) * bK
            k2 = 0.5 + (math.sin(H) * 0.3) * bK
        end
        local wK = 0.06
        local RK = 0.08
        local CK = vec3((z2.x + (n.x * math.sin(Y2)) * D) - N.x * v2, z2.y - D * 0.7, (z2.z + (n.z * math.sin(Y2)) * D) - N.z * v2)
        local sK = vec3((CK.x + ((n.x * math.sin(Y2)) * G) * k2) - (N.x * v2) * 0.2, CK.y - G * (1 - k2 * 0.2), (CK.z + ((n.z * math.sin(Y2)) * G) * k2) - (N.z * v2) * 0.2)
        local UK = vec3(sK.x, sK.y - RK, sK.z)
        local iK = vec3((E2.x + (n.x * math.sin(y2)) * D) + N.x * W2, E2.y - D * 0.7, (E2.z + (n.z * math.sin(y2)) * D) + N.z * W2)
        local XK = vec3((iK.x + (N.x * AK) * D) + (n.x * MK) * D, iK.y + (HK * D) * 1.5, (iK.z + (N.z * AK) * D) + (n.z * MK) * D)
        local IK = vec3((XK.x + ((n.x * math.sin(y2)) * G) * Q2) + (N.x * tK) * 0.5, (XK.y - G * (1 - Q2 * 0.25)) + (HK * G) * 0.3, XK.z + ((n.z * math.sin(y2)) * G) * Q2)
        local mK = vec3((IK.x + (n.x * JK) * RK) + (N.x * tK) * RK, (IK.y - RK * (1 - qK * 2)) + (HK * RK) * 0.3, IK.z + (n.z * JK) * RK)
        render.debugSphere(O2, r, F)
        w(u2, vec3(O2.x, O2.y - r, O2.z), P * 0.7, F)
        w(R2, p2, o, z)
        w(p2, P2, o * 0.9, z)
        w(z2, E2, P, z)
        w(z2, CK, P, z)
        w(CK, sK, P * 0.85, F)
        w(sK, UK, P * 0.6, F)
        render.debugSphere(CK, x, F)
        render.debugSphere(sK, x * 0.7, F)
        render.debugSphere(UK, x * 0.6, F)
        w(E2, XK, P, z)
        w(XK, IK, P * 0.85, F)
        w(IK, mK, P * 0.6, F)
        render.debugSphere(XK, x, F)
        render.debugSphere(IK, x * 0.7, F)
        render.debugSphere(mK, x * 0.6, F)
        w(m2, c2, P, E)
        w(m2, Z2, P, E)
        w(Z2, h2, P * 0.9, E)
        render.debugSphere(Z2, x, E)
        render.debugSphere(h2, x * 0.9, u)
        w(c2, d2, P, E)
        w(d2, j2, P * 0.9, E)
        render.debugSphere(d2, x, E)
        render.debugSphere(j2, x * 0.9, u)
        if J and J ~= "" then
            local H = vec3(O2.x, (O2.y + r) + 0.3, O2.z)
            render.debugText(H, J, rgbm(1, 1, 1, 0.9), 0.8)
        end
    end
    function H.cleanup(H)
        A[H] = nil
    end
    function H.getThirdPersonCamera(H, A, M)
        M = M or {
        }
        local t = M.distance or 3
        local q = M.height or 1.8
        local J = M.smoothing or 8
        local b = math.rad(A)
        local w = vec3(-math.sin(b), 0, -math.cos(b))
        local R = vec3(H.x - w.x * t, H.y + q, H.z - w.z * t)
        local U = vec3(H.x, H.y + 1.5, H.z)
        return R, U
    end
    return H
end)(...)