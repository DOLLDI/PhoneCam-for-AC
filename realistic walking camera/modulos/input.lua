return (function(...)
    local J = {
    }
    local G = vec3(0, 0, 0)
    local p = vec2(0, 0)
    local E = vec3(0, 0, 0)
    function J.updateGamepad(J, p, E, h, O)
        if not p.useGamepad then
            return h, O
        end
        local D = p.gamepadIndex or 0
        local u = p.gamepadDeadzone or 0.15
        local V = ac.getGamepadAxisValue(D, ac.GamepadAxis.LeftThumbX) or 0
        local F = ac.getGamepadAxisValue(D, ac.GamepadAxis.LeftThumbY) or 0
        if math.abs(V) < u then
            V = 0
        end
        if math.abs(F) < u then
            F = 0
        end
        local a = ac.getGamepadAxisValue(D, ac.GamepadAxis.RightThumbX) or 0
        local Y = ac.getGamepadAxisValue(D, ac.GamepadAxis.RightThumbY) or 0
        if math.abs(a) < u then
            a = 0
        end
        if math.abs(Y) < u then
            Y = 0
        end
        if math.abs(V) > 0.01 or math.abs(F) > 0.01 then
            G.x = V * (p.gamepadMoveSensitivity or 1)
            G.y = 0
            G.z = F * (p.gamepadMoveSensitivity or 1)
            local J = G:length()
            if J > 1 then
                G.x = G.x / J
                G.z = G.z / J
            end
            h = G
        end
        if math.abs(a) > 0.01 or math.abs(Y) > 0.01 then
            E.gamepadLookSmoothed = E.gamepadLookSmoothed or {
                x = 0,
                y = 0,
            }
            local G = math.sqrt(a * a + Y * Y)
            local h = G * G
            local D = 5 + h * 15
            local u = a * h
            local V = Y * h
            E.gamepadLookSmoothed.x = E.gamepadLookSmoothed.x + (u - E.gamepadLookSmoothed.x) * math.min(1, D * J)
            E.gamepadLookSmoothed.y = E.gamepadLookSmoothed.y + (V - E.gamepadLookSmoothed.y) * math.min(1, D * J)
            local F = ((p.gamepadLookSensitivity or 2) * 100) * J
            O.x = O.x + E.gamepadLookSmoothed.x * F
            O.y = O.y - E.gamepadLookSmoothed.y * F
        else
            if E.gamepadLookSmoothed then
                E.gamepadLookSmoothed.x = E.gamepadLookSmoothed.x * (1 - math.min(1, 15 * J))
                E.gamepadLookSmoothed.y = E.gamepadLookSmoothed.y * (1 - math.min(1, 15 * J))
            end
        end
        return h, O
    end
    function J.updateMouse(J, G)
        p.x = 0
        p.y = 0
        local E = ui.mouseDown(1)
        if E then
            if not J.isLooking then
                J.isLooking = true
                J.lastMousePos = ui.mousePos()
                ui.setMouseCursor(ui.MouseCursor.None)
            else
                local G = ui.mousePos()
                local E = G - J.lastMousePos
                p.x = p.x + E.x
                p.y = p.y + E.y
                J.lastMousePos = G
            end
        else
            if J.isLooking then
                J.isLooking = false
                ui.setMouseCursor(ui.MouseCursor.Arrow)
            end
        end
        return p
    end
    function J.getMovementInput(J)
        E.x = 0
        E.y = 0
        E.z = 0
        if ac.isKeyDown(J.W) then
            E.z = E.z + 1
        end
        if ac.isKeyDown(J.S) then
            E.z = E.z - 1
        end
        if ac.isKeyDown(J.A) then
            E.x = E.x - 1
        end
        if ac.isKeyDown(J.D) then
            E.x = E.x + 1
        end
        local G = E:length()
        if G > 1 then
            E.x = E.x / G
            E.z = E.z / G
        end
        return E
    end
    function J.getRunCrouchInput(J, G, p, E)
        local h = 0
        local O = 0
        if ac.isKeyDown(J.SHIFT) then
            h = 1
        end
        if ac.isKeyDown(J.CTRL) then
            O = 1
        end
        if G.useGamepad then
            local J = G.gamepadIndex or 0
            local p = ac.getGamepadAxisValue(J, ac.GamepadAxis.RightTrigger) or 0
            local E = ac.getGamepadAxisValue(J, ac.GamepadAxis.LeftTrigger) or 0
            h = math.max(h, p)
            O = math.max(O, E)
        end
        p.runTrigger = p.runTrigger or 0
        p.crouchTrigger = p.crouchTrigger or 0
        local D = G.triggerSmoothness or 0.85
        p.runTrigger = p.runTrigger + ((h - p.runTrigger) * (1 - D)) * math.min(1, E * 10)
        p.crouchTrigger = p.crouchTrigger + ((O - p.crouchTrigger) * (1 - D)) * math.min(1, E * 10)
        return p.runTrigger > 0.3, p.crouchTrigger > 0.05
    end
    function J.updateRollControl(J, G, p, E)
        p.xButtonRoll = p.xButtonRoll or 0
        p.xButtonRollTarget = p.xButtonRollTarget or 0
        if not G.xButtonRollEnabled then
            p.xButtonRoll = 0
            p.xButtonRollTarget = 0
            return
        end
        local h = ac.isKeyDown(E.X)
        if h then
            local h = ac.isKeyDown(E.Q)
            local O = ac.isKeyDown(E.E)
            local D = 0
            if h and not O then
                D = -1
            elseif O and not h then
                D = 1
            end
            if D ~= 0 then
                local E = G.xButtonRollSpeed or 90
                local h = (D * E) * J
                if G.xButtonRollInvert then
                    h = -h
                end
                p.xButtonRollTarget = p.xButtonRollTarget + h
            end
        end
        if G.useGamepad then
            local E = G.gamepadIndex or 0
            local h = ac.isGamepadButtonPressed(E, ac.GamepadButton.X)
            local O = ac.isGamepadButtonPressed(E, ac.GamepadButton.RightShoulder)
            local D = ac.isGamepadButtonPressed(E, ac.GamepadButton.LeftShoulder)
            if h then
                local E = 0
                if O and not D then
                    E = 1
                elseif D and not O then
                    E = -1
                end
                if E ~= 0 then
                    local h = G.xButtonRollSpeed or 90
                    local O = (E * h) * J
                    if G.xButtonRollInvert then
                        O = -O
                    end
                    p.xButtonRollTarget = p.xButtonRollTarget + O
                end
            end
        end
        local O = G.xButtonRollSmooth or 5
        p.xButtonRoll = p.xButtonRoll + (p.xButtonRollTarget - p.xButtonRoll) * math.min(1, O * J)
    end
    function J.updateZoom(J, G, p)
        local E = 0
        p.targetFov = p.targetFov or p.currentFov or G.fov or 70
        p.zoomVelocity = p.zoomVelocity or 0
        local h = {
            G.discreteZoom_0_5x_FOV or 70,
            G.discreteZoom_1_0x_FOV or 45,
            G.discreteZoom_1_5x_FOV or 30,
            G.discreteZoom_2_0x_FOV or 20,
        }
        p.discreteZoomIndex = p.discreteZoomIndex or 2
        p.discreteZoomMode = p.discreteZoomMode or false
        local O = false
        local D = false
        if G.useGamepad then
            local J = G.gamepadIndex or 0
            O = ac.isGamepadButtonPressed(J, ac.GamepadButton.X)
            D = ac.isGamepadButtonPressed(J, ac.GamepadButton.B)
        end
        local u = ui.mouseWheel()
        if math.abs(u) > 0.01 then
            if D then
                local J = G.discreteZoomSteps or 1
                if u > 0 then
                    p.discreteZoomIndex = math.max(1, p.discreteZoomIndex - J)
                else
                    p.discreteZoomIndex = math.min(#h, p.discreteZoomIndex + J)
                end
                p.discreteZoomTarget = h[p.discreteZoomIndex]
                p.discreteZoomMode = true
                p.manualZoomOverride = true
                p.manualZoomTime = 0
            else
                E = u * (G.zoomSpeed or 5)
                p.discreteZoomMode = false
            end
        end
        if G.useGamepad then
            local h = G.gamepadIndex or 0
            local u = ac.isGamepadButtonPressed(h, ac.GamepadButton.RightShoulder)
            local V = ac.isGamepadButtonPressed(h, ac.GamepadButton.LeftShoulder)
            local F = not O or G.allowZoomWithRoll
            if V and F then
                if not D then
                    E = E + (G.gamepadZoomSpeed or 15) * J
                    p.discreteZoomMode = false
                end
            end
            if u and F then
                if not D then
                    E = E - (G.gamepadZoomSpeed or 15) * J
                    p.discreteZoomMode = false
                end
            end
        end
        p.discreteZoomTarget = p.discreteZoomTarget or p.targetFov
        if p.discreteZoomMode and p.discreteZoomTarget then
            local E = G.discreteZoomSpeed or 0.15
            p.targetFov = p.targetFov + (p.discreteZoomTarget - p.targetFov) * math.min(1, E / J)
        end
        if math.abs(E) > 0.01 then
            p.zoomVelocity = p.zoomVelocity + (E * 15) * J
            p.manualZoomOverride = true
            p.manualZoomTime = 0
        else
            p.zoomVelocity = p.zoomVelocity * (-7 * J)
        end
        p.zoomVelocity = math.clamp(p.zoomVelocity, -100, 100)
        if not p.discreteZoomMode then
            p.targetFov = p.targetFov + p.zoomVelocity * J
        end
        p.targetFov = math.clamp(p.targetFov, G.fovMin or 30, G.fovMax or 110)
        if p.manualZoomOverride then
            p.manualZoomTime = (p.manualZoomTime or 0) + J
            if p.manualZoomTime > 3 then
                p.manualZoomOverride = false
            end
        end
        p.currentFov = p.currentFov or p.targetFov
        local V = 8
        local F = p.targetFov - p.currentFov
        p.currentFov = p.currentFov + F * math.min(1, V * J)
    end
    return J
end)(...)