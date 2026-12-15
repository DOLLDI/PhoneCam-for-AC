return (function(...)
    local g = {
    }
    local z = false
    local c = math.floor
    local I = math.min
    local W = math.max
    local A = math.clamp
    local t = math.abs
    local function Q(g, z)
        while z <= #g do
            local c = g:byte(z)
            if c == 32 or c == 9 or c == 10 or c == 13 then
                z = z + 1
            else
                break
            end
        end
        return z
    end
    local s
    local function n(g, z)
        z = z + 1
        local c = z
        local I = {
        }
        while z <= #g do
            local c = g:byte(z)
            if c == 34 then
                return table.concat(I), z + 1
            elseif c == 92 then
                z = z + 1
                local c = g:byte(z)
                if c == 110 then
                    I[#I + 1] = "\
                    "
                elseif c == 116 then
                    I[#I + 1] = "\9"
                elseif c == 114 then
                    I[#I + 1] = "\13"
                elseif c == 34 then
                    I[#I + 1] = "\""
                elseif c == 92 then
                    I[#I + 1] = "\\"
                elseif c == 47 then
                    I[#I + 1] = "/"
                else
                    I[#I + 1] = g:sub(z, z)
                end
                z = z + 1
            else
                I[#I + 1] = g:sub(z, z)
                z = z + 1
            end
        end
        return table.concat(I), z
    end
    local function q(g, z)
        local c = z
        if g:byte(z) == 45 then
            z = z + 1
        end
        while z <= #g and (g:byte(z) >= 48 and g:byte(z) <= 57) do
            z = z + 1
        end
        if z <= #g and g:byte(z) == 46 then
            z = z + 1
            while z <= #g and (g:byte(z) >= 48 and g:byte(z) <= 57) do
                z = z + 1
            end
        end
        if z <= #g and (g:byte(z) == 101 or g:byte(z) == 69) then
            z = z + 1
            if z <= #g and (g:byte(z) == 43 or g:byte(z) == 45) then
                z = z + 1
            end
            while z <= #g and (g:byte(z) >= 48 and g:byte(z) <= 57) do
                z = z + 1
            end
        end
        return tonumber(g:sub(c, z - 1)), z
    end
    local function O(g, z)
        z = z + 1
        local c = {
        }
        z = Q(g, z)
        if g:byte(z) == 93 then
            return c, z + 1
        end
        while true do
            z = Q(g, z)
            local I
            I, z = s(g, z)
            c[#c + 1] = I
            z = Q(g, z)
            local W = g:byte(z)
            if W == 44 then
                z = z + 1
            elseif W == 93 then
                return c, z + 1
            else
                break
            end
        end
        return c, z
    end
    local function a(g, z)
        z = z + 1
        local c = {
        }
        z = Q(g, z)
        if g:byte(z) == 125 then
            return c, z + 1
        end
        while true do
            z = Q(g, z)
            local I
            I, z = n(g, z)
            z = Q(g, z)
            z = z + 1
            z = Q(g, z)
            local W
            W, z = s(g, z)
            c[I] = W
            z = Q(g, z)
            local A = g:byte(z)
            if A == 44 then
                z = z + 1
            elseif A == 125 then
                return c, z + 1
            else
                break
            end
        end
        return c, z
    end
    s = function(g, z)
        z = Q(g, z)
        local c = g:byte(z)
        if c == 34 then
            return n(g, z)
        elseif c == 123 then
            return a(g, z)
        elseif c == 91 then
            return O(g, z)
        elseif c == 116 then
            return true, z + 4
        elseif c == 102 then
            return false, z + 5
        elseif c == 110 then
            return nil, z + 4
        else
            return q(g, z)
        end
    end
    local function J(g)
        if not g or #g == 0 then
            return nil
        end
        local z, c = pcall(s, g, 1)
        if z then
            return c
        end
        return nil
    end
    local v = {
    }
    local j = {
    }
    local E = nil
    local f = nil
    local H = 0
    local d = false
    local x = nil
    local b = {
        ox = 0,
        oy = 0,
        oz = 0,
        pitch = 0,
        yaw = 0,
        roll = 0,
    }
    local o = {
        ox = 0,
        oy = 0,
        oz = 0,
        pitch = 0,
        yaw = 0,
        roll = 0,
    }
    local P
    function g.loadMotion(g)
        local c = io.open(g, "r")
        if not c then
            ac.log("[CameraMotion] Could not open: " .. g)
            return false
        end
        local I = c:read("*all")
        c:close()
        if not I or #I == 0 then
            ac.log("[CameraMotion] Empty file: " .. g)
            return false
        end
        local W = J(I)
        if not W then
            ac.log("[CameraMotion] JSON parse failed: " .. g)
            return false
        end
        if not W.frames or #W.frames < 2 then
            ac.log("[CameraMotion] No frames in: " .. g)
            return false
        end
        local A = g:match("([^/\\]+)%.json$") or g:match("([^/\\]+)$") or "unknown"
        local t = W.loop
        if t == nil then
            t = W.looping
        end
        if t == nil then
            t = true
        end
        local Q = {
            name = W.name or A,
            fps = W.fps or 30,
            loop = t,
            type = W.type or "walk",
            frameCount = #W.frames,
            duration = #W.frames / (W.fps or 30),
            frames = W.frames,
        }
        v[A] = Q
        j = {
        }
        for g, z in pairs(v) do
            j[#j + 1] = g
        end
        table.sort(j)
        if z then
            ac.log("[CameraMotion] Loaded: " .. (A .. (" (" .. (Q.frameCount .. (" frames @ " .. (Q.fps .. "fps)"))))))
        end
        return true
    end
    function g.loadMotionsFromDir(c)
        x = c
        local I = 0
        local W = "dir \"" .. (c:gsub("/", "\\") .. "\\*.json\" /b 2>nul")
        local A = io.popen(W)
        if not A then
            ac.log("[CameraMotion] Could not scan directory: " .. c)
            return 0
        end
        for z in A:lines() do
            if z:match("%.json$") then
                local W = c .. ("\\" .. z)
                if g.loadMotion(W) then
                    I = I + 1
                end
            end
        end
        A:close()
        if z then
            ac.log("[CameraMotion] Loaded " .. (I .. (" motion(s) from " .. c)))
        end
        P()
        return I
    end
    function g.setActive(g)
        if not g then
            E = nil
            f = nil
            d = false
            return true
        end
        local c = v[g]
        if not c then
            ac.log("[CameraMotion] Motion not found: " .. g)
            return false
        end
        E = c
        f = g
        H = 0
        d = true
        if z then
            ac.log("[CameraMotion] Active: " .. c.name)
        end
        return true
    end
    function g.cycleNext()
        if #j == 0 then
            return nil
        end
        if not f then
            g.setActive(j[1])
            return f
        end
        local z = 0
        for g, c in ipairs(j) do
            if c == f then
                z = g
                break
            end
        end
        local c = z % #j + 1
        g.setActive(j[c])
        return f
    end
    function g.disable()
        d = false
        E = nil
        f = nil
    end
    local M = true
    local K = nil
    local L = {
        idle = {
        },
        walk = {
        },
        run = {
        },
    }
    P = function()
        L.idle = {
        }
        L.walk = {
        }
        L.run = {
        }
        for g, z in pairs(v) do
            local c = z.type or "walk"
            if L[c] then
                L[c][#L[c] + 1] = g
            end
        end
    end
    function g.autoSelect(z, c)
        if not M then
            return
        end
        if K then
            return
        end
        if not d then
            return
        end
        local I
        if z < 0.05 then
            I = "idle"
        elseif c then
            I = "run"
        else
            I = "walk"
        end
        if E and E.type == I then
            return
        end
        local W = L[I]
        if W and #W > 0 then
            g.setActive(W[1])
        end
    end
    function g.setUserOverride(g)
        K = g
    end
    function g.clearUserOverride()
        K = nil
    end
    function g.isAutoSelect()
        return M and K == nil
    end
    function g.isEnabled()
        return d and E ~= nil
    end
    function g.getActiveName()
        return f
    end
    function g.getActiveDisplayName()
        if E then
            return E.name
        end
        return "Procedural"
    end
    function g.getMotionList()
        return j
    end
    function g.getMotionCount()
        return #j
    end
    function g.sample(g, z, t, Q)
        if not d or not E then
            return o
        end
        local s = E
        local n = s.frames
        local q = s.frameCount
        local O = s.fps
        local a = 0
        if s.type == "walk" or s.type == "run" then
            local g = z
            if t then
                g = g * 1.3
            end
            a = ((g * O) * Q) / q
        elseif s.type == "idle" then
            a = (O * Q) / q
        elseif s.type == "cinematic" then
            a = (O * Q) / q
        end
        H = H + a
        if s.loop then
            H = H % 1
        else
            if H >= 1 then
                H = 1
            end
        end
        local J = H * (q - 1)
        local v = c(J)
        local j = J - v
        local f = W(0, I(q - 1, v))
        local x = W(0, I(q - 1, v + 1))
        local P = n[f + 1]
        local M = n[x + 1]
        if not P or not M then
            return o
        end
        local K = (P.ox or 0) + ((M.ox or 0) - (P.ox or 0)) * j
        local L = (P.oy or 0) + ((M.oy or 0) - (P.oy or 0)) * j
        local C = (P.oz or 0) + ((M.oz or 0) - (P.oz or 0)) * j
        local X = (P.pitch or 0) + ((M.pitch or 0) - (P.pitch or 0)) * j
        local D = (P.yaw or 0) + ((M.yaw or 0) - (P.yaw or 0)) * j
        local F = (P.roll or 0) + ((M.roll or 0) - (P.roll or 0)) * j
        if s.type == "walk" or s.type == "run" then
            local g = A(z, 0, 1)
            K = K * g
            L = L * g
            C = C * g
            X = X * g
            D = D * g
            F = F * g
        end
        b.ox = K
        b.oy = L
        b.oz = C
        b.pitch = X
        b.yaw = D
        b.roll = F
        return b
    end
    function g.getDebugInfo()
        return {
            enabled = d,
            activeName = f,
            activeDisplayName = E and E.name or "none",
            phase = H,
            frameCount = E and E.frameCount or 0,
            fps = E and E.fps or 0,
            motionCount = #j,
            motionType = E and E.type or "none",
        }
    end
    function g.reset()
        H = 0
    end
    return g
end)(...)