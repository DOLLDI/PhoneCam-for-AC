return (function(...)
    local C = {
    }
    local P = math.abs
    local D = math.sqrt
    local m = math.max
    local s = math.min
    local g = os.clock
    local i = math.floor
    local T = vec3(0, 0, 0)
    local H = vec3(0, 0, 0)
    local k = vec3(0, 0, 0)
    local G = vec3(0, 0, 0)
    local z = vec3(0, 0, 0)
    local I = vec3(0, 0, 0)
    local A = vec3(0, 0, 0)
    local L = vec3(0, -1, 0)
    local Y = vec3(0, 1, 0)
    local function N(C, P)
        C.x = P.x
        C.y = P.y
        C.z = P.z
    end
    local function j(C, P, D, m)
        C.x = P
        C.y = D
        C.z = m
    end
    local U = vec3(0, 0, 0)
    local K = vec3(0, 0, -1)
    local b = false
    local q = {
        lastPos = vec3(0, 0, 0),
        lastY = nil,
        lastTime = 0,
    }
    function C.getGroundHeight(C)
        local D = C.x - q.lastPos.x
        local m = C.y - q.lastPos.y
        local s = C.z - q.lastPos.z
        local i = (D * D + m * m) + s * s
        local k = g() - q.lastTime
        if i < 0.09 and (k < 0.1 and q.lastY) then
            return q.lastY
        end
        local G = nil
        if physics and physics.raycastTrack then
            j(L, 0, -1, 0)
            j(I, C.x, C.y + 2, C.z)
            local D = 12
            local m = physics.raycastTrack(I, L, D, T, H)
            if m >= 0 then
                local D = I.y - m
                local s = P(D - C.y)
                if s < 10 then
                    G = D
                end
            end
        end
        if not G then
            if ac.getGroundYApproximation then
                G = ac.getGroundYApproximation()
            end
            if not G then
                local C = ac.getCar(0)
                if C and C.position then
                    G = C.position.y
                end
            end
        end
        if G and q.lastY then
            local C = P(G - q.lastY)
            if C > 5 then
                G = q.lastY * 0.85 + G * 0.15
            elseif C > 2 then
                G = q.lastY * 0.65 + G * 0.35
            elseif C > 0.5 then
                G = q.lastY * 0.5 + G * 0.5
            elseif C > 0.1 then
                G = q.lastY * 0.3 + G * 0.7
            else
                G = q.lastY * 0.2 + G * 0.8
            end
        end
        if G then
            N(q.lastPos, C)
            q.lastY = G
            q.lastTime = g()
        end
        return G
    end
    function C.clearCache()
        j(q.lastPos, 0, 0, 0)
        q.lastY = nil
        q.lastTime = 0
    end
    local p = {
        hit = false,
        distance = 100,
        point = vec3(0, 0, 0),
        normal = vec3(0, 1, 0),
    }
    function C.castRay(C, P, m)
        m = m or 100
        p.hit = false
        p.distance = m
        p.point.x = C.x + P.x * m
        p.point.y = C.y + P.y * m
        p.point.z = C.z + P.z * m
        j(p.normal, 0, 1, 0)
        local s = D((P.x * P.x + P.y * P.y) + P.z * P.z)
        if s > 0.001 then
            j(L, P.x / s, P.y / s, P.z / s)
        else
            j(L, 0, 0, -1)
        end
        if physics and physics.raycastTrack then
            local P = physics.raycastTrack(C, L, m, T, H)
            if P >= 0 then
                p.hit = true
                p.distance = P
                N(p.point, T)
                N(p.normal, H)
            end
        end
        return p
    end
    local f = {
        carsRoot = nil,
        trackRoot = nil,
        sceneRef = nil,
        initialized = false,
    }
    local function M()
        if f.initialized then
            return true
        end
        if ac.findNodes then
            f.carsRoot = ac.findNodes("carsRoot:yes")
            f.trackRoot = ac.findNodes("trackRoot:yes")
        end
        if ac.emptySceneReference then
            f.sceneRef = ac.emptySceneReference()
        end
        f.initialized = true
        if b then
            if f.carsRoot then
                ac.log("Raycast: carsRoot initialized successfully")
            else
                ac.log("Raycast: WARNING - carsRoot is nil! Ray-sphere fallback will be used for ALL car detection")
            end
            if f.trackRoot then
                ac.log("Raycast: trackRoot initialized successfully")
            else
                ac.log("Raycast: WARNING - trackRoot is nil")
            end
        end
        return f.carsRoot ~= nil
    end
    local function h(C, P, s, g)
        local i = s.x - C.x
        local T = s.y - C.y
        local H = s.z - C.z
        local k = (i * P.x + T * P.y) + H * P.z
        if k < 0 then
            return nil
        end
        local G = ((i * i + T * T) + H * H) - k * k
        local z = g * g
        if G > z then
            return nil
        end
        local I = D(m(0, z - G))
        return k - I
    end
    local E = {
        lastSceneRaycastTime = 0,
        sceneRaycastInterval = 0.05,
        lastResult = {
            hit = false,
            distance = 100,
            point = vec3(0, 0, 0),
            normal = vec3(0, 1, 0),
            hitCar = false,
            carIndex = nil,
            carPart = nil,
            hitType = "none",
        },
        lastOrigin = vec3(0, 0, 0),
        lastDirection = vec3(0, 0, -1),
        hasValidCache = false,
        sceneHitCar = false,
        skipTrackRaycast = false,
        largeTrackInterval = 0.1,
    }
    local O = {
        hit = false,
        distance = 500,
        point = vec3(0, 0, 0),
        normal = vec3(0, 1, 0),
        hitCar = false,
        carIndex = nil,
        carPart = nil,
        hitType = "none",
    }
    function C.castRayImmediate(C, m, s)
        s = s or 500
        if b then
            ac.log(string.format("castRayImmediate CALLED: origin=(%.1f,%.1f,%.1f) dir=(%.3f,%.3f,%.3f) maxDist=%.0f", C.x, C.y, C.z, m.x, m.y, m.z, s))
        end
        M()
        O.hit = false
        O.distance = s
        O.point.x = C.x + m.x * s
        O.point.y = C.y + m.y * s
        O.point.z = C.z + m.z * s
        j(O.normal, 0, 1, 0)
        O.hitCar = false
        O.carIndex = nil
        O.carPart = nil
        O.hitType = "none"
        local g = D((m.x * m.x + m.y * m.y) + m.z * m.z)
        if g > 0.001 then
            j(L, m.x / g, m.y / g, m.z / g)
        else
            j(L, 0, 0, -1)
        end
        local i = false
        if render and (render.createRay and f.carsRoot) then
            local D = render.createRay(C, L)
            local m = f.carsRoot:raycast(D, f.sceneRef, T, H)
            if m and (m >= 0 and m < s) then
                i = true
                O.hit = true
                O.distance = m
                O.point.x = C.x + L.x * m
                O.point.y = C.y + L.y * m
                O.point.z = C.z + L.z * m
                N(O.normal, H)
                O.hitCar = true
                O.hitType = "car"
                if f.sceneRef and f.sceneRef.name then
                    O.carPart = f.sceneRef:name(1) or "body"
                else
                    O.carPart = "body"
                end
                local D = ac.getSim()
                local g = D and D.carsCount or 0
                local T = nil
                local k = 144
                for C = 0, g - 1, 1 do
                    local P = ac.getCar(C)
                    if P and P.position then
                        local D = P.position.x - O.point.x
                        local m = P.position.y - O.point.y
                        local s = P.position.z - O.point.z
                        local g = (D * D + m * m) + s * s
                        if g < k then
                            k = g
                            T = C
                        end
                    end
                end
                if T == nil then
                    local D = s
                    for s = 0, g - 1, 1 do
                        local g = ac.getCar(s)
                        if g and g.position then
                            local i = g.position.x - C.x
                            local H = g.position.y - C.y
                            local k = g.position.z - C.z
                            local G = (i * L.x + H * L.y) + k * L.z
                            if G > 0 and P(G - m) < 8 then
                                local C = ((i * i + H * H) + k * k) - G * G
                                if C < 25 and G < D then
                                    D = G
                                    T = s
                                end
                            end
                        end
                    end
                end
                O.carIndex = T
                if b then
                    ac.log(string.format("castRayImmediate: SCENE HIT car mesh at %.2fm, carIndex=%s, meshName=%s", m, tostring(T), tostring(O.carPart)))
                end
                if T ~= nil then
                    if b then
                        ac.log(string.format("castRayImmediate: RETURNING with hitCar=true, carIndex=%d, dist=%.2f", T, O.distance))
                    end
                    return O
                end
                if b then
                    ac.log("castRayImmediate: Scene hit car but carIndex=nil, continuing to ray-sphere fallback")
                end
            end
            if f.trackRoot and not E.skipTrackRaycast then
                local P = f.trackRoot:raycast(D, f.sceneRef, T, H)
                if P and (P >= 0 and P < O.distance) then
                    O.hit = true
                    O.distance = P
                    O.point.x = C.x + L.x * P
                    O.point.y = C.y + L.y * P
                    O.point.z = C.z + L.z * P
                    N(O.normal, H)
                    O.hitCar = false
                    O.carIndex = nil
                    O.hitType = "track"
                    if f.sceneRef and f.sceneRef.name then
                        O.carPart = f.sceneRef:name(1) or "mesh"
                    else
                        O.carPart = "mesh"
                    end
                end
            end
        end
        local z = nil
        if physics and physics.raycastTrack then
            z = physics.raycastTrack(C, L, s, k, G)
        end
        local I = nil
        local A = s
        N(K, L)
        local Y = ac.getSim()
        local q = Y and Y.carsCount or 0
        if b then
            ac.log(string.format("Raycast: ray-sphere checking %d cars, origin=(%.1f,%.1f,%.1f) dir=(%.3f,%.3f,%.3f)", q, C.x, C.y, C.z, K.x, K.y, K.z))
        end
        for P = 0, q - 1, 1 do
            local D = ac.getCar(P)
            if D and D.position then
                local m = 4.5
                local s = 1.5
                local g = D.position.x
                local i = D.position.y + 0.8
                local T = D.position.z
                if D.look then
                    g = g + D.look.x * s
                    T = T + D.look.z * s
                end
                j(U, g, i, T)
                local H = h(C, K, U, m)
                if H and (H > 0.1 and H < A) then
                    A = H
                    I = P
                    if b then
                        ac.log(string.format("Raycast: ray-sphere HIT car %d at distance %.2f", P, H))
                    end
                end
            end
        end
        if b then
            if I then
                ac.log(string.format("Raycast: ray-sphere FOUND car %d at %.2fm", I, A))
            else
                ac.log("Raycast: ray-sphere found NO cars")
            end
        end
        local p = z and z >= 0
        local o = I ~= nil
        local a = O.hit and O.hitType == "track"
        local u = i and O.hitCar
        local d = s
        local c = "none"
        if u then
            c = "scene_car"
            d = O.distance
            if o then
                O.carIndex = I
            end
        elseif o then
            c = "car_sphere"
            d = A
        else
            if a and O.distance < d then
                d = O.distance
                c = "track"
            end
            if p and z < d then
                d = z
                c = "terrain"
            end
        end
        if c == "scene_car" then
            O.hit = true
            O.hitCar = true
            O.hitType = "car"
        elseif c == "car_sphere" then
            O.hit = true
            O.distance = A
            O.point.x = C.x + K.x * A
            O.point.y = C.y + K.y * A
            O.point.z = C.z + K.z * A
            j(O.normal, 0, 1, 0)
            O.hitCar = true
            O.hitType = "car_sphere"
            O.carPart = "body"
            O.carIndex = I
        elseif c == "terrain" then
            O.hit = true
            O.distance = z
            N(O.point, k)
            N(O.normal, G)
            O.hitCar = false
            O.carIndex = nil
            O.carPart = nil
            O.hitType = "terrain"
        elseif c == "track" then
        elseif not O.hit then
            O.hitCar = false
            O.carIndex = nil
            O.carPart = nil
            O.hitType = "terrain"
        end
        if b then
            ac.log(string.format("Raycast: FINAL RESULT - type=%s, hitCar=%s, carIndex=%s, distance=%.2f", O.hitType, tostring(O.hitCar), tostring(O.carIndex), O.distance))
        end
        return O
    end
    function C.setDebugMode(C)
        b = C
    end
    function C.getDebugMode()
        return b
    end
    function C.setSkipTrackRaycast(C)
        E.skipTrackRaycast = C
    end
    function C.getSkipTrackRaycast()
        return E.skipTrackRaycast
    end
    function C.setThrottleInterval(C)
        E.sceneRaycastInterval = m(0.02, s(0.2, C))
    end
    function C.getThrottleInterval()
        return E.sceneRaycastInterval
    end
    function C.isCarsRootAvailable()
        M()
        return f.carsRoot ~= nil
    end
    function C.isTrackRootAvailable()
        M()
        return f.trackRoot ~= nil
    end
    function C.resetSceneCache()
        f.carsRoot = nil
        f.trackRoot = nil
        f.sceneRef = nil
        f.initialized = false
        E.hasValidCache = false
        E.sceneHitCar = false
    end
    function C.getDiagnostics()
        M()
        return {
            carsRootAvailable = f.carsRoot ~= nil,
            trackRootAvailable = f.trackRoot ~= nil,
            skipTrackRaycast = E.skipTrackRaycast,
            throttleInterval = E.sceneRaycastInterval,
            debugMode = b,
        }
    end
    local o = {
        hit = false,
        distance = 100,
        point = vec3(0, 0, 0),
        normal = vec3(0, 1, 0),
        hitCar = false,
        carIndex = nil,
        carPart = nil,
        hitType = "none",
    }
    function C.castRayWithCars(C, P, m)
        m = m or 100
        M()
        o.hit = false
        o.distance = m
        o.point.x = C.x + P.x * m
        o.point.y = C.y + P.y * m
        o.point.z = C.z + P.z * m
        j(o.normal, 0, 1, 0)
        o.hitCar = false
        o.carIndex = nil
        o.carPart = nil
        o.hitType = "none"
        local s = D((P.x * P.x + P.y * P.y) + P.z * P.z)
        if s > 0.001 then
            j(L, P.x / s, P.y / s, P.z / s)
        else
            j(L, 0, 0, -1)
        end
        local i = g()
        local z = i - E.lastSceneRaycastTime >= E.sceneRaycastInterval
        if z and (render and (render.createRay and f.carsRoot)) then
            E.lastSceneRaycastTime = i
            local P = render.createRay(C, L)
            local D = f.carsRoot:raycast(P, f.sceneRef, T, H)
            if D and (D >= 0 and D < o.distance) then
                o.hit = true
                o.distance = D
                o.point.x = C.x + L.x * D
                o.point.y = C.y + L.y * D
                o.point.z = C.z + L.z * D
                N(o.normal, H)
                o.hitCar = true
                o.hitType = "car"
                if f.sceneRef and f.sceneRef.name then
                    o.carPart = f.sceneRef:name(1) or "body"
                else
                    o.carPart = "body"
                end
                local P = ac.getSim()
                local m = P and P.carsCount or 0
                local s = nil
                local g = 144
                local i = D
                for C = 0, m - 1, 1 do
                    local P = ac.getCar(C)
                    if P and P.position then
                        local D = P.distanceToCamera or 9999
                        if D < i + 10 then
                            local D = P.position.x - o.point.x
                            local m = P.position.y - o.point.y
                            local i = P.position.z - o.point.z
                            local T = (D * D + m * m) + i * i
                            if T < g then
                                g = T
                                s = C
                            end
                        end
                    end
                end
                o.carIndex = s
            end
            if not o.hitCar then
                N(K, L)
                local P = ac.getSim()
                local D = P and P.carsCount or 0
                local m = nil
                local s = o.distance
                for P = 0, D - 1, 1 do
                    local D = ac.getCar(P)
                    if D and D.position then
                        local g = 4.5
                        local i, T, H
                        local k = 1.5
                        i = D.position.x
                        T = D.position.y + 0.8
                        H = D.position.z
                        if D.look then
                            i = i + D.look.x * k
                            H = H + D.look.z * k
                        end
                        j(U, i, T, H)
                        local G = h(C, K, U, g)
                        if G and (G > 0.1 and G < s) then
                            s = G
                            m = P
                        end
                    end
                end
                if m ~= nil then
                    o.hit = true
                    o.distance = s
                    o.point.x = C.x + K.x * s
                    o.point.y = C.y + K.y * s
                    o.point.z = C.z + K.z * s
                    j(o.normal, 0, 1, 0)
                    o.hitCar = true
                    o.hitType = "car_sphere"
                    o.carPart = "body"
                    o.carIndex = m
                end
            end
            if f.trackRoot and not E.skipTrackRaycast then
                local D = f.trackRoot:raycast(P, f.sceneRef, T, H)
                if D and (D >= 0 and D < o.distance) then
                    o.hit = true
                    o.distance = D
                    o.point.x = C.x + L.x * D
                    o.point.y = C.y + L.y * D
                    o.point.z = C.z + L.z * D
                    N(o.normal, H)
                    o.hitCar = false
                    o.carIndex = nil
                    o.hitType = "track"
                    if f.sceneRef and f.sceneRef.name then
                        o.carPart = f.sceneRef:name(1) or "mesh"
                    else
                        o.carPart = "mesh"
                    end
                end
            end
            E.lastResult.hit = o.hit
            E.lastResult.distance = o.distance
            N(E.lastResult.point, o.point)
            N(E.lastResult.normal, o.normal)
            E.lastResult.hitCar = o.hitCar
            E.lastResult.carIndex = o.carIndex
            E.lastResult.carPart = o.carPart
            E.lastResult.hitType = o.hitType
            N(E.lastOrigin, C)
            N(E.lastDirection, L)
            E.hasValidCache = true
            E.sceneHitCar = o.hitCar
        elseif E.hasValidCache and E.lastResult.hit then
            o.hit = E.lastResult.hit
            o.hitCar = E.lastResult.hitCar
            o.carIndex = E.lastResult.carIndex
            o.carPart = E.lastResult.carPart
            o.hitType = E.lastResult.hitType
            o.distance = E.lastResult.distance
            N(o.normal, E.lastResult.normal)
            if E.lastResult.hitCar then
                N(o.point, E.lastResult.point)
            else
                o.point.x = C.x + L.x * o.distance
                o.point.y = C.y + L.y * o.distance
                o.point.z = C.z + L.z * o.distance
            end
        end
        if z and not E.sceneHitCar then
            N(K, L)
            local P = ac.getSim()
            local s = P and P.carsCount or 0
            local g = o.distance
            local i = nil
            for P = 0, s - 1, 1 do
                local s = ac.getCar(P)
                if s and s.position then
                    local T = 4.5
                    local H, k, G
                    local z = 1.5
                    H = s.position.x
                    k = s.position.y + 0.8
                    G = s.position.z
                    if s.look then
                        H = H + s.look.x * z
                        G = G + s.look.z * z
                    end
                    local I = H - C.x
                    local A = k - C.y
                    local L = G - C.z
                    local Y = D((I * I + A * A) + L * L)
                    if Y > 0.5 and Y < m then
                        j(U, H, k, G)
                        local D = h(C, K, U, T)
                        if D and (D > 0.1 and D < g) then
                            g = D
                            i = P
                        end
                    end
                end
            end
            if i ~= nil then
                local P = ac.getCar(i)
                if P and P.position then
                    o.hit = true
                    o.distance = g
                    o.point.x = C.x + K.x * g
                    o.point.y = C.y + K.y * g
                    o.point.z = C.z + K.z * g
                    local m = P.position.x + (P.look and P.look.x * 1.5 or 0)
                    local s = P.position.y + 0.8
                    local T = P.position.z + (P.look and P.look.z * 1.5 or 0)
                    j(U, m, s, T)
                    local H = o.point.x - U.x
                    local k = o.point.y - U.y
                    local G = o.point.z - U.z
                    local z = D((H * H + k * k) + G * G)
                    if z > 0.01 then
                        j(o.normal, H / z, k / z, G / z)
                    end
                    o.hitCar = true
                    o.carIndex = i
                    o.carPart = "body"
                    o.hitType = "car"
                    E.lastResult.hit = true
                    E.lastResult.hitCar = true
                    E.lastResult.carIndex = i
                    E.lastResult.carPart = "body"
                    E.lastResult.hitType = "car"
                    E.lastResult.distance = g
                    N(E.lastResult.point, o.point)
                    N(E.lastResult.normal, o.normal)
                    E.hasValidCache = true
                    E.sceneHitCar = true
                end
            end
        end
        if physics and physics.raycastTrack then
            local P = physics.raycastTrack(C, L, m, k, G)
            if P and (P >= 0 and P < o.distance) then
                o.hit = true
                o.distance = P
                N(o.point, k)
                N(o.normal, G)
                o.hitCar = false
                o.carIndex = nil
                o.carPart = nil
                o.hitType = "terrain"
            end
        end
        return o
    end
    local a = nil
    local u = false
    local function d()
        if u then
            return a
        end
        u = true
        local C, P = pcall(require, "shared/sim/surfaces")
        if C and (P and P.raycastDetailed) then
            a = P
        end
        return a
    end
    local c = nil
    local Z = nil
    local e = 0
    local t = 0.1
    function C.updateSurfaceType(C)
        local P = g()
        if P - e < t then
            return c
        end
        e = P
        local D = d()
        if not D then
            return c
        end
        local m = D.raycastDetailed(C, nil, 10, false)
        if m and m.surface then
            c = m.surface.type
            Z = m.surface
        end
        return c
    end
    function C.getLastSurfaceType()
        return c
    end
    function C.getLastSurfaceInfo()
        return Z
    end
    function C.isSurfaceCalibrationValid()
        return true
    end
    return C
end)(...)
