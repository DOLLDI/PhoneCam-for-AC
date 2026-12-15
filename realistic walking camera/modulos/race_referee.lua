return (function(...)
    local Q = {
    }
    local l = false
    Q.State = {
        IDLE = "IDLE",
        PENDING = "PENDING",
        REFEREE_ACTIVE = "REFEREE_ACTIVE",
        COUNTDOWN = "COUNTDOWN",
        RACE_ON = "RACE_ON",
    }
    local S = {
        current = Q.State.IDLE,
        challengerName = nil,
        challengedName = nil,
        challengedCarIndex = -1,
        pendingSince = 0,
        countdownStage = 0,
        animActive = false,
        animStartTime = 0,
        animFile = nil,
        resultMessage = "",
        lastDebug = "",
    }
    local A = {
        enabled = true,
        refereeKey = nil,
        pendingTimeout = 15,
        startAnimFile = nil,
        startAnimDuration = 2,
        autoAcceptOnSignal = true,
    }
    local M = ac.OnlineEvent({
        ac.StructItem.key("RWC_RaceSignal_v1"),
        signal = ac.StructItem.byte(),
    }, function(M, I)
        if not A.enabled then
            return
        end
        if M == nil then
            return
        end
        if M.index == 0 then
            return
        end
        if I.signal == 1 then
            if S.current == Q.State.PENDING and A.autoAcceptOnSignal then
                local Q = ac.getCar(0)
                local A = Q and Q.driverName or ""
                if A == S.challengedName then
                    if l then
                        ac.log("[RaceReferee] Received referee signal - sending /accept")
                    end
                    ac.sendChatMessage("/accept")
                end
            end
            S.animActive = true
            S.animStartTime = os.clock()
            if l then
                ac.log("[RaceReferee] Start signal received from player " .. M.index)
            end
        end
    end)
    ac.onChatMessage(function(M, I)
        if not A.enabled then
            return
        end
        if not M then
            return
        end
        local z, P = M:match("^(.+) has challenged (.+) to a race%.")
        if z and P then
            S.current = Q.State.PENDING
            S.challengerName = z
            S.challengedName = P
            S.pendingSince = os.clock()
            S.countdownStage = 0
            if l then
                ac.log(string.format("[RaceReferee] Challenge detected: %s -> %s", z, P))
            end
            return
        end
        local t = M:match("^(.+) has challenged you to a race%.")
        if t then
            S.current = Q.State.PENDING
            S.challengerName = t
            local A = ac.getCar(0)
            S.challengedName = A and A.driverName or ""
            S.pendingSince = os.clock()
            S.countdownStage = 0
            if l then
                ac.log(string.format("[RaceReferee] I was challenged by %s", t))
            end
            return
        end
        local F = M:match("^You have challenged (.+) to a race%.")
        if F then
            S.current = Q.State.PENDING
            local A = ac.getCar(0)
            S.challengerName = A and A.driverName or ""
            S.challengedName = F
            S.pendingSince = os.clock()
            S.countdownStage = 0
            if l then
                ac.log(string.format("[RaceReferee] I challenged %s", F))
            end
            return
        end
        if M == "Ready..." then
            S.countdownStage = 1
            S.current = Q.State.COUNTDOWN
            if l then
                ac.log("[RaceReferee] Ready...")
            end
        elseif M == "Set..." then
            S.countdownStage = 2
            S.current = Q.State.COUNTDOWN
            if l then
                ac.log("[RaceReferee] Set...")
            end
        elseif M == "Go!" then
            S.countdownStage = 3
            S.current = Q.State.RACE_ON
            S.animActive = true
            S.animStartTime = os.clock()
            if l then
                ac.log("[RaceReferee] GO! Race start animation triggered")
            end
        elseif M == "Race request has timed out." then
            S.current = Q.State.IDLE
            S.challengerName = nil
            S.challengedName = nil
            S.countdownStage = 0
            if l then
                ac.log("[RaceReferee] Challenge expired - IDLE")
            end
        else
            local A, I = M:match("^(.+) just beat (.+) in a race%.$")
            if A and I then
                S.resultMessage = A .. " won!"
                S.current = Q.State.IDLE
                S.challengerName = nil
                S.challengedName = nil
                S.countdownStage = 0
                if l then
                    ac.log(string.format("[RaceReferee] Result: %s beat %s", A, I))
                end
            end
        end
    end)
    function Q.sendStartSignal()
        if not A.enabled then
            return false
        end
        if S.current ~= Q.State.PENDING and S.current ~= Q.State.REFEREE_ACTIVE then
            if l then
                ac.log("[RaceReferee] Signal ignored - no pending race (state: " .. (S.current .. ")"))
            end
            return false
        end
        if l then
            ac.log("[RaceReferee] Referee gave start signal!")
        end
        S.animActive = true
        S.animStartTime = os.clock()
        M({
            signal = 1,
        })
        return true
    end
    function Q.isStartAnimActive()
        if not S.animActive then
            return false
        end
        local Q = os.clock() - S.animStartTime
        if Q > A.startAnimDuration then
            S.animActive = false
            return false
        end
        return true
    end
    function Q.getStartAnimProgress()
        if not S.animActive then
            return 0
        end
        local Q = os.clock() - S.animStartTime
        return math.min(1, Q / A.startAnimDuration)
    end
    function Q.getState()
        return S.current
    end
    function Q.getChallengers()
        return S.challengerName, S.challengedName
    end
    function Q.getCountdownStage()
        return S.countdownStage
    end
    function Q.getResultMessage()
        return S.resultMessage
    end
    function Q.update(M)
        if not A.enabled then
            return
        end
        if S.current == Q.State.PENDING or S.current == Q.State.REFEREE_ACTIVE then
            local M = os.clock() - S.pendingSince
            if M > A.pendingTimeout then
                if l then
                    ac.log("[RaceReferee] Pending challenge expired by local timeout")
                end
                S.current = Q.State.IDLE
                S.challengerName = nil
                S.challengedName = nil
            end
        end
    end
    function Q.setEnabled(Q)
        A.enabled = Q
    end
    function Q.isEnabled()
        return A.enabled
    end
    function Q.setStartAnimFile(Q)
        A.startAnimFile = Q
    end
    function Q.getStartAnimFile()
        return A.startAnimFile
    end
    function Q.setAutoAccept(Q)
        A.autoAcceptOnSignal = Q
    end
    function Q.getAutoAccept()
        return A.autoAcceptOnSignal
    end
    function Q.setAnimDuration(Q)
        A.startAnimDuration = math.max(0.5, math.min(5, Q))
    end
    function Q.getAnimDuration()
        return A.startAnimDuration
    end
    function Q.loadConfig(Q)
        if not Q then
            return
        end
        if Q.referee_enabled ~= nil then
            A.enabled = Q.referee_enabled
        end
        if Q.referee_autoAccept ~= nil then
            A.autoAcceptOnSignal = Q.referee_autoAccept
        end
        if Q.referee_animDuration then
            A.startAnimDuration = Q.referee_animDuration
        end
        if Q.referee_animFile then
            A.startAnimFile = Q.referee_animFile
        end
    end
    function Q.getFullConfig()
        return {
            referee_enabled = A.enabled,
            referee_autoAccept = A.autoAcceptOnSignal,
            referee_animDuration = A.startAnimDuration,
            referee_animFile = A.startAnimFile,
        }
    end
    function Q.debugForceStartAnim()
        S.animActive = true
        S.animStartTime = os.clock()
        if l then
            ac.log("[RaceReferee] DEBUG: animation forced")
        end
    end
    function Q.getDebugInfo()
        return {
            state = S.current,
            challenger = S.challengerName or "?",
            challenged = S.challengedName or "?",
            countdown = S.countdownStage,
            animActive = S.animActive,
            animProgress = Q.getStartAnimProgress(),
        }
    end
    return Q
end)(...)