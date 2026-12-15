return (function(...)
    local m = {
    }
    local j = math.sin
    local w = math.cos
    local Y = math.abs
    local i = math.min
    local O = math.max
    local z = math.sqrt
    local y = math.random
    local E = math.clamp
    local L = math.exp
    local f = math.pi
    local K = 1.6180339887499
    local a = 1.4142135623731
    local U = 1.7320508075689
    local d = 2.2360679774998
    local r = 0.31830988618379
    local Q = 0.36787944117144
    local I = 0.69314718055995
    local o = {
        time = 0,
        driftTime = 0,
        gripTime = 0,
        tremorTime = 0,
        inertiaPitchVel = 0,
        inertiaYawVel = 0,
        inertiaPitchOffset = 0,
        inertiaYawOffset = 0,
        lastInputPitch = 0,
        lastInputYaw = 0,
        inputAccelPitch = 0,
        inputAccelYaw = 0,
        driftPitch = 0,
        driftYaw = 0,
        driftRoll = 0,
        driftTargetPitch = 0,
        driftTargetYaw = 0,
        driftTargetRoll = 0,
        gripNextEvent = 0,
        gripEventProgress = 0,
        gripEventDuration = 0,
        gripOffsetPitch = 0,
        gripOffsetYaw = 0,
        gripOffsetRoll = 0,
        gripTargetPitch = 0,
        gripTargetYaw = 0,
        gripTargetRoll = 0,
        motionEnergy = 0,
        tremorPitch = 0,
        tremorYaw = 0,
        tremorRoll = 0,
        headbobInfluence = 0,
        outputPitch = 0,
        outputYaw = 0,
        outputRoll = 0,
        outputOffsetX = 0,
        outputOffsetY = 0,
        debugMotionEnergy = 0,
        debugGripActive = false,
    }
    local P = {
        handInstabilityEnabled = true,
        handInstabilityAmount = 0.5,
        mouseInertiaEnabled = true,
        mouseInertiaMass = 0.35,
        mouseInertiaDamping = 4,
        mouseInertiaOvershoot = 0.15,
        microDriftEnabled = true,
        microDriftAmount = 0.12,
        microDriftSpeed = 0.3,
        gripAdjustEnabled = true,
        gripAdjustFrequency = 0.15,
        gripAdjustAmount = 0.2,
        motionTremorEnabled = true,
        motionTremorGain = 0.4,
        motionTremorDecay = 2.5,
        motionTremorAmount = 0.3,
        headbobInteractionEnabled = true,
        headbobInteractionAmount = 0.3,
        outputSmoothing = 8,
    }
    local H = {
    }
    for m, j in pairs(P) do
        H[m] = j
    end
    function m.setConfig(m)
        for j, w in pairs(P) do
            if m[j] ~= nil then
                H[j] = m[j]
            end
        end
    end
    function m.getConfig()
        return H
    end
    function m.getDefaultConfig()
        return P
    end
    function m.isEnabled()
        return H.handInstabilityEnabled
    end
    function m.setEnabled(m)
        H.handInstabilityEnabled = m
    end
    function m.setAmount(m)
        H.handInstabilityAmount = E(m, 0, 1)
    end
    function m.getAmount()
        return H.handInstabilityAmount
    end
    local function k(m, Y)
        local i = Y or 0
        return ((j((m * 0.13) * K + i * 1.7) * 0.35 + j(((m * 0.09) * U + i * 2.3) + 1.1) * 0.3) + w(((m * 0.07) * d + i * 0.9) + 2.7) * 0.2) + j(((m * 0.17) * Q + i * 3.1) + 0.5) * 0.15
    end
    local function R(m, Y)
        local i = Y or 0
        return (((j((m * 1.7) * K + i * 1.1) * 0.3 + w(((m * 2.3) * a + i * 2.7) + 0.8) * 0.25) + j(((m * 1.3) * U + i * 0.5) + 1.9) * 0.2) + w(((m * 3.1) * r + i * 1.9) + 2.3) * 0.15) + j(((m * 0.7) * d + i * 3.3) + 0.3) * 0.1
    end
    local function n(m, Y)
        local i = Y or 0
        return ((j((m * 3.7) * K + i) * 0.35 + w((m * 2.9) * a + i * 1.3) * 0.3) + j(((m * 4.3) * I + i * 2.1) + 1.5) * 0.2) + w(((m * 5.1) * Q + i * 0.7) + 2.9) * 0.15
    end
    local function D(m)
        if m < 0.3 then
            local j = m / 0.3
            return (j * j) * (1 * j)
        else
            local j = (m - 0.3) / 0.7
            return (1 - j) * (1 - j)
        end
    end
    local function x(m, j, w)
        if not H.mouseInertiaEnabled then
            o.inertiaPitchOffset = o.inertiaPitchOffset * (1 - i(1, 8 * w))
            o.inertiaYawOffset = o.inertiaYawOffset * (1 - i(1, 8 * w))
            return
        end
        local Y = H.mouseInertiaMass
        local z = H.mouseInertiaDamping
        local y = H.mouseInertiaOvershoot
        local f = (m - o.lastInputPitch) / O(w, 0.001)
        local K = (j - o.lastInputYaw) / O(w, 0.001)
        o.inputAccelPitch = o.inputAccelPitch + (f - o.inputAccelPitch) * i(1, 6 * w)
        o.inputAccelYaw = o.inputAccelYaw + (K - o.inputAccelYaw) * i(1, 6 * w)
        local a = m * o.lastInputPitch
        local U = j * o.lastInputYaw
        local d = a < 0 and 1.5 or 1
        local r = U < 0 and 1.5 or 1
        o.inertiaPitchVel = o.inertiaPitchVel + (((o.inputAccelPitch * Y) * y) * d) * w
        o.inertiaYawVel = o.inertiaYawVel + (((o.inputAccelYaw * Y) * y) * r) * w
        local Q = L(-z * w)
        o.inertiaPitchVel = o.inertiaPitchVel * Q
        o.inertiaYawVel = o.inertiaYawVel * Q
        o.inertiaPitchOffset = o.inertiaPitchOffset + o.inertiaPitchVel * w
        o.inertiaYawOffset = o.inertiaYawOffset + o.inertiaYawVel * w
        local I = z * 0.5
        o.inertiaPitchVel = o.inertiaPitchVel - o.inertiaPitchOffset * I
        o.inertiaYawVel = o.inertiaYawVel - o.inertiaYawOffset * I
        local P = 2
        o.inertiaPitchOffset = E(o.inertiaPitchOffset, -P, P)
        o.inertiaYawOffset = E(o.inertiaYawOffset, -P, P)
        o.lastInputPitch = m
        o.lastInputYaw = j
    end
    local function s(m)
        if not H.microDriftEnabled then
            o.driftPitch = o.driftPitch * (1 - i(1, 5 * m))
            o.driftYaw = o.driftYaw * (1 - i(1, 5 * m))
            o.driftRoll = o.driftRoll * (1 - i(1, 5 * m))
            return
        end
        local j = H.microDriftSpeed
        local w = H.microDriftAmount
        o.driftTime = o.driftTime + m * j
        local Y = k(o.driftTime, 100) * w
        local O = k(o.driftTime, 200) * w
        local z = (k(o.driftTime, 300) * w) * 0.6
        local y = i(1, 1.5 * m)
        o.driftPitch = o.driftPitch + (Y - o.driftPitch) * y
        o.driftYaw = o.driftYaw + (O - o.driftYaw) * y
        o.driftRoll = o.driftRoll + (z - o.driftRoll) * y
    end
    local function h(m)
        if not H.gripAdjustEnabled then
            o.gripOffsetPitch = o.gripOffsetPitch * (1 - i(1, 5 * m))
            o.gripOffsetYaw = o.gripOffsetYaw * (1 - i(1, 5 * m))
            o.gripOffsetRoll = o.gripOffsetRoll * (1 - i(1, 5 * m))
            return
        end
        o.gripTime = o.gripTime + m
        if o.gripEventProgress <= 0 then
            o.gripNextEvent = o.gripNextEvent - m
            if o.gripNextEvent <= 0 then
                local m = H.gripAdjustFrequency
                o.gripNextEvent = (0.5 + y() * 1.5) / O(m, 0.01)
                o.gripEventDuration = 0.3 + y() * 0.5
                local j = H.gripAdjustAmount
                o.gripTargetPitch = (y() * 1) * j
                o.gripTargetYaw = (y() * 1) * j
                o.gripTargetRoll = ((y() * 1) * j) * 0.5
                local w = y(1, 3)
                if w == 1 then
                    o.gripTargetYaw = o.gripTargetYaw * 0.4
                    o.gripTargetRoll = o.gripTargetRoll * 0.3
                elseif w == 2 then
                    o.gripTargetPitch = o.gripTargetPitch * 0.4
                    o.gripTargetRoll = o.gripTargetRoll * 0.3
                else
                    o.gripTargetPitch = o.gripTargetPitch * 0.5
                    o.gripTargetYaw = o.gripTargetYaw * 0.5
                end
                o.gripEventProgress = 0.001
                o.debugGripActive = true
            end
        end
        if o.gripEventProgress > 0 then
            o.gripEventProgress = o.gripEventProgress + m / O(o.gripEventDuration, 0.1)
            if o.gripEventProgress >= 1 then
                o.gripEventProgress = 0
                o.debugGripActive = false
            else
                local m = D(o.gripEventProgress)
                o.gripOffsetPitch = o.gripTargetPitch * m
                o.gripOffsetYaw = o.gripTargetYaw * m
                o.gripOffsetRoll = o.gripTargetRoll * m
            end
        else
            local j = 1 - i(1, 3 * m)
            o.gripOffsetPitch = o.gripOffsetPitch * j
            o.gripOffsetYaw = o.gripOffsetYaw * j
            o.gripOffsetRoll = o.gripOffsetRoll * j
        end
    end
    local function v(m, j, w)
        if not H.motionTremorEnabled then
            o.motionEnergy = o.motionEnergy * (1 - i(1, 5 * w))
            o.tremorPitch = o.tremorPitch * (1 - i(1, 5 * w))
            o.tremorYaw = o.tremorYaw * (1 - i(1, 5 * w))
            o.tremorRoll = o.tremorRoll * (1 - i(1, 5 * w))
            return
        end
        local Y = H.motionTremorGain
        local y = H.motionTremorDecay
        local E = H.motionTremorAmount
        local f = z(m * m + j * j) / O(w, 0.001)
        local K = (f * Y) * 0.01
        o.motionEnergy = o.motionEnergy + K * w
        o.motionEnergy = o.motionEnergy * L(-y * w)
        o.motionEnergy = i(o.motionEnergy, 1)
        o.debugMotionEnergy = o.motionEnergy
        o.tremorTime = o.tremorTime + w * (3 + o.motionEnergy * 5)
        local a = z(o.motionEnergy)
        local U = a * E
        o.tremorPitch = R(o.tremorTime, 400) * U
        o.tremorYaw = R(o.tremorTime, 500) * U
        o.tremorRoll = (R(o.tremorTime, 600) * U) * 0.5
    end
    local W = {
        pitch = 0,
        yaw = 0,
        roll = 0,
        offsetX = 0,
        offsetY = 0,
    }
    function m.update(m, w, O, z, y, E)
        if not H.handInstabilityEnabled or H.handInstabilityAmount <= 0 then
            local m = 1 - i(1, 5 * E)
            o.outputPitch = o.outputPitch * m
            o.outputYaw = o.outputYaw * m
            o.outputRoll = o.outputRoll * m
            o.outputOffsetX = o.outputOffsetX * m
            o.outputOffsetY = o.outputOffsetY * m
            W.pitch = o.outputPitch
            W.yaw = o.outputYaw
            W.roll = o.outputRoll
            W.offsetX = o.outputOffsetX
            W.offsetY = o.outputOffsetY
            return W
        end
        local L = H.handInstabilityAmount
        o.time = o.time + E
        x(m, w, E)
        s(E)
        h(E)
        v(m, w, E)
        local K = 1
        if H.headbobInteractionEnabled and O > 0.01 then
            local m = H.headbobInteractionAmount
            local w = y or 0
            local i = Y(j((w * f) * 2))
            i = i * i
            local E = z and 1.5 or 1
            K = 1 + ((O * m) * (0.5 + i * 0.5)) * E
            o.headbobInfluence = O * m
        else
            o.headbobInfluence = 0
        end
        local a = 0
        local U = 0
        local d = 0
        a = a + o.inertiaPitchOffset
        U = U + o.inertiaYawOffset
        a = a + o.driftPitch
        U = U + o.driftYaw
        d = d + o.driftRoll
        a = a + o.gripOffsetPitch
        U = U + o.gripOffsetYaw
        d = d + o.gripOffsetRoll
        a = a + o.tremorPitch
        U = U + o.tremorYaw
        d = d + o.tremorRoll
        a = a * K
        U = U * K
        d = d * K
        a = a * L
        U = U * L
        d = d * L
        local r = 0.001 * L
        local Q = o.driftYaw * r + (o.gripOffsetYaw * r) * 0.5
        local I = (o.driftPitch * r) * 0.7 + (o.gripOffsetPitch * r) * 0.3
        local P = H.outputSmoothing
        local k = i(1, P * E)
        o.outputPitch = o.outputPitch + (a - o.outputPitch) * k
        o.outputYaw = o.outputYaw + (U - o.outputYaw) * k
        o.outputRoll = o.outputRoll + (d - o.outputRoll) * k
        o.outputOffsetX = o.outputOffsetX + (Q - o.outputOffsetX) * k
        o.outputOffsetY = o.outputOffsetY + (I - o.outputOffsetY) * k
        W.pitch = o.outputPitch
        W.yaw = o.outputYaw
        W.roll = o.outputRoll
        W.offsetX = o.outputOffsetX
        W.offsetY = o.outputOffsetY
        return W
    end
    function m.reset()
        o.time = 0
        o.driftTime = 0
        o.gripTime = 0
        o.tremorTime = 0
        o.inertiaPitchVel = 0
        o.inertiaYawVel = 0
        o.inertiaPitchOffset = 0
        o.inertiaYawOffset = 0
        o.lastInputPitch = 0
        o.lastInputYaw = 0
        o.inputAccelPitch = 0
        o.inputAccelYaw = 0
        o.driftPitch = 0
        o.driftYaw = 0
        o.driftRoll = 0
        o.gripNextEvent = 1 + y() * 2
        o.gripEventProgress = 0
        o.gripOffsetPitch = 0
        o.gripOffsetYaw = 0
        o.gripOffsetRoll = 0
        o.motionEnergy = 0
        o.tremorPitch = 0
        o.tremorYaw = 0
        o.tremorRoll = 0
        o.headbobInfluence = 0
        o.outputPitch = 0
        o.outputYaw = 0
        o.outputRoll = 0
        o.outputOffsetX = 0
        o.outputOffsetY = 0
    end
    function m.getDebugInfo()
        return {
            motionEnergy = o.debugMotionEnergy,
            gripActive = o.debugGripActive,
            driftPitch = o.driftPitch,
            driftYaw = o.driftYaw,
            inertiaPitch = o.inertiaPitchOffset,
            inertiaYaw = o.inertiaYawOffset,
            tremorPitch = o.tremorPitch,
            tremorYaw = o.tremorYaw,
            headbobInfluence = o.headbobInfluence,
            outputPitch = o.outputPitch,
            outputYaw = o.outputYaw,
            outputRoll = o.outputRoll,
        }
    end
    o.gripNextEvent = 1 + y() * 2
    return m
end)(...)