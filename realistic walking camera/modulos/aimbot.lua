return (function(...)
    local r = {
    }
    local h = math.sin
    local F = math.cos
    local y = math.sqrt
    local M = math.abs
    local g = math.min
    local E = math.max
    local B = math.deg
    local v = math.rad
    local G = math.asin
    local V = math.acos
    local f = math.atan2
    local z = os.clock
    local m = {
        NONE = 0,
        WORLD_POINT = 1,
        CAR_TRACKING = 2,
        NATURAL_TRACKING = 3,
    }
    local L = false
    local function H(r)
        if L then
            H(r)
        end
    end
    local T = {
        lockMode = m.NONE,
        aiming = false,
        worldPoint = nil,
        lockDistance = 0,
        trackedCarIndex = nil,
        trackingOffset = nil,
        carVelocity = vec3(0, 0, 0),
        predictionAmount = 0,
        difficultyTime = 0,
        difficultyOffset = {
            pitch = 0,
            yaw = 0,
        },
        difficultyTarget = {
            pitch = 0,
            yaw = 0,
        },
        isRunning = false,
        movementSpeed = 0,
        trackedCarSpeed = 0,
        transitionProgress = 0,
        lastTargetRotation = nil,
        rangefinder = {
            hit = false,
            distance = 0,
            point = nil,
            normal = nil,
            hitCar = false,
            carIndex = nil,
            carPart = nil,
            hitType = "none",
        },
        carNameCache = {
        },
        humanizerTime = 0,
        humanizerOffset = {
            pitch = 0,
            yaw = 0,
        },
        humanizerTarget = {
            pitch = 0,
            yaw = 0,
        },
    }
    local i = vec3(0, 0, 0)
    local Y = vec3(0, 0, 0)
    local K = vec3(0, 0, 0)
    local c = vec3(0, 0, 0)
    local j = vec3(0, 0, 0)
    local w = vec3(0, 0.6, 0)
    local x = {
        pitch = 0,
        yaw = 0,
        basePitch = 0,
        baseYaw = 0,
        distance = 0,
        transition = 0,
        isNaturalTracking = false,
        lockMode = 0,
    }
    local O = vec3(0, 0, 0)
    local n = vec3(0, 0, 0)
    local X = vec3(0, 0, 0)
    local N = vec3(0, 0, 0)
    local P = vec3(0, 0, 0)
    local p = vec3(0, 0, 0)
    local function b(r, h)
        if not h or not h.position or not h.look or not h.side or not h.up then
            return nil
        end
        local F = r.x - h.position.x
        local y = r.y - h.position.y
        local M = r.z - h.position.z
        P.x = (F * h.side.x + y * h.side.y) + M * h.side.z
        P.y = (F * h.up.x + y * h.up.y) + M * h.up.z
        P.z = (F * h.look.x + y * h.look.y) + M * h.look.z
        return P
    end
    local function t(r, h)
        if not h or not h.position or not h.look or not h.side or not h.up then
            return nil
        end
        p.x = (h.side.x * r.x + h.up.x * r.y) + h.look.x * r.z
        p.y = (h.side.y * r.x + h.up.y * r.y) + h.look.y * r.z
        p.z = (h.side.z * r.x + h.up.z * r.y) + h.look.z * r.z
        p.x = p.x + h.position.x
        p.y = p.y + h.position.y
        p.z = p.z + h.position.z
        return p
    end
    local I = {
        lastHumanizerTime = 0,
        lastDifficultyTime = 0,
        updateInterval = 0.05,
        lastRangefinderTime = 0,
        rangefinderInterval = 0.033,
        cachedHumanizer = {
            pitch = 0,
            yaw = 0,
        },
        cachedDifficulty = {
            pitch = 0,
            yaw = 0,
        },
    }
    local a = {
        enabled = false,
        maxRaycastDistance = 500,
        fallbackDistance = 10,
        carDetectionRadius = 8,
        carDetectionAngle = 45,
        lockTransitionSpeed = 4,
        unlockTransitionSpeed = 8,
        precisionMode = true,
        precisionMultiplier = 0.3,
        runningDifficultyEnabled = true,
        runningDifficultyAmount = 0.8,
        runningDifficultySpeed = 1.5,
        runningDifficultySmoothing = 0.92,
        movementDifficultyEnabled = true,
        movementDifficultyAmount = 0.3,
        movementDifficultyMax = 1,
        carSpeedDifficultyEnabled = true,
        carSpeedDifficultyAmount = 0.02,
        carSpeedDifficultyMax = 3,
        carTrackingPredictionEnabled = true,
        carTrackingPredictionAmount = 0.08,
        carTrackingPredictionSmoothing = 0.92,
        carTrackingHeight = 0.6,
        carTrackingUseRaycastPoint = true,
        humanizerAmount = 0.5,
        naturalTrackingEnabled = false,
        naturalTrackingToggleMode = false,
        naturalTrackingDifficultyMultiplier = 1.5,
        showDistance = true,
        showHitInfo = true,
        showLockIndicator = true,
    }
    function r.isEnabled()
        return a.enabled
    end
    function r.setEnabled(h)
        a.enabled = h
        if not h then
            r.unlock()
        end
    end
    function r.getMaxRaycastDistance()
        return a.maxRaycastDistance
    end
    function r.setMaxRaycastDistance(r)
        a.maxRaycastDistance = math.max(10, math.min(1000, r))
    end
    function r.getCarDetectionRadius()
        return a.carDetectionRadius
    end
    function r.setCarDetectionRadius(r)
        a.carDetectionRadius = math.max(1, math.min(30, r))
    end
    function r.getFallbackDistance()
        return a.fallbackDistance
    end
    function r.setFallbackDistance(r)
        a.fallbackDistance = math.max(1, math.min(100, r))
    end
    function r.getCarTrackingPredictionEnabled()
        return a.carTrackingPredictionEnabled
    end
    function r.setCarTrackingPredictionEnabled(r)
        a.carTrackingPredictionEnabled = r
    end
    function r.getCarTrackingPredictionAmount()
        return a.carTrackingPredictionAmount
    end
    function r.setCarTrackingPredictionAmount(r)
        a.carTrackingPredictionAmount = math.max(0, math.min(0.3, r))
    end
    function r.getShowDistance()
        return a.showDistance
    end
    function r.setShowDistance(r)
        a.showDistance = r
    end
    function r.getShowHitInfo()
        return a.showHitInfo
    end
    function r.setShowHitInfo(r)
        a.showHitInfo = r
    end
    function r.getPrecisionMode()
        return a.precisionMode
    end
    function r.setPrecisionMode(r)
        a.precisionMode = r
    end
    function r.getPrecisionMultiplier()
        return a.precisionMultiplier
    end
    function r.setPrecisionMultiplier(r)
        a.precisionMultiplier = math.max(0.1, math.min(1, r))
    end
    function r.getHumanizerAmount()
        return a.humanizerAmount
    end
    function r.setHumanizerAmount(r)
        a.humanizerAmount = math.max(0, math.min(1, r))
    end
    function r.getNaturalTrackingEnabled()
        return a.naturalTrackingEnabled
    end
    function r.setNaturalTrackingEnabled(h)
        a.naturalTrackingEnabled = h
        if not h and T.lockMode == m.NATURAL_TRACKING then
            r.unlock()
        end
    end
    function r.getNaturalTrackingToggleMode()
        return a.naturalTrackingToggleMode
    end
    function r.setNaturalTrackingToggleMode(r)
        a.naturalTrackingToggleMode = r
    end
    function r.getNaturalTrackingDifficultyMultiplier()
        return a.naturalTrackingDifficultyMultiplier
    end
    function r.setNaturalTrackingDifficultyMultiplier(r)
        a.naturalTrackingDifficultyMultiplier = math.max(0.5, math.min(3, r))
    end
    function r.isAiming()
        return T.aiming
    end
    function r.isLocked()
        return T.lockMode ~= m.NONE
    end
    function r.isWorldPointLocked()
        return T.lockMode == m.WORLD_POINT
    end
    function r.isCarTrackingLocked()
        return T.lockMode == m.CAR_TRACKING
    end
    function r.isNaturalTrackingLocked()
        return T.lockMode == m.NATURAL_TRACKING
    end
    function r.isAnyCarTracking()
        return T.lockMode == m.CAR_TRACKING or T.lockMode == m.NATURAL_TRACKING
    end
    function r.getLockMode()
        return T.lockMode
    end
    function r.getTrackedCarIndex()
        return T.trackedCarIndex
    end
    function r.getWorldPoint()
        return T.worldPoint
    end
    function r.getLockDistance()
        return T.lockDistance
    end
    function r.getTransitionProgress()
        return T.transitionProgress
    end
    function r.getRangefinder()
        return T.rangefinder
    end
    function r.getCurrentDistance()
        if T.rangefinder.hit then
            return T.rangefinder.distance
        end
        return a.maxRaycastDistance
    end
    function r.getHitPoint()
        return T.rangefinder.point
    end
    function r.isHitting()
        return T.rangefinder.hit
    end
    function r.isHittingCar()
        return T.rangefinder.hitCar
    end
    function r.getHitCarPart()
        return T.rangefinder.carPart
    end
    function r.getHitCarIndex()
        return T.rangefinder.carIndex
    end
    local function D(r)
        if not r then
            return "Car"
        end
        local h = T.carNameCache[r]
        if h then
            return h
        end
        local F = ac.getCar(r)
        local y
        if F then
            y = ac.getCarName(r, false) or "Car " .. r
        else
            y = "Car " .. tostring(r)
        end
        T.carNameCache[r] = y
        return y
    end
    function r.getHitDescription()
        if not T.rangefinder.hit then
            return "---"
        end
        local r = T.rangefinder.hitType or "unknown"
        if r == "car" or T.rangefinder.hitCar then
            local r = D(T.rangefinder.carIndex)
            local h = T.rangefinder.carPart or "body"
            return string.format("%s [%s]", r, h)
        elseif r == "track" then
            local r = T.rangefinder.carPart or "mesh"
            r = (r:gsub("^%d+_", "")):gsub("_LOD%d*$", "")
            return string.format("Track [%s]", r)
        elseif r == "terrain" then
            return "Terrain"
        else
            return "Surface"
        end
    end
    function r.getHitType()
        return T.rangefinder.hitType or "none"
    end
    function r.getLockStatusDescription()
        if T.lockMode == m.NONE then
            if T.aiming then
                return "AIMING..."
            end
            return "UNLOCKED"
        elseif T.lockMode == m.WORLD_POINT then
            local r = a.worldPointStabilized and " [STABILIZED]" or ""
            return "WORLD LOCK" .. r
        elseif T.lockMode == m.CAR_TRACKING then
            local r = ac.getCar(T.trackedCarIndex)
            if r then
                local h = D(T.trackedCarIndex)
                local F = r.speedKmh or 0
                return string.format("TRACKING: %s (%.0f km/h)", h, F)
            end
            return "TRACKING: Unknown"
        elseif T.lockMode == m.NATURAL_TRACKING then
            local r = ac.getCar(T.trackedCarIndex)
            if r then
                local h = D(T.trackedCarIndex)
                local F = r.speedKmh or 0
                local y = math.floor((a.humanizerAmount or 0.5) * 100)
                return string.format("NATURAL: %s (%.0f km/h) [%d%%]", h, F, y)
            end
            return "NATURAL: Unknown"
        end
        return "UNKNOWN"
    end
    function r.startAiming()
        if not a.enabled then
            return
        end
        T.aiming = true
    end
    function r.lockWorldPoint(r, h, F)
        H("AIMBOT: lockWorldPoint() CALLED")
        if not a.enabled then
            H("AIMBOT: lockWorldPoint() ABORTED - config.enabled=false")
            return false
        end
        T.aiming = false
        local g = (vec3(h.x, h.y, h.z)):normalize()
        local E = a.fallbackDistance
        local B = nil
        local v = false
        local G = nil
        local V = nil
        if F and F.castRayImmediate then
            local h = F.castRayImmediate(r, g, a.maxRaycastDistance)
            H(string.format("AIMBOT: castRayImmediate returned hit=%s, hitCar=%s, carIndex=%s, dist=%.2f, hitType=%s", tostring(h.hit), tostring(h.hitCar), tostring(h.carIndex), h.distance or -1, tostring(h.hitType)))
            if h.hit and (h.distance and h.distance > 0) then
                E = h.distance
                V = h.hitType
                if h.hitCar and h.carIndex ~= nil then
                    v = true
                    G = h.carIndex
                    H(string.format("AIMBOT: Using carIndex=%d from raycast", G))
                elseif h.hitCar then
                    local h = ac.getSim()
                    local F = h and h.carsCount or 0
                    local B = -999999
                    for h = 0, F - 1, 1 do
                        local F = ac.getCar(h)
                        if F and F.position then
                            local v = F.position.x - r.x
                            local V = F.position.y - r.y
                            local f = F.position.z - r.z
                            local z = y((v * v + V * V) + f * f)
                            if z > 1 and z < a.maxRaycastDistance then
                                local r = 1 / z
                                local F = v * r
                                local y = V * r
                                local m = f * r
                                local L = (F * g.x + y * g.y) + m * g.z
                                if L > 0.7 then
                                    local r = M(z - E)
                                    local F = L * 100 - r * 2
                                    if F > B then
                                        B = F
                                        G = h
                                    end
                                end
                            end
                        end
                    end
                    if G ~= nil then
                        v = true
                        H(string.format("AIMBOT: Fallback found carIndex=%d", G))
                    else
                        H("AIMBOT: Fallback FAILED to find car")
                    end
                end
                if h.point then
                    B = vec3(h.point.x, h.point.y, h.point.z)
                else
                    B = vec3(r.x + g.x * E, r.y + g.y * E, r.z + g.z * E)
                end
            end
        end
        if not B then
            E = a.fallbackDistance
            B = r + g * E
        end
        H(string.format("AIMBOT: FINAL DECISION - hitCar=%s, hitCarIndex=%s, lockDist=%.2f", tostring(v), tostring(G), E))
        if v and G ~= nil then
            local r = ac.getCar(G)
            if r and r.position then
                T.trackedCarIndex = G
                T.lockMode = m.CAR_TRACKING
                T.worldPoint = nil
                if V == "car_sphere" then
                    T.trackingOffset = vec3(0, 0.8, 1.5)
                    H("AIMBOT: Using car center offset (ray-sphere fallback)")
                else
                    local h = b(B, r)
                    if h then
                        T.trackingOffset = vec3(h.x, h.y, h.z)
                        H(string.format("AIMBOT: Using exact mesh point offset (%.2f, %.2f, %.2f)", h.x, h.y, h.z))
                    else
                        T.trackingOffset = vec3(0, 0.8, 1.5)
                    end
                end
                T.lockDistance = E
                T.carVelocity = vec3(0, 0, 0)
                T.predictionAmount = 0
                T.transitionProgress = 1
                T.difficultyOffset = {
                    pitch = 0,
                    yaw = 0,
                }
                T.difficultyTarget = {
                    pitch = 0,
                    yaw = 0,
                }
                H(string.format("AIMBOT: SUCCESS! CAR_TRACKING mode, car=%d", G))
                return true
            end
        end
        H(string.format("AIMBOT: Falling back to WORLD_POINT mode (lockPoint=%s)", tostring(B ~= nil)))
        T.worldPoint = B
        T.lockDistance = E
        T.lockMode = m.WORLD_POINT
        T.trackedCarIndex = nil
        T.trackingOffset = nil
        T.transitionProgress = 1
        T.difficultyOffset = {
            pitch = 0,
            yaw = 0,
        }
        T.difficultyTarget = {
            pitch = 0,
            yaw = 0,
        }
        return true
    end
    function r.lockCarTracking(r, h, F)
        if not a.enabled then
            return false
        end
        local M = (vec3(h.x, h.y, h.z)):normalize()
        local v = false
        local G = nil
        local f = nil
        local z = a.fallbackDistance
        if F and F.castRayImmediate then
            local h = F.castRayImmediate(r, M, a.maxRaycastDistance)
            if h and h.hit then
                z = h.distance
                f = h.point and vec3(h.point.x, h.point.y, h.point.z)
                if h.hitCar and h.carIndex ~= nil then
                    v = true
                    G = h.carIndex
                end
            end
        end
        if v and G ~= nil then
            local h = ac.getCar(G)
            if h and h.position then
                T.trackedCarIndex = G
                T.lockMode = m.CAR_TRACKING
                T.worldPoint = nil
                if f then
                    local r = b(f, h)
                    if r then
                        T.trackingOffset = vec3(r.x, r.y, r.z)
                    else
                        T.trackingOffset = vec3(0, 0.6, 0)
                    end
                    T.lockDistance = z
                else
                    local F = r + M * z
                    local y = b(F, h)
                    if y then
                        T.trackingOffset = vec3(y.x, y.y, y.z)
                    else
                        T.trackingOffset = vec3(0, 0.6, 0)
                    end
                    T.lockDistance = z
                end
                T.carVelocity = vec3(0, 0, 0)
                T.predictionAmount = 0
                T.transitionProgress = 1
                T.difficultyOffset = {
                    pitch = 0,
                    yaw = 0,
                }
                T.difficultyTarget = {
                    pitch = 0,
                    yaw = 0,
                }
                return true
            end
        end
        local L = ac.getSim()
        local H = L and L.carsCount or 0
        local i = nil
        local Y = -999999
        N.x = M.x
        N.y = M.y
        N.z = M.z
        for h = 0, H - 1, 1 do
            local F = ac.getCar(h)
            if F and F.position then
                n.x = F.position.x - r.x
                n.y = F.position.y - r.y
                n.z = F.position.z - r.z
                local M = y((n.x * n.x + n.y * n.y) + n.z * n.z)
                if M > 2 and M < a.maxRaycastDistance then
                    local r = 1 / M
                    X.x = n.x * r
                    X.y = n.y * r
                    X.z = n.z * r
                    local F = (X.x * N.x + X.y * N.y) + X.z * N.z
                    local y = V(E(-1, g(1, F)))
                    local v = B(y)
                    if v < a.carDetectionAngle then
                        local r = (a.carDetectionAngle - v) * 10
                        local F = E(0, 100 - M)
                        local y = r + F
                        if y > Y then
                            Y = y
                            i = h
                        end
                    end
                end
            end
        end
        if i ~= nil then
            local r = ac.getCar(i)
            T.trackedCarIndex = i
            T.lockMode = m.CAR_TRACKING
            T.worldPoint = nil
            T.trackingOffset = vec3(0, a.carTrackingHeight, 0)
            T.lockDistance = a.fallbackDistance
            T.carVelocity = vec3(0, 0, 0)
            T.predictionAmount = 0
            T.transitionProgress = 1
            T.difficultyOffset = {
                pitch = 0,
                yaw = 0,
            }
            T.difficultyTarget = {
                pitch = 0,
                yaw = 0,
            }
            return true
        end
        return false
    end
    function r.lockNaturalTracking(r, h)
        if not a.enabled then
            return false
        end
        if not a.naturalTrackingEnabled then
            return false
        end
        if not r or not h then
            return false
        end
        local F = ac.getSim()
        local M = F and F.carsCount or 0
        local v = nil
        local G = -999999
        local f, z, L = h.x, h.y, h.z
        local H = y((f * f + z * z) + L * L)
        if H > 0.001 then
            local r = 1 / H
            N.x = f * r
            N.y = z * r
            N.z = L * r
        else
            N.x = 0
            N.y = 0
            N.z = -1
        end
        for h = 0, M - 1, 1 do
            local F = ac.getCar(h)
            if F and F.position then
                n.x = F.position.x - r.x
                n.y = F.position.y - r.y
                n.z = F.position.z - r.z
                local M = y((n.x * n.x + n.y * n.y) + n.z * n.z)
                if M > 2 and M < a.maxRaycastDistance then
                    local r = 1 / M
                    X.x = n.x * r
                    X.y = n.y * r
                    X.z = n.z * r
                    local F = (X.x * N.x + X.y * N.y) + X.z * N.z
                    local y = V(E(-1, g(1, F)))
                    local f = B(y)
                    if f < a.carDetectionAngle then
                        local r = (a.carDetectionAngle - f) * 10
                        local F = E(0, 100 - M)
                        local y = r + F
                        if y > G then
                            G = y
                            v = h
                        end
                    end
                end
            end
        end
        if v ~= nil then
            local r = ac.getCar(v)
            T.trackedCarIndex = v
            T.lockMode = m.NATURAL_TRACKING
            T.worldPoint = nil
            if a.carTrackingUseRaycastPoint and (T.rangefinder.hit and (T.rangefinder.hitCar and (T.rangefinder.carIndex == v and (r and (r.position and T.rangefinder.point))))) then
                local h = b(T.rangefinder.point, r)
                if h then
                    T.trackingOffset = vec3(h.x, h.y, h.z)
                else
                    T.trackingOffset = vec3(0, a.carTrackingHeight, 0)
                end
            else
                T.trackingOffset = vec3(0, a.carTrackingHeight, 0)
            end
            T.carVelocity = vec3(0, 0, 0)
            T.predictionAmount = 0
            T.transitionProgress = 0
            T.difficultyOffset = {
                pitch = 0,
                yaw = 0,
            }
            T.difficultyTarget = {
                pitch = 0,
                yaw = 0,
            }
            return true
        end
        return false
    end
    function r.unlock()
        H(string.format("AIMBOT: unlock() called! Previous lockMode=%d, trackedCarIndex=%s", T.lockMode, tostring(T.trackedCarIndex)))
        T.lockMode = m.NONE
        T.aiming = false
        T.worldPoint = nil
        T.trackedCarIndex = nil
        T.trackingOffset = nil
        T.transitionProgress = 0
    end
    function r.disable()
        r.unlock()
    end
    function r.lockPoint(h, F, y)
        return r.lockWorldPoint(h, F, y)
    end
    function r.lockCar(h, F, y)
        return r.lockCarTracking(h, F, y)
    end
    function r.getTargetPoint()
        return T.worldPoint
    end
    function r.getLockDebugInfo()
        return {
            lockMode = T.lockMode,
            lockModeName = T.lockMode == m.NONE and "NONE" or T.lockMode == m.WORLD_POINT and "WORLD_POINT" or T.lockMode == m.CAR_TRACKING and "CAR_TRACKING" or T.lockMode == m.NATURAL_TRACKING and "NATURAL_TRACKING" or "UNKNOWN",
            trackedCarIndex = T.trackedCarIndex,
            trackingOffset = T.trackingOffset,
            worldPoint = T.worldPoint,
            lockDistance = T.lockDistance,
        }
    end
    local Z = 1.6180339887499
    local R = 1.4142135623731
    local function l(r)
        local y = a.humanizerAmount or 0.5
        if y < 0.01 then
            T.humanizerOffset.pitch = T.humanizerOffset.pitch * 0.9
            T.humanizerOffset.yaw = T.humanizerOffset.yaw * 0.9
            return T.humanizerOffset
        end
        T.humanizerTime = T.humanizerTime + r * 1
        local M = z()
        if M - I.lastHumanizerTime >= I.updateInterval then
            I.lastHumanizerTime = M
            local r = T.humanizerTime
            local g = h(r * 0.37) * 0.5 + h((r * 0.17) * R + 1.3) * 0.5
            local E = h(r * 0.99) * 0.5 + F((r * 0.13) * Z + 1.9) * 0.5
            I.cachedHumanizer.pitch = (g * y) * 0.5
            I.cachedHumanizer.yaw = (E * y) * 0.4
        end
        local g = 0.85
        T.humanizerOffset.pitch = T.humanizerOffset.pitch * g + I.cachedHumanizer.pitch * (1 - g)
        T.humanizerOffset.yaw = T.humanizerOffset.yaw * g + I.cachedHumanizer.yaw * (1 - g)
        return T.humanizerOffset
    end
    local function A(r)
        T.difficultyTime = T.difficultyTime + r
        local F = a.humanizerAmount or 0.5
        local y = T.lockMode == m.NATURAL_TRACKING
        local M = z()
        if M - I.lastDifficultyTime >= I.updateInterval then
            I.lastDifficultyTime = M
            local r = 0
            local E = 0
            if a.runningDifficultyEnabled and T.isRunning then
                local F = T.difficultyTime * a.runningDifficultySpeed
                local y = a.runningDifficultyAmount
                local M = h(F * 2.5)
                local g = h(F * 2.6)
                r = M * y
                E = g * y
            end
            if a.movementDifficultyEnabled and T.movementSpeed > 0.1 then
                local F = g(T.movementSpeed * a.movementDifficultyAmount, a.movementDifficultyMax)
                local y = T.difficultyTime * 1.5
                local M = h(y * 3)
                r = r + (M * F) * 0.3
                E = E + (M * F) * 0.25
            end
            if y and (a.carSpeedDifficultyEnabled and T.trackedCarSpeed > 30) then
                local y = (T.trackedCarSpeed - 30) / 100
                y = g(y, 1)
                local M = (y * a.carSpeedDifficultyMax) * F
                local B = T.difficultyTime * 0.7
                local v = (h(B * 1.3) * M) * 0.6
                local G = h(B * 2.1) * M
                r = r + v
                E = E + G
            end
            I.cachedDifficulty.pitch = r
            I.cachedDifficulty.yaw = E
        end
        local E = a.runningDifficultySmoothing
        T.difficultyOffset.pitch = T.difficultyOffset.pitch * E + I.cachedDifficulty.pitch * (1 - E)
        T.difficultyOffset.yaw = T.difficultyOffset.yaw * E + I.cachedDifficulty.yaw * (1 - E)
        if a.precisionMode and not y then
            local r = a.precisionMultiplier or 0.3
            T.difficultyOffset.pitch = T.difficultyOffset.pitch * r
            T.difficultyOffset.yaw = T.difficultyOffset.yaw * r
        end
        return T.difficultyOffset
    end
    function r.setMovementState(r, h)
        T.isRunning = r or false
        T.movementSpeed = h or 0
    end
    local function u(r)
        if not r then
            return false
        end
        if not r.position then
            return false
        end
        if r.isRetired then
            return false
        end
        return true
    end
    local function Q()
        if T.lockMode == m.WORLD_POINT then
            return T.worldPoint
        elseif T.lockMode == m.CAR_TRACKING or T.lockMode == m.NATURAL_TRACKING then
            local h = ac.getCar(T.trackedCarIndex)
            if not u(h) then
                r.unlock()
                return nil
            end
            local F = h and h.position
            if not F then
                return nil
            end
            local M = T.trackingOffset or w
            local g = t(M, h)
            if g then
                i.x = g.x
                i.y = g.y
                i.z = g.z
            else
                i.x = F.x
                i.y = F.y + (M.y or 0.6)
                i.z = F.z
            end
            if a.carTrackingPredictionEnabled and T.predictionAmount > 0 then
                local r = a.carTrackingPredictionAmount
                local F = T.carVelocity
                local M = F:length()
                if M > 5 then
                    local g = h and h.look
                    if g and g:length() > 0.1 then
                        local h = y((g.x * g.x + g.y * g.y) + g.z * g.z)
                        if h > 0.001 then
                            Y.x = g.x / h
                            Y.y = g.y / h
                            Y.z = g.z / h
                        end
                        local E = (F.x * Y.x + F.y * Y.y) + F.z * Y.z
                        local B = E / M
                        if B > 0.7 then
                            i.x = i.x + F.x * r
                            i.y = i.y + F.y * r
                            i.z = i.z + F.z * r
                        else
                            local h = y((F.x * F.x + F.y * F.y) + F.z * F.z)
                            if h > 0.001 then
                                K.x = F.x / h
                                K.y = F.y / h
                                K.z = F.z / h
                            end
                            c.x = K.x + Y.x
                            c.y = K.y + Y.y
                            c.z = K.z + Y.z
                            local g = y((c.x * c.x + c.y * c.y) + c.z * c.z)
                            if g > 0.001 then
                                j.x = c.x / g
                                j.y = c.y / g
                                j.z = c.z / g
                            end
                            local E = M * r
                            i.x = i.x + j.x * E
                            i.y = i.y + j.y * E
                            i.z = i.z + j.z * E
                        end
                    else
                        i.x = i.x + F.x * r
                        i.y = i.y + F.y * r
                        i.z = i.z + F.z * r
                    end
                else
                    i.x = i.x + F.x * r
                    i.y = i.y + F.y * r
                    i.z = i.z + F.z * r
                end
            end
            return i
        end
        return nil
    end
    local S = 0
    function r.getTargetRotation(h, F)
        F = F or 0.016666666666667
        S = S + 1
        local M = S % 60 == 1
        if T.lockMode == m.NONE then
            T.transitionProgress = E(0, T.transitionProgress - a.unlockTransitionSpeed * F)
            if M then
                H("getTargetRotation: lockMode=NONE, returning nil")
            end
            return nil
        end
        if M then
            H(string.format("getTargetRotation: lockMode=%d, trackedCarIndex=%s", T.lockMode, tostring(T.trackedCarIndex)))
        end
        local v = a.maxRaycastDistance or 500
        if T.lockMode == m.WORLD_POINT and T.worldPoint then
            local F = T.worldPoint.x - h.x
            local g = T.worldPoint.y - h.y
            local E = T.worldPoint.z - h.z
            local B = y((F * F + g * g) + E * E)
            if B > v then
                if M then
                    H(string.format("getTargetRotation: WORLD_POINT too far (%.1f > %.1f), unlocking", B, v))
                end
                r.unlock()
                return nil
            end
        elseif (T.lockMode == m.CAR_TRACKING or T.lockMode == m.NATURAL_TRACKING) and T.trackedCarIndex then
            local F = ac.getCar(T.trackedCarIndex)
            if F and F.position then
                local g = F.position.x - h.x
                local E = F.position.y - h.y
                local B = F.position.z - h.z
                local G = y((g * g + E * E) + B * B)
                if G > v then
                    if M then
                        H(string.format("getTargetRotation: CAR too far (%.1f > %.1f), unlocking", G, v))
                    end
                    r.unlock()
                    return nil
                end
            end
        end
        local V = Q()
        if not V then
            if M then
                H("getTargetRotation: targetPoint is NIL! Returning nil")
            end
            return nil
        end
        local z = a.lockTransitionSpeed
        if T.lockMode == m.NATURAL_TRACKING then
            z = z * 0.6
        end
        T.transitionProgress = g(1, T.transitionProgress + z * F)
        O.x = V.x - h.x
        O.y = V.y - h.y
        O.z = V.z - h.z
        local L = y((O.x * O.x + O.y * O.y) + O.z * O.z)
        if L < 0.5 then
            return nil
        end
        local i = 1 / L
        O.x = O.x * i
        O.y = O.y * i
        O.z = O.z * i
        local Y = B(G(E(-1, g(1, O.y))))
        local K = B(f(-O.x, -O.z))
        local c = T.lockMode == m.NATURAL_TRACKING
        local j = 0
        local w = 0
        local n = {
            pitch = 0,
            yaw = 0,
        }
        if c then
            local r = A(F)
            local h = a.naturalTrackingDifficultyMultiplier or 1.5
            j = r.pitch * h
            w = r.yaw * h
        end
        local X = (Y + j) + n.pitch
        local N = (K + w) + n.yaw
        x.pitch = X
        x.yaw = N
        x.basePitch = Y
        x.baseYaw = K
        x.distance = L
        x.transition = T.transitionProgress
        x.isNaturalTracking = c
        x.lockMode = T.lockMode
        x.humanizerAmount = c and (a.humanizerAmount or 0.5) or 0
        return x
    end
    local function k(h)
        if T.lockMode ~= m.CAR_TRACKING and T.lockMode ~= m.NATURAL_TRACKING then
            T.trackedCarSpeed = 0
            return
        end
        if T.trackedCarIndex == nil then
            return
        end
        local F = ac.getCar(T.trackedCarIndex)
        if not u(F) then
            r.unlock()
            return
        end
        T.trackedCarSpeed = F and F.speedKmh or 0
        local M = F and F.velocity
        if M then
            local r = a.carTrackingPredictionSmoothing
            local F = 1 - r
            T.carVelocity.x = T.carVelocity.x * r + M.x * F
            T.carVelocity.y = T.carVelocity.y * r + M.y * F
            T.carVelocity.z = T.carVelocity.z * r + M.z * F
            local B, v, G = T.carVelocity.x, T.carVelocity.y, T.carVelocity.z
            local V = y((B * B + v * v) + G * G)
            if V > 1 then
                T.predictionAmount = g(1, T.predictionAmount + h * 2)
            else
                T.predictionAmount = E(0, T.predictionAmount - h * 4)
            end
        end
    end
    local s = true
    function r.setRangefinderEnabled(r)
        s = r
        if not r then
            T.rangefinder.hit = false
            T.rangefinder.distance = a.maxRaycastDistance
            T.rangefinder.hitType = "none"
            T.rangefinder.hitCar = false
            T.rangefinder.carIndex = nil
            T.rangefinder.carPart = nil
        end
    end
    function r.isRangefinderEnabled()
        return s
    end
    function r.updateRangefinder(r, h, F)
        if not s then
            T.rangefinder.hit = false
            T.rangefinder.distance = a.maxRaycastDistance
            T.rangefinder.hitType = "none"
            T.rangefinder.hitCar = false
            T.rangefinder.carIndex = nil
            T.rangefinder.carPart = nil
            return
        end
        local y = z()
        if y - I.lastRangefinderTime < I.rangefinderInterval then
            return
        end
        I.lastRangefinderTime = y
        if F and F.castRayWithCars then
            local y = F.castRayWithCars(r, h, a.maxRaycastDistance)
            if y then
                T.rangefinder.hit = y.hit
                T.rangefinder.distance = y.distance
                T.rangefinder.hitType = y.hitType or "none"
                T.rangefinder.hitCar = y.hitCar
                T.rangefinder.carIndex = y.carIndex
                T.rangefinder.carPart = y.carPart
                if y.point then
                    T.rangefinder.point = vec3(y.point.x, y.point.y, y.point.z)
                end
                if y.normal then
                    T.rangefinder.normal = vec3(y.normal.x, y.normal.y, y.normal.z)
                end
            end
        else
            T.rangefinder.hit = false
            T.rangefinder.distance = a.maxRaycastDistance
            T.rangefinder.hitType = "none"
            T.rangefinder.hitCar = false
            T.rangefinder.carIndex = nil
            T.rangefinder.carPart = nil
        end
    end
    function r.update(r)
        k(r)
        if T.lockMode == m.NONE then
            T.transitionProgress = E(0, T.transitionProgress - a.unlockTransitionSpeed * r)
        end
    end
    function r.applyConfig(r)
        if not r then
            return
        end
        if r.aimbotEnabled ~= nil then
            a.enabled = r.aimbotEnabled
        end
        if r.aimbotMaxRaycastDistance then
            a.maxRaycastDistance = r.aimbotMaxRaycastDistance
        end
        if r.aimbotFallbackDistance then
            a.fallbackDistance = r.aimbotFallbackDistance
        end
        if r.aimbotCarDetectionRadius then
            a.carDetectionRadius = r.aimbotCarDetectionRadius
        end
        if r.aimbotCarTrackingPredictionEnabled ~= nil then
            a.carTrackingPredictionEnabled = r.aimbotCarTrackingPredictionEnabled
        end
        if r.aimbotCarTrackingPredictionAmount then
            a.carTrackingPredictionAmount = r.aimbotCarTrackingPredictionAmount
        end
        if r.aimbotRunningDifficultyEnabled ~= nil then
            a.runningDifficultyEnabled = r.aimbotRunningDifficultyEnabled
        end
        if r.aimbotRunningDifficultyAmount then
            a.runningDifficultyAmount = r.aimbotRunningDifficultyAmount
        end
        if r.aimbotPrecisionMode ~= nil then
            a.precisionMode = r.aimbotPrecisionMode
        end
        if r.aimbotPrecisionMultiplier then
            a.precisionMultiplier = r.aimbotPrecisionMultiplier
        end
        if r.aimbotHumanizerAmount then
            a.humanizerAmount = r.aimbotHumanizerAmount
        end
        if r.aimbotNaturalTrackingEnabled ~= nil then
            a.naturalTrackingEnabled = r.aimbotNaturalTrackingEnabled
        end
        if r.aimbotNaturalTrackingToggleMode ~= nil then
            a.naturalTrackingToggleMode = r.aimbotNaturalTrackingToggleMode
        end
        if r.aimbotNaturalTrackingDifficultyMultiplier then
            a.naturalTrackingDifficultyMultiplier = r.aimbotNaturalTrackingDifficultyMultiplier
        end
        if r.aimbotShowDistance ~= nil then
            a.showDistance = r.aimbotShowDistance
        end
        if r.aimbotShowHitInfo ~= nil then
            a.showHitInfo = r.aimbotShowHitInfo
        end
    end
    function r.getConfig()
        return {
            enabled = a.enabled,
            maxRaycastDistance = a.maxRaycastDistance,
            fallbackDistance = a.fallbackDistance,
            carDetectionRadius = a.carDetectionRadius,
            carTrackingPredictionEnabled = a.carTrackingPredictionEnabled,
            carTrackingPredictionAmount = a.carTrackingPredictionAmount,
            runningDifficultyEnabled = a.runningDifficultyEnabled,
            runningDifficultyAmount = a.runningDifficultyAmount,
            precisionMode = a.precisionMode,
            precisionMultiplier = a.precisionMultiplier,
            humanizerAmount = a.humanizerAmount,
            naturalTrackingEnabled = a.naturalTrackingEnabled,
            naturalTrackingToggleMode = a.naturalTrackingToggleMode,
            naturalTrackingDifficultyMultiplier = a.naturalTrackingDifficultyMultiplier,
            showDistance = a.showDistance,
            showHitInfo = a.showHitInfo,
        }
    end
    return r
end)(...)