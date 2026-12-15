return (function(...)
    local a = {
    }
    local p = math.abs
    local l = math.pi
    local A = math.max
    local T = math.min
    local N = math.atan2
    local G = math.asin
    local O = math.deg
    local function h()
        return {
            s = 0,
            prev = 0,
            initialized = false,
        }
    end
    local function o(a, p, l)
        if not a.initialized then
            a.s = p
            a.initialized = true
        else
            a.s = l * p + (1 - l) * a.s
        end
        a.prev = p
        return a.s
    end
    local function g(a, p)
        if p <= 0 then
            return 1
        end
        local A = 1 / ((2 * l) * a)
        return 1 / (1 + A / p)
    end
    local function L(a, p, l)
        return {
            minCutoff = a or 1,
            beta = p or 0.3,
            dCutoff = l or 1,
            xLpf = h(),
            dxLpf = h(),
        }
    end
    local function C(a)
        a.xLpf = h()
        a.dxLpf = h()
    end
    local function F(a, l, A)
        if A <= 0 then
            A = 0.01
        end
        local T = a.xLpf.initialized and (l - a.xLpf.prev) / A or 0
        local N = g(a.dCutoff, A)
        local G = o(a.dxLpf, T, N)
        local O = a.minCutoff + a.beta * p(G)
        local h = g(O, A)
        return o(a.xLpf, l, h)
    end
    local function Y(a, p, l, A)
        local T = N(2 * (p * l - a * A), -1 * (p * p + A * A))
        local h = -2 * (l * A + a * p)
        if h > 1 then
            h = 1
        end
        if h < -1 then
            h = -1
        end
        local o = G(h)
        local g = N(2 * (a * l - p * A), -1 * (p * p + l * l))
        return O(o), O(T), O(g)
    end
    local function H(a)
        return a == a and (a ~= math.huge and a ~= -math.huge)
    end
    local function b(a, p)
        if a and H(a) then
            return a
        end
        return p or 0
    end
    local j = vec3(0, 0, 0)
    local B = vec3(0, 0, 0)
    local Q = {
        connected = false,
        connecting = false,
        socket = nil,
        statusMessage = "Disconnected",
        phonePitch = 0,
        phoneYaw = 0,
        phoneRoll = 0,
        rawPitch = 0,
        rawYaw = 0,
        rawRoll = 0,
        phoneQw = 1,
        phoneQx = 0,
        phoneQy = 0,
        phoneQz = 0,
        hasQuaternion = false,
        phoneVelPitch = 0,
        phoneVelYaw = 0,
        phoneVelRoll = 0,
        hasVelocity = false,
        moveX = 0,
        moveY = 0,
        isCrouching = false,
        isSprinting = false,
        phoneFov = 0,
        hasMovement = false,
        phoneTx = 0,
        phoneTy = 0,
        phoneTz = 0,
        has6DOF = false,
        last6DOFTime = 0,
        vel6DOFTx = 0,
        vel6DOFTy = 0,
        vel6DOFTz = 0,
        debug6DOF = "no 6DOF packets yet",
        sixDofPktCount = 0,
        debugLastRawData = "",
        filterPitch = L(0.8, 0.3, 1),
        filterYaw = L(0.8, 0.3, 1),
        filterRoll = L(0.8, 0.3, 1),
        filterTx = L(5, 2, 1),
        filterTy = L(5, 2, 1),
        filterTz = L(5, 2, 1),
        filteredPitch = 0,
        filteredYaw = 0,
        filteredRoll = 0,
        filteredTx = 0,
        filteredTy = 0,
        filteredTz = 0,
        lastReceiveTime = 0,
        lastPingTime = 0,
        lastPacketDt = 0.01,
        packetsReceived = 0,
        parseErrors = 0,
        fps = 0,
        fpsCounter = 0,
        fpsTimer = 0,
        latency = 0,
    }
    local function d(a)
        if not a or #a < 5 then
            return nil
        end
        local p = a:match("\"p\"%s*:%s*([%-%.%deE]+)")
        local l = a:match("\"y\"%s*:%s*([%-%.%deE]+)")
        if not p or not l then
            return nil
        end
        local A = a:match("\"r\"%s*:%s*([%-%.%deE]+)")
        local T = a:match("\"t\"%s*:%s*([%-%.%deE]+)")
        local N = a:match("\"vp\"%s*:%s*([%-%.%deE]+)")
        local G = a:match("\"vy\"%s*:%s*([%-%.%deE]+)")
        local O = a:match("\"vr\"%s*:%s*([%-%.%deE]+)")
        local h = a:match("\"qw\"%s*:%s*([%-%.%deE]+)")
        local o = a:match("\"qx\"%s*:%s*([%-%.%deE]+)")
        local g = a:match("\"qy\"%s*:%s*([%-%.%deE]+)")
        local L = a:match("\"qz\"%s*:%s*([%-%.%deE]+)")
        local C = a:match("\"mx\"%s*:%s*([%-%.%deE]+)")
        local F = a:match("\"my\"%s*:%s*([%-%.%deE]+)")
        local Y = a:match("\"crouch\"%s*:%s*(true)")
        local H = a:match("\"sprint\"%s*:%s*(true)")
        local b = a:match("\"fov\"%s*:%s*([%-%.%deE]+)")
        local j = a:match("\"tx\"%s*:%s*([%-%.%deE]+)")
        local B = a:match("\"ty\"%s*:%s*([%-%.%deE]+)")
        local Q = a:match("\"tz\"%s*:%s*([%-%.%deE]+)")
        local d = a:match("\"6dof\"%s*:%s*(true)")
        return {
            pitch = tonumber(p) or 0,
            yaw = tonumber(l) or 0,
            roll = tonumber(A) or 0,
            velPitch = tonumber(N),
            velYaw = tonumber(G),
            velRoll = tonumber(O),
            qw = tonumber(h),
            qx = tonumber(o),
            qy = tonumber(g),
            qz = tonumber(L),
            moveX = tonumber(C),
            moveY = tonumber(F),
            crouch = Y ~= nil,
            sprint = H ~= nil,
            fov = tonumber(b),
            tx = tonumber(j),
            ty = tonumber(B),
            tz = tonumber(Q),
            is6DOF = d ~= nil,
            timestamp = tonumber(T) or 0,
        }
    end
    local function U(a)
        if not a then
            return nil
        end
        return a:match("\"cmd\"%s*:%s*\"([^\"]+)\"")
    end
    function a.connect(p, l)
        if Q.socket then
            a.disconnect()
        end
        l = l or 9876
        local A = "ws://" .. (p .. (":" .. tostring(l)))
        Q.connecting = true
        Q.statusMessage = "Connecting to " .. (p .. (":" .. (tostring(l) .. "...")))
        ac.log("[PhoneGyro] Connecting to " .. A)
        Q.socket = web.socket(A, {
        }, function(a)
            if not a then
                return
            end
            local p = tostring(a)
            local l = U(p)
            if l then
                return
            end
            local A, T = pcall(d, p)
            if not A or not T then
                Q.parseErrors = Q.parseErrors + 1
                return
            end
            if T.is6DOF and Q.sixDofPktCount < 3 then
                local a = string.sub(p, 1, 250)
                Q.debugLastRawData = a
                ac.log("[PhoneGyro] RAW 6DOF DATA: " .. a)
            end
            local N = os.clock()
            if Q.lastReceiveTime > 0 then
                local a = N - Q.lastReceiveTime
                if a > 0 and a < 0.5 then
                    Q.lastPacketDt = a
                end
            end
            if T.qw and (T.qx and (T.qy and T.qz)) then
                local a = b(T.qw, 1)
                local p = b(T.qx, 0)
                local l = b(T.qy, 0)
                local A = b(T.qz, 0)
                local N = ((a * a + p * p) + l * l) + A * A
                if N > 0.5 and N < 2 then
                    local T = 1 / math.sqrt(N)
                    a = a * T
                    p = p * T
                    l = l * T
                    A = A * T
                    Q.phoneQw = a
                    Q.phoneQx = p
                    Q.phoneQy = l
                    Q.phoneQz = A
                    Q.hasQuaternion = true
                    local G, O, h = Y(a, p, l, A)
                    if H(G) and (H(O) and H(h)) then
                        Q.phonePitch = G
                        Q.phoneYaw = O
                        Q.phoneRoll = h
                    end
                else
                    Q.phonePitch = b(T.pitch, Q.phonePitch)
                    Q.phoneYaw = b(T.yaw, Q.phoneYaw)
                    Q.phoneRoll = b(T.roll, Q.phoneRoll)
                end
            else
                Q.phonePitch = b(T.pitch, Q.phonePitch)
                Q.phoneYaw = b(T.yaw, Q.phoneYaw)
                Q.phoneRoll = b(T.roll, Q.phoneRoll)
            end
            if T.velPitch then
                Q.phoneVelPitch = b(T.velPitch, 0)
                Q.phoneVelYaw = b(T.velYaw, 0)
                Q.phoneVelRoll = b(T.velRoll, 0)
                Q.hasVelocity = true
            end
            if T.moveX or T.moveY then
                Q.moveX = b(T.moveX, 0)
                Q.moveY = b(T.moveY, 0)
                Q.isCrouching = T.crouch or false
                Q.isSprinting = T.sprint or false
                if T.fov and T.fov > 0 then
                    Q.phoneFov = b(T.fov, 0)
                end
                Q.hasMovement = true
            end
            if T.is6DOF then
                Q.sixDofPktCount = Q.sixDofPktCount + 1
                local a = b(T.tx, Q.phoneTx)
                local p = b(T.ty, Q.phoneTy)
                local l = b(T.tz, Q.phoneTz)
                local A = N - Q.last6DOFTime
                if A > 0.005 and (A < 0.2 and Q.last6DOFTime > 0) then
                    Q.vel6DOFTx = (a - Q.phoneTx) / A
                    Q.vel6DOFTy = (p - Q.phoneTy) / A
                    Q.vel6DOFTz = (l - Q.phoneTz) / A
                end
                Q.phoneTx = a
                Q.phoneTy = p
                Q.phoneTz = l
                Q.has6DOF = true
                Q.last6DOFTime = N
                if Q.sixDofPktCount <= 10 then
                    Q.debug6DOF = string.format("pkt#%d tx=%.4f ty=%.4f tz=%.4f", Q.sixDofPktCount, a, p, l)
                    ac.log("[PhoneGyro] 6DOF: " .. Q.debug6DOF)
                end
            end
            if T.timestamp > 0 then
                Q.latency = N * 1000 - T.timestamp
            end
            Q.lastReceiveTime = N
            Q.packetsReceived = Q.packetsReceived + 1
            Q.fpsCounter = Q.fpsCounter + 1
        end, {
            onError = function(a)
                Q.connected = false
                Q.connecting = false
                Q.statusMessage = "Error: " .. tostring(a)
                ac.log("[PhoneGyro] Error: " .. tostring(a))
            end,
            onClose = function(a)
                Q.connected = false
                Q.connecting = false
                Q.statusMessage = "Disconnected" .. (a and ": " .. tostring(a) or "")
                ac.log("[PhoneGyro] Disconnected: " .. tostring(a or "unknown"))
            end,
            encoding = "utf8",
            reconnect = true,
        })
        Q.connected = true
        Q.connecting = false
        Q.statusMessage = "Connected to " .. p
        Q.packetsReceived = 0
        Q.parseErrors = 0
        Q.filteredPitch = 0
        Q.filteredYaw = 0
        Q.filteredRoll = 0
        Q.hasVelocity = false
        Q.hasQuaternion = false
        Q.hasMovement = false
        Q.moveX = 0
        Q.moveY = 0
        Q.isCrouching = false
        Q.isSprinting = false
        Q.phoneFov = 0
        Q.has6DOF = false
        Q.phoneTx = 0
        Q.phoneTy = 0
        Q.phoneTz = 0
        Q.filteredTx = 0
        Q.filteredTy = 0
        Q.filteredTz = 0
        Q.vel6DOFTx = 0
        Q.vel6DOFTy = 0
        Q.vel6DOFTz = 0
        C(Q.filterPitch)
        C(Q.filterYaw)
        C(Q.filterRoll)
        C(Q.filterTx)
        C(Q.filterTy)
        C(Q.filterTz)
        ac.log("[PhoneGyro] WebSocket created for " .. A)
    end
    function a.disconnect()
        if Q.socket then
            ac.log("[PhoneGyro] Disconnecting...")
            Q.socket = nil
        end
        Q.connected = false
        Q.connecting = false
        Q.statusMessage = "Disconnected"
        Q.phonePitch = 0
        Q.phoneYaw = 0
        Q.phoneRoll = 0
        Q.phoneQw = 1
        Q.phoneQx = 0
        Q.phoneQy = 0
        Q.phoneQz = 0
        Q.phoneVelPitch = 0
        Q.phoneVelYaw = 0
        Q.phoneVelRoll = 0
        Q.filteredPitch = 0
        Q.filteredYaw = 0
        Q.filteredRoll = 0
        Q.hasVelocity = false
        Q.hasQuaternion = false
        Q.hasMovement = false
        Q.moveX = 0
        Q.moveY = 0
        Q.isCrouching = false
        Q.isSprinting = false
        Q.phoneFov = 0
        Q.has6DOF = false
        Q.phoneTx = 0
        Q.phoneTy = 0
        Q.phoneTz = 0
        Q.filteredTx = 0
        Q.filteredTy = 0
        Q.filteredTz = 0
        Q.vel6DOFTx = 0
        Q.vel6DOFTy = 0
        Q.vel6DOFTz = 0
    end
    function a.calibrate()
        if Q.socket then
            Q.socket("{\"cmd\":\"calibrate\"}")
            Q.filteredPitch = 0
            Q.filteredYaw = 0
            Q.filteredRoll = 0
            Q.filteredTx = 0
            Q.filteredTy = 0
            Q.filteredTz = 0
            Q.vel6DOFTx = 0
            Q.vel6DOFTy = 0
            Q.vel6DOFTz = 0
            C(Q.filterPitch)
            C(Q.filterYaw)
            C(Q.filterRoll)
            C(Q.filterTx)
            C(Q.filterTy)
            C(Q.filterTz)
            ac.log("[PhoneGyro] Sent calibrate command")
        end
    end
    function a.ping()
        if Q.socket then
            Q.socket("{\"cmd\":\"ping\"}")
        end
    end
    function a.update(a, l)
        if not Q.connected then
            Q.filteredPitch = 0
            Q.filteredYaw = 0
            Q.filteredRoll = 0
            return B
        end
        Q.fpsTimer = Q.fpsTimer + a
        if Q.fpsTimer >= 1 then
            Q.fps = Q.fpsCounter
            Q.fpsCounter = 0
            Q.fpsTimer = 0
        end
        local N = os.clock()
        if N - Q.lastPingTime > 5 then
            Q.lastPingTime = N
            if Q.socket then
                Q.socket("{\"cmd\":\"ping\"}")
            end
        end
        if Q.packetsReceived > 0 and N - Q.lastReceiveTime > 2 then
            Q.statusMessage = "No data (phone sleeping?)"
        end
        local G = l.phoneGyroSensitivity or 1
        local O = Q.phonePitch
        local h = Q.phoneYaw
        local o = Q.phoneRoll
        if Q.hasVelocity and Q.lastReceiveTime > 0 then
            local a = N - Q.lastReceiveTime
            local p = A(0, T(a, 0.02))
            if p > 0.002 then
                O = O + Q.phoneVelPitch * p
                h = h + Q.phoneVelYaw * p
                o = o + Q.phoneVelRoll * p
            end
        end
        Q.rawPitch = O
        Q.rawYaw = h
        Q.rawRoll = o
        local g = O * G
        local L = h * G
        local C = (o * G) * 0.3
        if l.phoneGyroInvertPitch then
            g = -g
        end
        if l.phoneGyroInvertYaw then
            L = -L
        end
        local Y = l.phoneGyroDeadzone or 0.3
        local function b(a, l)
            local A = p(a)
            if A < l then
                return 0
            end
            if a > 0 then
                return a - l
            else
                return a + l
            end
        end
        g = b(g, Y)
        L = b(L, Y)
        C = b(C, Y * 0.5)
        if not H(g) then
            g = 0
        end
        if not H(L) then
            L = 0
        end
        if not H(C) then
            C = 0
        end
        local d = Q.lastPacketDt
        if d <= 0 then
            d = 0.01
        end
        local U = l.phoneGyroSmoothing or 0.4
        local z = 0.5 + (1 - U) * 7.5
        local y = 0.25
        Q.filterPitch.minCutoff = z
        Q.filterPitch.beta = y
        Q.filterYaw.minCutoff = z
        Q.filterYaw.beta = y
        Q.filterRoll.minCutoff = z
        Q.filterRoll.beta = y
        Q.filteredPitch = F(Q.filterPitch, g, d)
        Q.filteredYaw = F(Q.filterYaw, L, d)
        Q.filteredRoll = F(Q.filterRoll, C, d)
        if not H(Q.filteredPitch) then
            Q.filteredPitch = 0
        end
        if not H(Q.filteredYaw) then
            Q.filteredYaw = 0
        end
        if not H(Q.filteredRoll) then
            Q.filteredRoll = 0
        end
        if Q.has6DOF then
            local A = N - Q.last6DOFTime
            if A < 1 then
                local p = T(A, 0.05)
                local N = Q.phoneTx + Q.vel6DOFTx * p
                local G = Q.phoneTy + Q.vel6DOFTy * p
                local O = Q.phoneTz + Q.vel6DOFTz * p
                local h = a
                if h <= 0 then
                    h = 0.016666666666667
                end
                local o = l.phoneGyro6DOFSmoothing or 0.35
                local g = 0.5 + (1 - o) * 7.5
                local L = 0.3 + (1 - o) * 2.7
                Q.filterTx.minCutoff = g
                Q.filterTx.beta = L
                Q.filterTy.minCutoff = g
                Q.filterTy.beta = L
                Q.filterTz.minCutoff = g
                Q.filterTz.beta = L
                Q.filteredTx = F(Q.filterTx, N, h)
                Q.filteredTy = F(Q.filterTy, G, h)
                Q.filteredTz = F(Q.filterTz, O, h)
            else
                Q.vel6DOFTx = 0
                Q.vel6DOFTy = 0
                Q.vel6DOFTz = 0
                Q.filteredTx = Q.filteredTx * 0.95
                Q.filteredTy = Q.filteredTy * 0.95
                Q.filteredTz = Q.filteredTz * 0.95
                if p(Q.filteredTx) < 0.001 and (p(Q.filteredTy) < 0.001 and p(Q.filteredTz) < 0.001) then
                    Q.filteredTx = 0
                    Q.filteredTy = 0
                    Q.filteredTz = 0
                    Q.has6DOF = false
                end
            end
            if not H(Q.filteredTx) then
                Q.filteredTx = 0
            end
            if not H(Q.filteredTy) then
                Q.filteredTy = 0
            end
            if not H(Q.filteredTz) then
                Q.filteredTz = 0
            end
        end
        j.x = Q.filteredPitch
        j.y = Q.filteredYaw
        j.z = Q.filteredRoll
        return j
    end
    function a.isConnected()
        return Q.connected and Q.packetsReceived > 0
    end
    function a.isConnecting()
        return Q.connecting
    end
    function a.getStatus()
        return Q.statusMessage
    end
    function a.getOrientation()
        return Q.phonePitch, Q.phoneYaw, Q.phoneRoll
    end
    function a.getRawOrientation()
        return Q.rawPitch, Q.rawYaw, Q.rawRoll
    end
    function a.getSmoothedOrientation()
        return Q.filteredPitch, Q.filteredYaw, Q.filteredRoll
    end
    function a.getFPS()
        return Q.fps
    end
    function a.getLatency()
        return Q.latency
    end
    function a.getPacketsReceived()
        return Q.packetsReceived
    end
    function a.getParseErrors()
        return Q.parseErrors
    end
    function a.hasVelocityData()
        return Q.hasVelocity
    end
    function a.hasQuaternionData()
        return Q.hasQuaternion
    end
    function a.getProtocolVersion()
        if Q.has6DOF then
            return "v5 (6DOF)"
        elseif Q.hasMovement then
            return "v4 (quat+controls)"
        elseif Q.hasQuaternion then
            return "v3 (quaternion)"
        elseif Q.hasVelocity then
            return "v2 (velocity)"
        else
            return "v1 (basic)"
        end
    end
    function a.hasMovementData()
        return Q.hasMovement
    end
    function a.getMoveInput()
        return Q.moveX, Q.moveY
    end
    function a.isCrouching()
        return Q.isCrouching
    end
    function a.isSprinting()
        return Q.isSprinting
    end
    function a.getPhoneFov()
        return Q.phoneFov
    end
    function a.has6DOFData()
        return Q.has6DOF
    end
    function a.getTranslation()
        return Q.filteredTx, Q.filteredTy, Q.filteredTz
    end
    function a.getRawTranslation()
        return Q.phoneTx, Q.phoneTy, Q.phoneTz
    end
    function a.getDebug6DOF()
        return Q.debug6DOF, Q.sixDofPktCount
    end
    function a.getDiagnostics()
        return {
            connected = Q.connected,
            packets = Q.packetsReceived,
            errors = Q.parseErrors,
            fps = Q.fps,
            latency = Q.latency,
            protocol = a.getProtocolVersion(),
            hasQuat = Q.hasQuaternion,
            hasVel = Q.hasVelocity,
            hasMov = Q.hasMovement,
            has6DOF = Q.has6DOF,
            qw = Q.phoneQw,
            rawPitch = Q.rawPitch,
            rawYaw = Q.rawYaw,
            filtPitch = Q.filteredPitch,
            filtYaw = Q.filteredYaw,
            filtTx = Q.filteredTx,
            filtTy = Q.filteredTy,
            filtTz = Q.filteredTz,
            pktDt = Q.lastPacketDt,
        }
    end
    return a
end)(...)