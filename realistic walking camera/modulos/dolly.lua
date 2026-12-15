return (function(...)
    local P = {
    }
    local l = math.sin
    local Q = math.cos
    local A = math.sqrt
    local W = math.abs
    local I = math.min
    local o = math.max
    local r = math.floor
    local U = math.rad
    local b = math.deg
    local F = math.atan2
    local a = math.asin
    local B = {
        EDIT = 1,
        PREVIEW = 2,
        PLAYBACK = 3,
    }
    local q = {
        ONCE = 1,
        LOOP = 2,
        PING_PONG = 3,
    }
    local s = {
        LINEAR = 1,
        CATMULL_ROM = 2,
        BEZIER = 3,
    }
    local p = {
        LINEAR = 1,
        SMOOTH = 2,
        EASE_IN = 3,
        EASE_OUT = 4,
        EASE_IN_OUT = 5,
    }
    local M = {
        mode = B.EDIT,
        activeTrack = nil,
        playbackProgress = 0,
        playbackSpeed = 1,
        playbackDirection = 1,
        isPlaying = false,
        selectedKeyframe = nil,
        currentPosition = nil,
        currentDirection = nil,
        currentFov = 45,
        currentRoll = 0,
        showDebug = false,
        showPath = true,
        showKeyframes = true,
        showFovCones = true,
        showGroundMarkers = true,
        pathSegments = 50,
        trackingEnabled = false,
        trackingCarIndex = nil,
        trackingLookAhead = 0.1,
    }
    local function f(P)
        return {
            name = P or "New Track",
            keyframes = {
            },
            playback = {
                duration = 10,
                mode = q.ONCE,
                interpolation = s.CATMULL_ROM,
                easing = p.SMOOTH,
            },
            tracking = {
                enabled = false,
                targetCar = nil,
                lookAhead = 0.1,
            },
            created = os.date("%Y-%m-%d %H:%M:%S"),
            modified = os.date("%Y-%m-%d %H:%M:%S"),
        }
    end
    local function D(P, l, Q, A)
        return {
            position = vec3(P.x, P.y, P.z),
            direction = (vec3(l.x, l.y, l.z)):normalize(),
            fov = Q or 45,
            roll = A or 0,
            easing = p.SMOOTH,
        }
    end
    local function S(P, l, Q)
        return P + (l - P) * Q
    end
    local function n(P, l, Q)
        return vec3(S(P.x, l.x, Q), S(P.y, l.y, Q), S(P.z, l.z, Q))
    end
    local function T(P)
        return (P * P) * (1 * P)
    end
    local function J(P)
        return ((P * P) * P) * (P * (P * -9) + 10)
    end
    local function V(P)
        return P * P
    end
    local function m(P)
        return P * (2 - P)
    end
    local function Z(P)
        if P < 0.5 then
            return (2 * P) * P
        else
            return -1 + (2 * P) * P
        end
    end
    local function w(P, l)
        if l == p.LINEAR then
            return P
        elseif l == p.SMOOTH then
            return T(P)
        elseif l == p.EASE_IN then
            return V(P)
        elseif l == p.EASE_OUT then
            return m(P)
        elseif l == p.EASE_IN_OUT then
            return Z(P)
        end
        return P
    end
    local function z(P, l, Q, A, W)
        local I = W * W
        local o = I * W
        local r = ((-0.5 * P + 1.5 * l) - 1.5 * Q) + 0.5 * A
        local U = ((P - 2.5 * l) + 2 * Q) - 0.5 * A
        local b = -0.5 * P + 0.5 * Q
        local F = l
        return ((r * o + U * I) + b * W) + F
    end
    local function u(P, l, Q, A, W)
        return vec3(z(P.x, l.x, Q.x, A.x, W), z(P.y, l.y, Q.y, A.y, W), z(P.z, l.z, Q.z, A.z, W))
    end
    function P.getInterpolatedPosition(P)
        local l = M.activeTrack
        if not l or #l.keyframes < 2 then
            return nil
        end
        local Q = l.keyframes
        local A = #Q
        P = o(0, I(1, P))
        local W = w(P, l.playback.easing)
        local U = A - 1
        local b = W * U
        local F = r(b)
        local a = b - F
        if F >= U then
            F = U - 1
            a = 1
        end
        local B = o(1, F)
        local q = F + 1
        local p = I(A, F + 2)
        local f = I(A, F + 3)
        local D = Q[B].position
        local S = Q[q].position
        local T = Q[p].position
        local J = Q[f].position
        if l.playback.interpolation == s.LINEAR then
            return n(S, T, a)
        elseif l.playback.interpolation == s.CATMULL_ROM then
            return u(D, S, T, J, a)
        else
            return n(S, T, a)
        end
    end
    function P.getInterpolatedDirection(P)
        local l = M.activeTrack
        if not l or #l.keyframes < 2 then
            return nil
        end
        local Q = l.keyframes
        local A = #Q
        P = o(0, I(1, P))
        local W = w(P, l.playback.easing)
        local U = A - 1
        local b = W * U
        local F = r(b)
        local a = b - F
        if F >= U then
            F = U - 1
            a = 1
        end
        local B = o(1, F)
        local q = F + 1
        local p = I(A, F + 2)
        local f = I(A, F + 3)
        local D = Q[B].direction
        local S = Q[q].direction
        local T = Q[p].direction
        local J = Q[f].direction
        local V
        if l.playback.interpolation == s.LINEAR then
            V = n(S, T, a)
        else
            V = u(D, S, T, J, a)
        end
        return V:normalize()
    end
    function P.getInterpolatedFov(P)
        local l = M.activeTrack
        if not l or #l.keyframes < 2 then
            return 45
        end
        local Q = l.keyframes
        local A = #Q
        P = o(0, I(1, P))
        local W = w(P, l.playback.easing)
        local U = A - 1
        local b = W * U
        local F = r(b)
        local a = b - F
        if F >= U then
            F = U - 1
            a = 1
        end
        local B = F + 1
        local q = I(A, F + 2)
        return S(Q[B].fov, Q[q].fov, T(a))
    end
    function P.getInterpolatedRoll(P)
        local l = M.activeTrack
        if not l or #l.keyframes < 2 then
            return 0
        end
        local Q = l.keyframes
        local A = #Q
        P = o(0, I(1, P))
        local W = w(P, l.playback.easing)
        local U = A - 1
        local b = W * U
        local F = r(b)
        local a = b - F
        if F >= U then
            F = U - 1
            a = 1
        end
        local B = F + 1
        local q = I(A, F + 2)
        return S(Q[B].roll, Q[q].roll, T(a))
    end
    function P.getInterpolatedState(l)
        return {
            position = P.getInterpolatedPosition(l),
            direction = P.getInterpolatedDirection(l),
            fov = P.getInterpolatedFov(l),
            roll = P.getInterpolatedRoll(l),
        }
    end
    function P.addKeyframe(P, l, Q, A)
        if not M.activeTrack then
            M.activeTrack = f("Track 1")
        end
        local W = D(P, l, Q, A)
        table.insert(M.activeTrack.keyframes, W)
        M.activeTrack.modified = os.date("%Y-%m-%d %H:%M:%S")
        M.selectedKeyframe = #M.activeTrack.keyframes
        return #M.activeTrack.keyframes
    end
    function P.removeKeyframe(P)
        if not M.activeTrack then
            return false
        end
        local l = M.activeTrack.keyframes
        if P < 1 or P > #l then
            return false
        end
        table.remove(l, P)
        M.activeTrack.modified = os.date("%Y-%m-%d %H:%M:%S")
        if M.selectedKeyframe == P then
            M.selectedKeyframe = I(P, #l)
            if M.selectedKeyframe == 0 then
                M.selectedKeyframe = nil
            end
        elseif M.selectedKeyframe and M.selectedKeyframe > P then
            M.selectedKeyframe = M.selectedKeyframe - 1
        end
        return true
    end
    function P.removeLastKeyframe()
        if not M.activeTrack then
            return false
        end
        return P.removeKeyframe(#M.activeTrack.keyframes)
    end
    function P.updateKeyframe(P, l)
        if not M.activeTrack then
            return false
        end
        local Q = M.activeTrack.keyframes
        if P < 1 or P > #Q then
            return false
        end
        local A = Q[P]
        if l.position then
            A.position = vec3(l.position.x, l.position.y, l.position.z)
        end
        if l.direction then
            A.direction = (vec3(l.direction.x, l.direction.y, l.direction.z)):normalize()
        end
        if l.fov then
            A.fov = l.fov
        end
        if l.roll then
            A.roll = l.roll
        end
        if l.easing then
            A.easing = l.easing
        end
        M.activeTrack.modified = os.date("%Y-%m-%d %H:%M:%S")
        return true
    end
    function P.clearTrack()
        if M.activeTrack then
            M.activeTrack.keyframes = {
            }
            M.selectedKeyframe = nil
            M.playbackProgress = 0
            M.isPlaying = false
        end
    end
    function P.getKeyframeCount()
        if not M.activeTrack then
            return 0
        end
        return #M.activeTrack.keyframes
    end
    function P.getKeyframe(P)
        if not M.activeTrack then
            return nil
        end
        return M.activeTrack.keyframes[P]
    end
    function P.play()
        if not M.activeTrack or #M.activeTrack.keyframes < 2 then
            return false
        end
        M.isPlaying = true
        M.mode = B.PLAYBACK
        return true
    end
    function P.pause()
        M.isPlaying = false
    end
    function P.togglePlayPause()
        if M.isPlaying then
            P.pause()
        else
            P.play()
        end
    end
    function P.stop()
        M.isPlaying = false
        M.playbackProgress = 0
        M.playbackDirection = 1
        M.mode = B.EDIT
    end
    function P.reset()
        M.playbackProgress = 0
        M.playbackDirection = 1
    end
    function P.setProgress(P)
        M.playbackProgress = o(0, I(1, P))
    end
    function P.getProgress()
        return M.playbackProgress
    end
    function P.setSpeed(P)
        M.playbackSpeed = o(0.1, I(5, P))
    end
    function P.getSpeed()
        return M.playbackSpeed
    end
    function P.setDuration(P)
        if M.activeTrack then
            M.activeTrack.playback.duration = o(1, I(300, P))
        end
    end
    function P.getDuration()
        if M.activeTrack then
            return M.activeTrack.playback.duration
        end
        return 10
    end
    function P.update(l)
        if not M.activeTrack or #M.activeTrack.keyframes < 2 then
            return nil
        end
        if M.isPlaying and M.mode == B.PLAYBACK then
            local P = M.activeTrack.playback.duration
            local Q = ((l / P) * M.playbackSpeed) * M.playbackDirection
            M.playbackProgress = M.playbackProgress + Q
            local A = M.activeTrack.playback.mode
            if A == q.ONCE then
                if M.playbackProgress >= 1 then
                    M.playbackProgress = 1
                    M.isPlaying = false
                elseif M.playbackProgress <= 0 then
                    M.playbackProgress = 0
                    M.isPlaying = false
                end
            elseif A == q.LOOP then
                if M.playbackProgress >= 1 then
                    M.playbackProgress = 0
                elseif M.playbackProgress <= 0 then
                    M.playbackProgress = 1
                end
            elseif A == q.PING_PONG then
                if M.playbackProgress >= 1 then
                    M.playbackProgress = 1
                    M.playbackDirection = -1
                elseif M.playbackProgress <= 0 then
                    M.playbackProgress = 0
                    M.playbackDirection = 1
                end
            end
        end
        M.currentPosition = P.getInterpolatedPosition(M.playbackProgress)
        M.currentDirection = P.getInterpolatedDirection(M.playbackProgress)
        M.currentFov = P.getInterpolatedFov(M.playbackProgress)
        M.currentRoll = P.getInterpolatedRoll(M.playbackProgress)
        if M.trackingEnabled and M.currentPosition then
            local l = P.getTrackingTargetPosition()
            if l then
                local P = (l - M.currentPosition):normalize()
                M.currentDirection = P
            end
        end
        return {
            position = M.currentPosition,
            direction = M.currentDirection,
            fov = M.currentFov,
            roll = M.currentRoll,
            progress = M.playbackProgress,
            isPlaying = M.isPlaying,
        }
    end
    function P.setTrackingEnabled(P)
        M.trackingEnabled = P
    end
    function P.isTrackingEnabled()
        return M.trackingEnabled
    end
    function P.setTrackingTarget(P)
        M.trackingCarIndex = P
    end
    function P.getTrackingTargetPosition()
        local P = ac.getSim()
        if not P then
            return nil
        end
        local l = M.trackingCarIndex
        if l == nil then
            local l = 999999
            local Q = nil
            for P = 0, P.carsCount - 1, 1 do
                local A = ac.getCar(P)
                if A and (A.position and M.currentPosition) then
                    local P = (A.position - M.currentPosition):length()
                    if P < l then
                        l = P
                        Q = A.position
                    end
                end
            end
            return Q
        else
            local P = ac.getCar(l)
            if P and P.position then
                if P.velocity and M.trackingLookAhead > 0 then
                    return P.position + P.velocity * M.trackingLookAhead
                end
                return P.position
            end
        end
        return nil
    end
    function P.render3D()
    end
    function P.renderFovCone(P, l)
    end
    function P.setMode(P)
        M.mode = P
        if P == B.EDIT then
            M.isPlaying = false
        end
    end
    function P.getMode()
        return M.mode
    end
    function P.getModeString()
        if M.mode == B.EDIT then
            return "EDIT"
        elseif M.mode == B.PREVIEW then
            return "PREVIEW"
        elseif M.mode == B.PLAYBACK then
            return "PLAYBACK"
        end
        return "UNKNOWN"
    end
    function P.isEnabled()
        return M.activeTrack ~= nil and #M.activeTrack.keyframes >= 2
    end
    function P.isPlaying()
        return M.isPlaying
    end
    function P.setShowDebug(P)
    end
    function P.isShowingDebug()
        return false
    end
    function P.setShowPath(P)
    end
    function P.setShowKeyframes(P)
    end
    function P.setShowFovCones(P)
    end
    function P.setShowGroundMarkers(P)
    end
    function P.selectKeyframe(P)
        if not M.activeTrack then
            return
        end
        if P and (P < 1 or P > #M.activeTrack.keyframes) then
            return
        end
        M.selectedKeyframe = P
    end
    function P.getSelectedKeyframe()
        return M.selectedKeyframe
    end
    function P.selectNextKeyframe()
        if not M.activeTrack or #M.activeTrack.keyframes == 0 then
            return
        end
        if M.selectedKeyframe then
            M.selectedKeyframe = M.selectedKeyframe + 1
            if M.selectedKeyframe > #M.activeTrack.keyframes then
                M.selectedKeyframe = 1
            end
        else
            M.selectedKeyframe = 1
        end
    end
    function P.selectPreviousKeyframe()
        if not M.activeTrack or #M.activeTrack.keyframes == 0 then
            return
        end
        if M.selectedKeyframe then
            M.selectedKeyframe = M.selectedKeyframe - 1
            if M.selectedKeyframe < 1 then
                M.selectedKeyframe = #M.activeTrack.keyframes
            end
        else
            M.selectedKeyframe = #M.activeTrack.keyframes
        end
    end
    function P.newTrack(P)
        M.activeTrack = f(P)
        M.selectedKeyframe = nil
        M.playbackProgress = 0
        M.isPlaying = false
        M.mode = B.EDIT
    end
    function P.getTrack()
        return M.activeTrack
    end
    function P.setPlaybackMode(P)
        if M.activeTrack then
            M.activeTrack.playback.mode = P
        end
    end
    function P.getPlaybackMode()
        if M.activeTrack then
            return M.activeTrack.playback.mode
        end
        return q.ONCE
    end
    function P.setInterpolation(P)
        if M.activeTrack then
            M.activeTrack.playback.interpolation = P
        end
    end
    function P.getInterpolation()
        if M.activeTrack then
            return M.activeTrack.playback.interpolation
        end
        return s.CATMULL_ROM
    end
    function P.setEasing(P)
        if M.activeTrack then
            M.activeTrack.playback.easing = P
        end
    end
    function P.getEasing()
        if M.activeTrack then
            return M.activeTrack.playback.easing
        end
        return p.SMOOTH
    end
    function P.getCurrentPosition()
        return M.currentPosition
    end
    function P.getCurrentDirection()
        return M.currentDirection
    end
    function P.getCurrentFov()
        return M.currentFov
    end
    function P.getCurrentRoll()
        return M.currentRoll
    end
    function P.serializeTrack()
        if not M.activeTrack then
            return nil
        end
        local P = M.activeTrack
        local l = {
            name = P.name,
            playback = {
                duration = P.playback.duration,
                mode = P.playback.mode,
                interpolation = P.playback.interpolation,
                easing = P.playback.easing,
            },
            tracking = {
                enabled = P.tracking.enabled,
                targetCar = P.tracking.targetCar,
                lookAhead = P.tracking.lookAhead,
            },
            keyframes = {
            },
        }
        for P, Q in ipairs(P.keyframes) do
            table.insert(l.keyframes, {
                px = Q.position.x,
                py = Q.position.y,
                pz = Q.position.z,
                dx = Q.direction.x,
                dy = Q.direction.y,
                dz = Q.direction.z,
                fov = Q.fov,
                roll = Q.roll,
                easing = Q.easing,
            })
        end
        return l
    end
    function P.deserializeTrack(P)
        if not P then
            return false
        end
        local l = f(P.name)
        if P.playback then
            l.playback.duration = P.playback.duration or 10
            l.playback.mode = P.playback.mode or q.ONCE
            l.playback.interpolation = P.playback.interpolation or s.CATMULL_ROM
            l.playback.easing = P.playback.easing or p.SMOOTH
        end
        if P.tracking then
            l.tracking.enabled = P.tracking.enabled or false
            l.tracking.targetCar = P.tracking.targetCar
            l.tracking.lookAhead = P.tracking.lookAhead or 0.1
        end
        if P.keyframes then
            for P, Q in ipairs(P.keyframes) do
                local A = {
                    position = vec3(Q.px, Q.py, Q.pz),
                    direction = (vec3(Q.dx, Q.dy, Q.dz)):normalize(),
                    fov = Q.fov or 45,
                    roll = Q.roll or 0,
                    easing = Q.easing or p.SMOOTH,
                }
                table.insert(l.keyframes, A)
            end
        end
        M.activeTrack = l
        M.selectedKeyframe = nil
        M.playbackProgress = 0
        M.isPlaying = false
        return true
    end
    P.MODE = B
    P.PLAYBACK_MODE = q
    P.INTERPOLATION = s
    P.EASING = p
    P.COLORS = COLORS
    return P
end)(...)