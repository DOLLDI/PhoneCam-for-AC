return (function(...)
    local o = {
    }
    function o.getKeyframeCount()
        return 0
    end
    function o.isPlaying()
        return false
    end
    function o.getProgress()
        return 0
    end
    function o.getModeString()
        return "Disabled"
    end
    function o.isShowingDebug()
        return false
    end
    function o.setShowDebug(o)
    end
    function o.addKeyframe(o, Y, r, z)
    end
    function o.removeLastKeyframe()
        return false
    end
    function o.clearTrack()
    end
    function o.getSelectedKeyframe()
        return nil
    end
    function o.getKeyframe(o)
        return nil
    end
    function o.selectKeyframe(o)
    end
    function o.togglePlayPause()
    end
    function o.stop()
    end
    function o.setProgress(o)
    end
    function o.getDuration()
        return 10
    end
    function o.setDuration(o)
    end
    function o.getSpeed()
        return 1
    end
    function o.setSpeed(o)
    end
    function o.getPlaybackMode()
        return 1
    end
    function o.setPlaybackMode(o)
    end
    function o.getInterpolation()
        return 2
    end
    function o.setInterpolation(o)
    end
    function o.isTrackingEnabled()
        return false
    end
    function o.setTrackingEnabled(o)
    end
    function o.update(o)
        return nil
    end
    function o.render3D()
    end
    return o
end)(...)