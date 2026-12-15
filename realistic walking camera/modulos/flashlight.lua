return (function(...)
    local X = {
    }
    local o = math.sin
    local B = math.cos
    local T = math.min
    local E = math.max
    local b = math.clamp
    local G = 1.6180339887499
    local x = 1.4142135623731
    local n = 1.7320508075689
    local W = 0.31830988618379
    local function F(X, T)
        T = T or 0
        local E = (o((X * 0.23) * G + T * 1.1) * 0.5 + o((X * 0.17) * x + T * 2.3) * 0.3) + o((X * 0.11) * n + T * 0.7) * 0.2
        local b = (o(((X * 0.41) * G + T * 3.1) + 1.7) * 0.4 + B(((X * 0.31) * x + T * 1.9) + 0.5) * 0.35) + o(((X * 0.19) * W + T * 2.7) + 2.1) * 0.25
        local F = 1 * o((X * 0.07) * G + T)
        return E * F + b * (1 - F)
    end
    local function J(X, T)
        T = T or 0
        return (o((X * 2.1) * G + T) * 0.4 + B((X * 1.7) * x + T * 1.3) * 0.35) + o((X * 3.3) * n + T * 0.9) * 0.25
    end
    local f = nil
    local w = {
        enabled = false,
        time = 0,
        swayX = 0,
        swayY = 0,
        swayZ = 0,
        swayPitch = 0,
        swayYaw = 0,
        intensitySmooth = 0,
        lastCameraLook = nil,
        cameraDeltaPitch = 0,
        cameraDeltaYaw = 0,
        cameraLagPitch = 0,
        cameraLagYaw = 0,
        tremorX = 0,
        tremorY = 0,
        tremorPitch = 0,
        tremorYaw = 0,
        runningTiltCurrent = 0,
        strobePhase = 0,
        strobeOn = true,
        nextRandomOffset = 0,
        phoneFlashActive = false,
        phoneFlashPhase = 0,
        phoneFlashTimer = 0,
        phoneFlashPhotoTaken = false,
        sosPhase = 0,
        sosTimer = 0,
        sosOn = false,
        prevToggleKeyState = false,
        prevPhoneFlashKeyState = false,
    }
    local e = {
        enabled = false,
        color = rgb(0.95, 0.9, 0.8),
        brightness = 15,
        spot = 55,
        sharpness = 0.85,
        range = 25,
        heightOffset = 0,
        depthOffset = 0.15,
        lateralOffset = 0,
        enableShadows = true,
        showInReflections = true,
        walkSwayEnabled = true,
        walkSwayAmount = 0.08,
        walkSwaySpeed = 1,
        walkSwayPitchAmount = 3,
        walkSwayYawAmount = 4,
        idleSwayEnabled = true,
        idleSwayAmount = 0.015,
        idleSwaySpeed = 0.3,
        idleSwayPitchAmount = 0.8,
        idleSwayYawAmount = 0.5,
        transitionSpeed = 3,
        cameraSwayEnabled = true,
        cameraSwayAmount = 0.15,
        cameraSwayRecovery = 3,
        tremorEnabled = true,
        tremorAmount = 0.02,
        tremorSpeed = 8,
        tremorRunMultiplier = 2.5,
        tremorDirectionAmount = 1.5,
        runningTiltEnabled = true,
        runningTiltAmount = 15,
        runningTiltSpeed = 8,
        toggleKey = 81,
        phoneFlashKey = 70,
        flashStyle = 1,
        flashIntensity = 3,
        phoneFlashTakePhoto = false,
        phoneFlashSteadyTime = 1,
        phoneFlashBlinkTime = 0.2,
        phoneFlashGapAfterSteady = 0.15,
        phoneFlashGapBetweenBlinks = 0.08,
        strobeEnabled = false,
        strobeFrequency = 10,
        strobeDutyCycle = 0.5,
        strobeRandomness = 0,
        strobeMinBrightness = 0,
        sosDotDuration = 0.15,
        sosDashDuration = 0.45,
        sosGapDuration = 0.15,
        sosLetterGap = 0.35,
        sosRepeatGap = 1.5,
    }
    local I = {
    }
    for X, o in pairs(e) do
        I[X] = o
    end
    function X.getConfig()
        return I
    end
    function X.getDefaultConfig()
        return e
    end
    function X.setConfig(X, o)
        if I[X] ~= nil then
            I[X] = o
        end
    end
    function X.isEnabled()
        return I.enabled and f ~= nil
    end
    function X.enable()
        if not f then
            f = ac.LightSource(ac.LightType.Regular)
        end
        I.enabled = true
        w.enabled = true
    end
    function X.disable()
        if f then
            f:dispose()
            f = nil
        end
        I.enabled = false
        w.enabled = false
    end
    function X.toggle()
        if I.enabled then
            X.disable()
        else
            X.enable()
        end
    end
    function X.triggerPhoneFlash()
        if w.phoneFlashActive then
            return
        end
        w.phoneFlashActive = true
        w.phoneFlashPhase = 1
        w.phoneFlashTimer = 0
        w.phoneFlashPhotoTaken = false
        if not f then
            f = ac.LightSource(ac.LightType.Regular)
        end
        I.enabled = true
        w.enabled = true
    end
    function X.isPhoneFlashReady()
        return not w.phoneFlashActive
    end
    function X.triggerSOS()
        w.sosPhase = 0
        w.sosTimer = 0
        w.sosOn = false
    end
    local function L(X, o)
        local B = w.time
        local T = I.walkSwaySpeed
        local E = I.walkSwayAmount * o
        local b = F((B * T) * 1.2, 100) * E
        local G = (F((B * T) * 0.9, 200) * E) * 0.6
        local x = (F((B * T) * 1, 300) * E) * 0.3
        if o > 0.5 then
            local X = (o - 0.5) * 2
            b = b + ((J(B * 3, 400) * E) * X) * 0.5
            G = G + ((J(B * 3.2, 500) * E) * X) * 0.3
        end
        local n = (F((B * T) * 0.8, 600) * I.walkSwayPitchAmount) * o
        local W = (F((B * T) * 1.1, 700) * I.walkSwayYawAmount) * o
        return b, G, x, n, W
    end
    local function v(X)
        local o = w.time
        local B = I.idleSwaySpeed
        local T = I.idleSwayAmount
        local E = F((o * B) * 0.7, 800) * T
        local b = (F((o * B) * 0.5, 900) * T) * 0.8
        local G = (F((o * B) * 0.6, 1000) * T) * 0.2
        local x = F((o * B) * 0.4, 1100) * I.idleSwayPitchAmount
        local n = F((o * B) * 0.5, 1200) * I.idleSwayYawAmount
        return E, b, G, x, n
    end
    local function k(X, T)
        if not I.tremorEnabled then
            return 0, 0, 0, 0
        end
        local E = w.time
        local b = I.tremorSpeed
        local n = I.tremorAmount
        local W = 1 + T * I.tremorRunMultiplier
        n = n * W
        local F = J(E * b, 1300) * n + (o(((E * b) * G) * 2) * n) * 0.3
        local f = (J((E * b) * 1.1, 1400) * n) * 0.8 + (B(((E * b) * x) * 2.6) * n) * 0.25
        local e = I.tremorDirectionAmount * W
        local L = J((E * b) * 0.9, 1500) * e
        local v = J((E * b) * 1.2, 1600) * e
        return F, f, L, v
    end
    local function y(X, o)
        if not I.cameraSwayEnabled then
            w.cameraLagPitch = 0
            w.cameraLagYaw = 0
            return
        end
        if w.lastCameraLook then
            local X = math.asin(o.y) - math.asin(w.lastCameraLook.y)
            local B = math.atan2(o.x, o.z)
            local T = math.atan2(w.lastCameraLook.x, w.lastCameraLook.z)
            local E = B - T
            if E > math.pi then
                E = E - 2 * math.pi
            end
            if E < -math.pi then
                E = E + 2 * math.pi
            end
            local G = I.cameraSwayAmount
            w.cameraLagPitch = w.cameraLagPitch - math.deg(X) * G
            w.cameraLagYaw = w.cameraLagYaw - math.deg(E) * G
            local x = 15
            w.cameraLagPitch = b(w.cameraLagPitch, -x, x)
            w.cameraLagYaw = b(w.cameraLagYaw, -x, x)
        end
        local B = I.cameraSwayRecovery * X
        w.cameraLagPitch = w.cameraLagPitch * (1 - T(1, B))
        w.cameraLagYaw = w.cameraLagYaw * (1 - T(1, B))
        w.lastCameraLook = o:clone()
    end
    local Y = 1
    local R = 2
    local g = 3
    local function m(X)
        local o = X.sosDotDuration
        local B = X.sosDashDuration
        local T = X.sosGapDuration
        local E = X.sosLetterGap
        local b = X.sosRepeatGap
        local G = {
        }
        G[#G + 1] = {
            true,
            o,
        }
        G[#G + 1] = {
            false,
            T,
        }
        G[#G + 1] = {
            true,
            o,
        }
        G[#G + 1] = {
            false,
            T,
        }
        G[#G + 1] = {
            true,
            o,
        }
        G[#G + 1] = {
            false,
            E,
        }
        G[#G + 1] = {
            true,
            B,
        }
        G[#G + 1] = {
            false,
            T,
        }
        G[#G + 1] = {
            true,
            B,
        }
        G[#G + 1] = {
            false,
            T,
        }
        G[#G + 1] = {
            true,
            B,
        }
        G[#G + 1] = {
            false,
            E,
        }
        G[#G + 1] = {
            true,
            o,
        }
        G[#G + 1] = {
            false,
            T,
        }
        G[#G + 1] = {
            true,
            o,
        }
        G[#G + 1] = {
            false,
            T,
        }
        G[#G + 1] = {
            true,
            o,
        }
        G[#G + 1] = {
            false,
            b,
        }
        return G
    end
    local N = 10
    local function Z(X)
        if not w.phoneFlashActive then
            return nil
        end
        w.phoneFlashTimer = w.phoneFlashTimer + X
        local o = w.phoneFlashPhase
        if o == 1 then
            if w.phoneFlashTimer >= I.phoneFlashSteadyTime then
                w.phoneFlashPhase = 2
                w.phoneFlashTimer = 0
            end
            return I.flashIntensity
        elseif o == 2 then
            if w.phoneFlashTimer >= I.phoneFlashGapAfterSteady then
                w.phoneFlashPhase = 3
                w.phoneFlashTimer = 0
            end
            return 0
        elseif o == 3 then
            if I.phoneFlashTakePhoto and not w.phoneFlashPhotoTaken then
                w.phoneFlashPhotoTaken = true
                pcall(ac.makeScreenshot)
            end
            if w.phoneFlashTimer >= I.phoneFlashBlinkTime then
                w.phoneFlashPhase = 4
                w.phoneFlashTimer = 0
            end
            return I.flashIntensity * N
        elseif o == 4 then
            if w.phoneFlashTimer >= I.phoneFlashGapBetweenBlinks then
                w.phoneFlashPhase = 5
                w.phoneFlashTimer = 0
            end
            return 0
        elseif o == 5 then
            if w.phoneFlashTimer >= I.phoneFlashBlinkTime then
                w.phoneFlashActive = false
                w.phoneFlashPhase = 0
                I.enabled = false
                w.enabled = false
            end
            return I.flashIntensity * N
        else
            w.phoneFlashActive = false
            return nil
        end
    end
    local function i(X)
        local o = 1 / E(0.1, I.strobeFrequency)
        local B = 0
        if I.strobeRandomness > 0 then
            w.strobePhase = w.strobePhase + X
            if w.strobePhase >= o then
                w.nextRandomOffset = ((math.random() - 0.5) * I.strobeRandomness) * o
            end
            B = w.nextRandomOffset
        end
        w.strobePhase = w.strobePhase + X
        if w.strobePhase >= o then
            w.strobePhase = w.strobePhase - o
        end
        local T = (w.strobePhase + B) / o
        if T < 0 then
            T = T + 1
        end
        if T >= 1 then
            T = T - 1
        end
        w.strobeOn = T < I.strobeDutyCycle
        if w.strobeOn then
            return I.flashIntensity
        else
            return I.strobeMinBrightness
        end
    end
    local function r(X)
        local o = m(I)
        local B = #o
        w.sosTimer = w.sosTimer + X
        local T = w.sosPhase % B + 1
        local E = o[T]
        if w.sosTimer >= E[2] then
            w.sosTimer = w.sosTimer - E[2]
            w.sosPhase = (w.sosPhase + 1) % B
            T = w.sosPhase % B + 1
            E = o[T]
        end
        w.sosOn = E[1]
        if w.sosOn then
            return I.flashIntensity
        else
            return 0
        end
    end
    local function u(X)
        local o = Z(X)
        if o ~= nil then
            return o
        end
        local B = I.flashStyle
        local T = 0
        if I.enabled then
            if B == Y then
                T = I.flashIntensity
            elseif B == R then
                T = i(X)
            elseif B == g then
                T = r(X)
            else
                T = I.flashIntensity
            end
        end
        return T
    end
    local function j(X, o)
        if not I.runningTiltEnabled then
            w.runningTiltCurrent = 0
            return 0
        end
        local B = o * I.runningTiltAmount
        local E = I.runningTiltSpeed * X
        w.runningTiltCurrent = w.runningTiltCurrent + (B - w.runningTiltCurrent) * T(1, E)
        return w.runningTiltCurrent
    end
    local function P(X, o)
        local B = ac.isKeyDown(X)
        local T = B and not w[o]
        w[o] = B
        return T
    end
    function X.checkInput()
        local o = false
        if P(I.toggleKey, "prevToggleKeyState") then
            X.toggle()
            o = true
        end
        if P(I.phoneFlashKey, "prevPhoneFlashKeyState") then
            X.triggerPhoneFlash()
            o = true
        end
        return o
    end
    function X.update(X, E, G, x, n, W)
        if not I.enabled then
            if f then
                f:dispose()
                f = nil
            end
            w.lastCameraLook = nil
            return
        end
        if not f then
            f = ac.LightSource(ac.LightType.Regular)
        end
        w.time = w.time + X
        W = b(W or 0, 0, 1)
        local F = W
        local J = I.transitionSpeed * X
        w.intensitySmooth = w.intensitySmooth + (F - w.intensitySmooth) * T(1, J)
        if not x then
            x = vec3(0, 1, 0)
        end
        if not n then
            n = ((G:clone()):cross(x)):normalize()
        end
        y(X, G)
        local e = u(X)
        if not I.enabled then
            if f then
                f:dispose()
                f = nil
            end
            return
        end
        local Y, R, g, m = k(X, w.intensitySmooth)
        local N, Z, i, r, P = 0, 0, 0, 0, 0
        if I.walkSwayEnabled and w.intensitySmooth > 0.01 then
            local o, B, T, E, b = L(X, w.intensitySmooth)
            N = N + o
            Z = Z + B
            i = i + T
            r = r + E
            P = P + b
        end
        if I.idleSwayEnabled and w.intensitySmooth < 0.99 then
            local o = 1 - w.intensitySmooth
            local B, T, E, b, G = v(X)
            N = N + B * o
            Z = Z + T * o
            i = i + E * o
            r = r + b * o
            P = P + G * o
        end
        N = N + Y
        Z = Z + R
        r = r + g
        P = P + m
        r = r + w.cameraLagPitch
        P = P + w.cameraLagYaw
        local M = j(X, w.intensitySmooth)
        r = r + M
        local a = 5 * X
        w.swayX = w.swayX + (N - w.swayX) * a
        w.swayY = w.swayY + (Z - w.swayY) * a
        w.swayZ = w.swayZ + (i - w.swayZ) * a
        w.swayPitch = w.swayPitch + (r - w.swayPitch) * a
        w.swayYaw = w.swayYaw + (P - w.swayYaw) * a
        local s = (G:clone()):scale(I.depthOffset)
        s:addScaled(x, I.heightOffset)
        s:addScaled(n, I.lateralOffset)
        local c = (n:clone()):scale(w.swayX)
        c:addScaled(x, w.swayY)
        c:addScaled(G, w.swayZ)
        ;
        ((f.position:set(E)):add(s)):add(c)
        local S = math.rad(w.swayPitch)
        local z = math.rad(w.swayYaw)
        local U = G:clone()
        local t = B(S)
        local O = o(S)
        local D = U.y * t - U.z * O
        local Q = U.y * O + U.z * t
        U.y = D
        U.z = Q
        local l = B(z)
        local h = o(z)
        local d = U.x * l + U.z * h
        local A = -U.x * h + U.z * l
        U.x = d
        U.z = A
        f.direction:set(U)
        local V = I.brightness * e
        ;
        (f.color:set(I.color)):scale(V)
        f.specularMultiplier = 1
        f.spot = I.spot
        f.spotSharpness = I.sharpness
        f.range = I.range
        f.rangeGradientOffset = 0
        f.shadows = I.enableShadows
        if I.enableShadows then
            f.shadowsRange = f.range
        end
        f.showInReflections = I.showInReflections
    end
    function X.dispose()
        if f then
            f:dispose()
            f = nil
        end
        w.enabled = false
    end
    function X.getState()
        return w
    end
    function X.getCameraSwayEnabled()
        return I.cameraSwayEnabled
    end
    function X.setCameraSwayEnabled(X)
        I.cameraSwayEnabled = X
    end
    function X.getCameraSwayAmount()
        return I.cameraSwayAmount
    end
    function X.setCameraSwayAmount(X)
        I.cameraSwayAmount = b(X, 0, 1)
    end
    function X.getCameraSwayRecovery()
        return I.cameraSwayRecovery
    end
    function X.setCameraSwayRecovery(X)
        I.cameraSwayRecovery = b(X, 0.5, 10)
    end
    function X.getTremorEnabled()
        return I.tremorEnabled
    end
    function X.setTremorEnabled(X)
        I.tremorEnabled = X
    end
    function X.getTremorAmount()
        return I.tremorAmount
    end
    function X.setTremorAmount(X)
        I.tremorAmount = b(X, 0, 0.2)
    end
    function X.getTremorSpeed()
        return I.tremorSpeed
    end
    function X.setTremorSpeed(X)
        I.tremorSpeed = b(X, 1, 20)
    end
    function X.getTremorRunMultiplier()
        return I.tremorRunMultiplier
    end
    function X.setTremorRunMultiplier(X)
        I.tremorRunMultiplier = b(X, 0, 5)
    end
    function X.getTremorDirectionAmount()
        return I.tremorDirectionAmount
    end
    function X.setTremorDirectionAmount(X)
        I.tremorDirectionAmount = b(X, 0, 5)
    end
    function X.getToggleKey()
        return I.toggleKey
    end
    function X.setToggleKey(X)
        I.toggleKey = X
    end
    function X.getPhoneFlashKey()
        return I.phoneFlashKey
    end
    function X.setPhoneFlashKey(X)
        I.phoneFlashKey = X
    end
    function X.getStrobeEnabled()
        return I.strobeEnabled
    end
    function X.setStrobeEnabled(X)
        I.strobeEnabled = X
    end
    function X.getStrobeFrequency()
        return I.strobeFrequency
    end
    function X.setStrobeFrequency(X)
        I.strobeFrequency = b(X, 0.5, 30)
    end
    function X.getStrobeDutyCycle()
        return I.strobeDutyCycle
    end
    function X.setStrobeDutyCycle(X)
        I.strobeDutyCycle = b(X, 0.1, 0.9)
    end
    function X.getStrobeRandomness()
        return I.strobeRandomness
    end
    function X.setStrobeRandomness(X)
        I.strobeRandomness = b(X, 0, 1)
    end
    function X.getStrobeMinBrightness()
        return I.strobeMinBrightness
    end
    function X.setStrobeMinBrightness(X)
        I.strobeMinBrightness = b(X, 0, 0.5)
    end
    function X.getRunningTiltEnabled()
        return I.runningTiltEnabled
    end
    function X.setRunningTiltEnabled(X)
        I.runningTiltEnabled = X
    end
    function X.getRunningTiltAmount()
        return I.runningTiltAmount
    end
    function X.setRunningTiltAmount(X)
        I.runningTiltAmount = b(X, 0, 45)
    end
    function X.getRunningTiltSpeed()
        return I.runningTiltSpeed
    end
    function X.setRunningTiltSpeed(X)
        I.runningTiltSpeed = b(X, 1, 20)
    end
    function X.isStrobeOn()
        return w.strobeOn
    end
    X.FLASH_LANTERN = Y
    X.FLASH_STROBE = R
    X.FLASH_SOS = g
    X.FLASH_STYLE_NAMES = {
        "Lantern",
        "Strobe",
        "SOS",
    }
    function X.getFlashStyle()
        return I.flashStyle
    end
    function X.setFlashStyle(X)
        I.flashStyle = b(math.floor(X), 1, 3)
        w.phoneFlashActive = false
        w.phoneFlashPhase = 0
        w.phoneFlashTimer = 0
        w.strobePhase = 0
        w.sosPhase = 0
        w.sosTimer = 0
    end
    function X.getFlashIntensity()
        return I.flashIntensity
    end
    function X.setFlashIntensity(X)
        I.flashIntensity = b(X, 0.5, 5)
    end
    function X.isPhoneFlashActive()
        return w.phoneFlashActive
    end
    function X.isSOSOn()
        return w.sosOn
    end
    return X
end)(...)