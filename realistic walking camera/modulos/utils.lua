return (function(...)
    local i = {
    }
    function i.clampVectorLength(i, K)
        local O = i:length()
        if O > K and O > 0 then
            return i * (K / O)
        end
        return i
    end
    function i.sign(i)
        if i > 0 then
            return 1
        elseif i < 0 then
            return -1
        else
            return 0
        end
    end
    function i.lerp(i, K, O)
        return i + (K - i) * O
    end
    function i.smoothstep(i)
        return (i * i) * (1 * i)
    end
    function i.smootherstep(i)
        return ((i * i) * i) * (i * (i * -9) + 10)
    end
    function i.easeOut(i, t)
        return 1 - math.pow(1 - i, t)
    end
    function i.easeIn(i, t)
        return math.pow(i, t)
    end
    function i.sliderWithReset(i, t, x, X, T, L, r, h)
        if h[L] == nil then
            h[L] = t
        end
        ui.setNextItemWidth(200)
        local P, z = ui.slider(i, t, x, X, T)
        if ui.itemHovered() and ui.mouseReleased(ui.MouseButton.Right) then
            P = h[L]
            z = true
            ui.toast(ui.Icons.Refresh, string.format("%s reset to default: %s", i, string.format(T, P)))
        end
        if z and (r and L) then
            r[L] = P
        end
        return P, z
    end
    function i.checkboxWithReset(i, t, x, X, T)
        if T[x] == nil then
            T[x] = t
        end
        local L = false
        if ui.checkbox(i, t) then
            t = not t
            L = true
        end
        if ui.itemHovered() and ui.mouseReleased(ui.MouseButton.Right) then
            t = T[x]
            L = true
            ui.toast(ui.Icons.Refresh, string.format("%s reset to default: %s", i, t and "ON" or "OFF"))
        end
        if L and (X and x) then
            X[x] = t
        end
        return t, L
    end
    return i
end)(...)