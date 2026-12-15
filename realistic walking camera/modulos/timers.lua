return (function(...)
    local w = {
        intervals = {
        },
        breathingAccumulator = 0,
        walkAccumulator = 0,
        lastUpdateTime = 0,
        deltaTime = 0,
    }
    function w.createBreathingTimer(g, h)
        if w.intervals.breathing then
            clearInterval(w.intervals.breathing)
        end
        local N = 1 / (g * 60)
        w.intervals.breathing = setInterval(function()
            if h then
                h(N)
            end
        end, N, "WalkingCam_Breathing")
    end
    function w.createWalkTimer(g, h)
        if w.intervals.walking then
            clearInterval(w.intervals.walking)
        end
        local N = 1 / g
        w.intervals.walking = setInterval(function()
            if h then
                h(N)
            end
        end, N, "WalkingCam_Walking")
    end
    function w.clearAll()
        for w, g in pairs(w.intervals) do
            clearInterval(g)
        end
        w.intervals = {
        }
        w.breathingAccumulator = 0
        w.walkAccumulator = 0
    end
    function w.updateDeltaTime()
        local g = os.clock()
        if w.lastUpdateTime == 0 then
            w.lastUpdateTime = g
            w.deltaTime = 0
        else
            w.deltaTime = g - w.lastUpdateTime
            w.lastUpdateTime = g
        end
        return w.deltaTime
    end
    function w.updateAccumulator(w, g, h, N)
        w = w + g * h
        local j = math.floor(w)
        if j > 0 and N then
            N(j)
            w = w - j
        end
        return w
    end
    return w
end)(...)