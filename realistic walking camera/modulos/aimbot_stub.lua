return (function(...)
    local j = {
    }
    function j.isEnabled()
        return false
    end
    function j.setEnabled(j)
    end
    function j.isAiming()
        return false
    end
    function j.isLocked()
        return false
    end
    function j.isHitting()
        return false
    end
    function j.isHittingCar()
        return false
    end
    function j.isCarTrackingLocked()
        return false
    end
    function j.isNaturalTrackingLocked()
        return false
    end
    function j.isAnyCarTracking()
        return false
    end
    function j.getTrackedCarIndex()
        return nil
    end
    function j.getCurrentDistance()
        return 0
    end
    function j.getHitCarPart()
        return nil
    end
    function j.getHitDescription()
        return ""
    end
    function j.getLockStatusDescription()
        return "Disabled"
    end
    function j.getShowDistance()
        return false
    end
    function j.setShowDistance(j)
    end
    function j.getShowHitInfo()
        return false
    end
    function j.setShowHitInfo(j)
    end
    function j.getMaxRaycastDistance()
        return 500
    end
    function j.setMaxRaycastDistance(j)
    end
    function j.getFallbackDistance()
        return 20
    end
    function j.setFallbackDistance(j)
    end
    function j.getCarDetectionRadius()
        return 100
    end
    function j.setCarDetectionRadius(j)
    end
    function j.getCarTrackingPredictionEnabled()
        return false
    end
    function j.setCarTrackingPredictionEnabled(j)
    end
    function j.getCarTrackingPredictionAmount()
        return 0
    end
    function j.setCarTrackingPredictionAmount(j)
    end
    function j.getPrecisionMode()
        return false
    end
    function j.setPrecisionMode(j)
    end
    function j.getPrecisionMultiplier()
        return 1
    end
    function j.setPrecisionMultiplier(j)
    end
    function j.getHumanizerAmount()
        return 0
    end
    function j.setHumanizerAmount(j)
    end
    function j.getNaturalTrackingEnabled()
        return false
    end
    function j.setNaturalTrackingEnabled(j)
    end
    function j.getNaturalTrackingToggleMode()
        return false
    end
    function j.setNaturalTrackingToggleMode(j)
    end
    function j.getNaturalTrackingDifficultyMultiplier()
        return 1
    end
    function j.setNaturalTrackingDifficultyMultiplier(j)
    end
    function j.update(j)
    end
    function j.updateRangefinder(j, P, I)
    end
    function j.startAiming()
    end
    function j.lockPoint(j, P, I)
    end
    function j.lockNaturalTracking(j, P)
    end
    function j.unlock()
    end
    function j.disable()
    end
    function j.getTargetRotation(j, P)
        return nil
    end
    function j.setMovementState(j, P)
    end
    return j
end)(...)