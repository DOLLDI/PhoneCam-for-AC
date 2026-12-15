return (function(...)
    local x = {
    }
    local m = false
    local S = (ac.getFolder(ac.FolderID.ACApps)):gsub("/", "\\") .. "\\lua\\Realistic Walking Camera"
    local z = S .. "\\presets"
    x.PRESETS_PATH = z
    x.defaultValues = {
    }
    x.exportPresetName = ""
    x.showExportDialog = false
    x.showImportDialog = false
    x.importPresetFiles = {
    }
    x.storage = nil
    function x.initStorage()
        x.storage = ac.storage({
            moveSpeed = 0.77,
            runSpeedMultiplier = 6,
            crouchSpeedMultiplier = 0.5,
            crouchHeightReduction = 0.5,
            deepCrouchHeight = 0.5,
            deepCrouchMaxSpeed = 0.08,
            mouseSensitivity = 0.106,
            smoothing = 0.95,
            cameraEyeHeight = 1.7,
            eyeAdjustRate = 0.6,
            acceleration = 3,
            deceleration = 4,
            runAcceleration = 2.5,
            crouchAcceleration = 1.5,
            momentum = 0.75,
            momentumDecay = 0.65,
            directionChangeSmoothing = 0.5,
            minResidualSpeed = 0.02,
            residualDecay = 0.75,
            runToWalkTransition = 0.6,
            walkToStopTransition = 0.7,
            runStopInertia = 1.5,
            inputSmoothing = 0.5,
            movementCommitment = 0.35,
            triggerSmoothness = 0.6,
            walkCycleFrequency = 0.5,
            headBobAmount = 0.05,
            headSwayAmount = 0.03,
            rotationShake = 0.02,
            stepBounceAmount = 1,
            fatigueRate = 0.15,
            fatigueRecovery = 0.3,
            fatigueShakeMultiplier = 2.5,
            stepShakeIntensity = 0.8,
            stepShakeVertical = 0.04,
            stepShakeHorizontal = 0.02,
            stepShakeRotation = 1.5,
            stepShakeDecay = 8,
            angleShakeIntensity = 0.6,
            pitchShakeMultiplier = 1.2,
            runningPitchAmount = 8,
            runningPitchSpeed = 3,
            runningPitchRecovery = 2.5,
            runningPitchEaseIn = 2,
            runningPitchEaseOut = 2.2,
            zoomSpeed = 100,
            gamepadZoomSpeed = 15,
            stabilizationStrength = 0.3,
            enableFOVChange = true,
            naturalPitchAmount = 1.3,
            naturalYawAmount = 0.9,
            naturalRollAmount = 0.4,
            swayFrequencyMultiplier = 1,
            swayOctaves = 3,
            swayPersistence = 0.5,
            runEffectsThreshold = 0.5,
            swayLookMultiplier = 0.5,
            swayLookThreshold = 5,
            swayLookDecay = 3,
            breathingEnabled = true,
            breathingFrequency = 0.8,
            breathingAmount = 2,
            breathingPitchAmount = 2,
            breathingYawAmount = 0.5,
            breathingRollAmount = 1.5,
            breathingVerticalAmount = 0.03,
            breathingLateralAmount = 0.02,
            breathingOctaves = 4,
            breathingPersistence = 0.6,
            crouchBreathingMultiplier = 1.3,
            gimbalEnabled = false,
            gimbalModeIndex = 2,
            gimbalMotorSpeed = 3,
            gimbalDeadzoneAngle = 3,
            gimbalHorizonLock = true,
            gimbalPanSmoothing = 0.5,
            gimbalTiltSmoothing = 0.5,
            gimbalPanLimit = 120,
            gimbalTiltLimit = 45,
            gimbalStabilizeHeight = true,
            gimbalHeightSmoothness = 6,
            gimbalHeightDamping = 0.88,
            gimbalFloatAmount = 0.02,
            gimbalFloatSpeed = 0.8,
            gimbalHeightReduction = 0.08,
            gimbalTrickSpeed = 2,
            gimbalInceptionSpeed = 45,
            gimbalArcPanSpeed = 25,
            gimbalArcTiltSpeed = 20,
            gimbalArcRollSpeed = 30,
            gimbalArcOrbitSpeed = 15,
            gimbalArcOrbitRadius = 0.5,
            gimbalArcDollySpeed = 0.5,
            gimbalArcCraneSpeed = 0.3,
            gimbalArcAcceleration = 30,
            gimbalArcDeceleration = 45,
            lookUpLimit = 85,
            lookDownLimit = 85,
            useGamepad = false,
            gamepadIndex = 0,
            gamepadMoveSensitivity = 1,
            gamepadLookSensitivity = 6,
            gamepadDeadzone = 0.05,
            gyroEnabled = false,
            gyroSensitivity = 1,
            gyroInvertPitch = false,
            gyroInvertYaw = false,
            gyroDeadzone = 0.02,
            gyroSmoothing = 0.7,
            xButtonRollEnabled = true,
            xButtonRollSpeed = 90,
            xButtonRollSmooth = 5,
            xButtonRollInvert = false,
            xButtonRollApply = true,
            allowZoomWithRoll = false,
            enableAngleShake = false,
            enableRunningPitch = false,
            enableStabilization = false,
            discreteZoomSteps = 1,
            discreteZoomSpeed = 0.15,
            discreteZoom_0_5x_FOV = 70,
            discreteZoom_1_0x_FOV = 45,
            discreteZoom_1_5x_FOV = 30,
            discreteZoom_2_0x_FOV = 20,
            fovMin = 0.5,
            fovMax = 110,
            aimbotEnabled = false,
            aimbotMaxRaycastDistance = 500,
            aimbotFallbackDistance = 10,
            aimbotCarDetectionRadius = 8,
            aimbotCarTrackingPredictionEnabled = true,
            aimbotCarTrackingPredictionAmount = 0.08,
            aimbotShowDistance = true,
            aimbotShowHitInfo = true,
            aimbotPrecisionMode = true,
            aimbotPrecisionMultiplier = 0.3,
            aimbotHumanizerAmount = 0.5,
            aimbotNaturalTrackingEnabled = false,
            aimbotNaturalTrackingToggleMode = false,
            aimbotNaturalTrackingDifficultyMultiplier = 1.5,
            aimbotHideCrosshair = false,
            fatigueEnabled = false,
            fatigueMaxSpeedReduction = 0.5,
            fatigueSprintPenalty = 0.7,
            fatigueWobbleAmount = 0.3,
            exitOffsetX = -1.5,
            flashlightEnabled = false,
            flashlightBrightness = 15,
            flashlightSpot = 55,
            flashlightSharpness = 0.85,
            flashlightRange = 25,
            flashlightHeightOffset = 0,
            flashlightDepthOffset = 0.15,
            flashlightLateralOffset = 0,
            flashlightEnableShadows = true,
            flashlightShowInReflections = true,
            flashlightWalkSwayEnabled = true,
            flashlightWalkSwayAmount = 0.08,
            flashlightWalkSwaySpeed = 1,
            flashlightWalkSwayPitchAmount = 3,
            flashlightWalkSwayYawAmount = 4,
            flashlightIdleSwayEnabled = true,
            flashlightIdleSwayAmount = 0.015,
            flashlightIdleSwaySpeed = 0.3,
            flashlightIdleSwayPitchAmount = 0.8,
            flashlightIdleSwayYawAmount = 0.5,
            flashlightTransitionSpeed = 3,
            flashlightCameraSwayEnabled = true,
            flashlightCameraSwayAmount = 0.15,
            flashlightCameraSwayRecovery = 3,
            flashlightTremorEnabled = true,
            flashlightTremorAmount = 0.02,
            flashlightTremorSpeed = 8,
            flashlightTremorRunMultiplier = 2.5,
            flashlightTremorDirectionAmount = 1.5,
            flashlightRunningTiltEnabled = true,
            flashlightRunningTiltAmount = 15,
            flashlightRunningTiltSpeed = 8,
            flashlightStrobeEnabled = false,
            flashlightStrobeFrequency = 10,
            flashlightStrobeDutyCycle = 0.5,
            flashlightStrobeRandomness = 0,
            flashlightStrobeMinBrightness = 0,
            trackingEnabled = false,
            trackingHeightOffset = 0.6,
            trackingShakeAbsorption = 0.3,
            trackingReactionDelay = 0.08,
            trackingAcquisitionTime = 0.5,
            trackingSpeed = 4,
            trackingRotationSmoothing = 0.92,
            trackingOvershootAmount = 0.15,
            trackingOvershootRecovery = 3,
            trackingMicroCorrectionAmount = 0.3,
            trackingMicroCorrectionSpeed = 2.5,
            trackingPredictionStrength = 0.3,
            trackingPredictionError = 0.2,
            trackingDriftAmount = 0.1,
            trackingDriftSpeed = 0.3,
            trackingRandomness = 0.5,
            trackingRollAmount = 2,
            trackingRollSpeed = 3,
            trackingRollRecovery = 2,
            trackingRollRandomness = 0.3,
            carControlHideOwnDriver = true,
            carControlHideOtherDrivers = false,
            carControlApplyHandbrake = true,
            carControlHandbrakeStrength = 1,
            carControlBlockGameInputs = false,
            carControlEnterDistance = 3,
            carControlGamepadIndex = 0,
            gameModeOnlineAllowed = false,
            gameModeOnlineMaxRadius = 50,
            gameModeMaxExitSpeedKmh = 5,
            gameModeInputTransitionTime = 0.3,
            mouseEffectsEnabled = true,
            mouseSmoothingEnabled = true,
            mouseSmoothingAmount = 0.25,
            mouseSmoothingResponsive = true,
            mouseTiltEnabled = true,
            mouseTiltAmount = 1.5,
            mouseTiltThreshold = 20,
            mouseTiltSpeed = 5,
            mouseTiltRecovery = 3,
            mouseIntentionFilterEnabled = true,
            mouseIntentionStrength = 0.5,
            mouseIntentionWindow = 8,
            mouseIntentionThreshold = 2,
            mouseIntentionPerpFilter = 0.6,
            handheldShakeEnabled = true,
            handheldShakeAmount = 0.002,
            fastFactor = 1.35,
            fov = 70,
            dofEnabled = false,
            dofMode = 1,
            dofIntensity = 0.7,
            dofFocusSpeed = 5,
            dofManualDistance = 10,
            dofLockKey = 76,
            dofMinDistance = 0.5,
            dofMaxDistance = 500,
            dofShowDistance = true,
            dofTrackedCar = 0,
            dofHuntingPrevention = true,
            dofHuntingThreshold = 0.3,
            dofHuntingStableTime = 0.15,
            dofRaycastFrequency = 30,
            avatar_useKN5Model = true,
            avatar_selectedModelIdx = 0,
            avatar_modelYOffset = 0.45,
            avatar_useAnimation = true,
            avatar_animateBones = false,
            avatar_animSpeed = 1,
            avatar_walkSpeedThreshold = 0.5,
            avatar_runSpeedThreshold = 5,
            avatar_useRaycastGround = true,
            avatar_emoteSpeed = 0.3,
            stickman_enabled = true,
            stickman_showTestStickman = false,
            stickman_showRemotePlayers = true,
            stickman_disableInCar = true,
            stickman_syncRate = 0.001,
            stickman_thirdPersonMode = false,
            stickman_thirdPersonDistance = 3,
            stickman_thirdPersonHeight = 1.8,
            stickman_thirdPersonSmoothing = 8,
            stickman_useAdvancedAnimation = false,
            stickman_hideInReplay = true,
            handInstabilityEnabled = false,
            handInstabilityAmount = 0.5,
            mouseInertiaEnabled = true,
            mouseInertiaMass = 0.35,
            mouseInertiaDamping = 4,
            mouseInertiaOvershoot = 0.15,
            microDriftEnabled = true,
            microDriftAmount = 0.12,
            microDriftSpeed = 0.3,
            gripAdjustEnabled = true,
            gripAdjustFrequency = 0.15,
            gripAdjustAmount = 0.2,
            motionTremorEnabled = true,
            motionTremorGain = 0.4,
            motionTremorDecay = 2.5,
            motionTremorAmount = 0.3,
            headbobInteractionEnabled = true,
            headbobInteractionAmount = 0.3,
        })
    end
    function x.initDefaultValues()
        x.defaultValues = {
            moveSpeed = 0.77,
            runSpeedMultiplier = 6,
            crouchSpeedMultiplier = 0.5,
            crouchHeightReduction = 0.5,
            deepCrouchHeight = 0.5,
            deepCrouchMaxSpeed = 0.08,
            mouseSensitivity = 0.106,
            smoothing = 0.95,
            cameraEyeHeight = 1.7,
            eyeAdjustRate = 0.6,
            acceleration = 3,
            deceleration = 4,
            runAcceleration = 2.5,
            crouchAcceleration = 1.5,
            momentum = 0.75,
            momentumDecay = 0.65,
            directionChangeSmoothing = 0.5,
            minResidualSpeed = 0.02,
            residualDecay = 0.75,
            runToWalkTransition = 0.6,
            walkToStopTransition = 0.7,
            inputSmoothing = 0.5,
            movementCommitment = 0.35,
            triggerSmoothness = 0.6,
            walkCycleFrequency = 0.5,
            headBobAmount = 0.05,
            headSwayAmount = 0.03,
            rotationShake = 0.02,
            stepBounceAmount = 1,
            fatigueRate = 0.15,
            fatigueRecovery = 0.3,
            fatigueShakeMultiplier = 2.5,
            stepShakeHorizontal = 0.02,
            stepShakeRotation = 1.5,
            stepShakeDecay = 8,
            enableAngleShake = false,
            angleShakeIntensity = 0.6,
            pitchShakeMultiplier = 1.2,
            enableRunningPitch = false,
            runningPitchAmount = 8,
            runningPitchSpeed = 3,
            runningPitchRecovery = 2.5,
            runningPitchEaseIn = 2,
            runningPitchEaseOut = 2.2,
            zoomSpeed = 8.5,
            discreteZoomSpeed = 0.15,
            discreteZoomSteps = 1,
            discreteZoom_0_5x_FOV = 70,
            discreteZoom_1_0x_FOV = 45,
            discreteZoom_1_5x_FOV = 30,
            discreteZoom_2_0x_FOV = 20,
            fovMin = 0.5,
            fovMax = 110,
            enableStabilization = false,
            stabilizationStrength = 0.3,
            enableFOVChange = true,
            naturalPitchAmount = 1.3,
            naturalYawAmount = 0.9,
            naturalRollAmount = 0.4,
            swayFrequencyMultiplier = 1,
            swayOctaves = 3,
            swayPersistence = 0.5,
            runEffectsThreshold = 0.5,
            swayLookMultiplier = 0.5,
            swayLookThreshold = 5,
            swayLookDecay = 3,
            breathingEnabled = true,
            breathingFrequency = 0.8,
            breathingAmount = 2,
            breathingPitchAmount = 2,
            breathingYawAmount = 0.5,
            breathingRollAmount = 1.5,
            breathingVerticalAmount = 0.03,
            breathingLateralAmount = 0.02,
            breathingOctaves = 4,
            breathingPersistence = 0.6,
            crouchBreathingMultiplier = 1.3,
            gimbalEnabled = false,
            gimbalModeIndex = 2,
            gimbalMotorSpeed = 3,
            gimbalDeadzoneAngle = 3,
            gimbalHorizonLock = true,
            gimbalPanSmoothing = 0.5,
            gimbalTiltSmoothing = 0.5,
            gimbalPanLimit = 120,
            gimbalTiltLimit = 45,
            gimbalStabilizeHeight = true,
            gimbalHeightSmoothness = 6,
            gimbalHeightDamping = 0.88,
            gimbalFloatAmount = 0.02,
            gimbalFloatSpeed = 0.8,
            gimbalHeightReduction = 0.08,
            gimbalTrickSpeed = 2,
            gimbalInceptionSpeed = 45,
            gimbalArcPanSpeed = 25,
            gimbalArcTiltSpeed = 20,
            gimbalArcRollSpeed = 30,
            gimbalArcOrbitSpeed = 15,
            gimbalArcOrbitRadius = 0.5,
            gimbalArcDollySpeed = 0.5,
            gimbalArcCraneSpeed = 0.3,
            gimbalArcAcceleration = 30,
            gimbalArcDeceleration = 45,
            lookUpLimit = 85,
            lookDownLimit = 85,
            useGamepad = false,
            gamepadIndex = 0,
            gamepadMoveSensitivity = 1,
            gamepadLookSensitivity = 6,
            gamepadDeadzone = 0.05,
            gyroEnabled = false,
            gyroSensitivity = 1,
            gyroInvertPitch = false,
            gyroInvertYaw = false,
            gyroDeadzone = 0.02,
            gyroSmoothing = 0.7,
            xButtonRollEnabled = true,
            xButtonRollSpeed = 90,
            xButtonRollSmooth = 5,
            xButtonRollInvert = false,
            xButtonRollApply = true,
            allowZoomWithRoll = false,
            aimbotEnabled = false,
            aimbotMaxRaycastDistance = 500,
            aimbotFallbackDistance = 10,
            aimbotCarDetectionRadius = 8,
            aimbotCarTrackingPredictionEnabled = true,
            aimbotCarTrackingPredictionAmount = 0.08,
            aimbotShowDistance = true,
            aimbotShowHitInfo = true,
            aimbotPrecisionMode = true,
            aimbotPrecisionMultiplier = 0.3,
            aimbotHumanizerAmount = 0.5,
            aimbotNaturalTrackingEnabled = false,
            aimbotNaturalTrackingToggleMode = false,
            aimbotNaturalTrackingDifficultyMultiplier = 1.5,
            aimbotHideCrosshair = false,
            fatigueEnabled = false,
            fatigueMaxSpeedReduction = 0.5,
            fatigueSprintPenalty = 0.7,
            fatigueWobbleAmount = 0.3,
            exitOffsetX = -1.5,
            flashlightEnabled = false,
            flashlightBrightness = 15,
            flashlightSpot = 55,
            flashlightSharpness = 0.85,
            flashlightRange = 25,
            flashlightHeightOffset = 0,
            flashlightDepthOffset = 0.15,
            flashlightLateralOffset = 0,
            flashlightEnableShadows = true,
            flashlightShowInReflections = true,
            flashlightWalkSwayEnabled = true,
            flashlightWalkSwayAmount = 0.08,
            flashlightWalkSwaySpeed = 1,
            flashlightWalkSwayPitchAmount = 3,
            flashlightWalkSwayYawAmount = 4,
            flashlightIdleSwayEnabled = true,
            flashlightIdleSwayAmount = 0.015,
            flashlightIdleSwaySpeed = 0.3,
            flashlightIdleSwayPitchAmount = 0.8,
            flashlightIdleSwayYawAmount = 0.5,
            flashlightTransitionSpeed = 3,
            flashlightCameraSwayEnabled = true,
            flashlightCameraSwayAmount = 0.15,
            flashlightCameraSwayRecovery = 3,
            flashlightTremorEnabled = true,
            flashlightTremorAmount = 0.02,
            flashlightTremorSpeed = 8,
            flashlightTremorRunMultiplier = 2.5,
            flashlightTremorDirectionAmount = 1.5,
            flashlightRunningTiltEnabled = true,
            flashlightRunningTiltAmount = 15,
            flashlightRunningTiltSpeed = 8,
            flashlightStrobeEnabled = false,
            flashlightStrobeFrequency = 10,
            flashlightStrobeDutyCycle = 0.5,
            flashlightStrobeRandomness = 0,
            flashlightStrobeMinBrightness = 0,
            trackingEnabled = false,
            trackingHeightOffset = 0.6,
            trackingShakeAbsorption = 0.3,
            trackingReactionDelay = 0.08,
            trackingAcquisitionTime = 0.5,
            trackingSpeed = 4,
            trackingRotationSmoothing = 0.92,
            trackingOvershootAmount = 0.15,
            trackingOvershootRecovery = 3,
            trackingMicroCorrectionAmount = 0.3,
            trackingMicroCorrectionSpeed = 2.5,
            trackingPredictionStrength = 0.3,
            trackingPredictionError = 0.2,
            trackingDriftAmount = 0.1,
            trackingDriftSpeed = 0.3,
            trackingRandomness = 0.5,
            trackingRollAmount = 2,
            trackingRollSpeed = 3,
            trackingRollRecovery = 2,
            trackingRollRandomness = 0.3,
            carControlHideOwnDriver = true,
            carControlHideOtherDrivers = false,
            carControlApplyHandbrake = true,
            carControlHandbrakeStrength = 1,
            carControlBlockGameInputs = false,
            carControlEnterDistance = 3,
            carControlGamepadIndex = 0,
            gameModeOnlineAllowed = false,
            gameModeOnlineMaxRadius = 50,
            gameModeMaxExitSpeedKmh = 5,
            gameModeInputTransitionTime = 0.3,
            mouseEffectsEnabled = true,
            mouseSmoothingEnabled = true,
            mouseSmoothingAmount = 0.25,
            mouseSmoothingResponsive = true,
            mouseTiltEnabled = true,
            mouseTiltAmount = 1.5,
            mouseTiltThreshold = 20,
            mouseTiltSpeed = 5,
            mouseTiltRecovery = 3,
            mouseIntentionFilterEnabled = true,
            mouseIntentionStrength = 0.5,
            mouseIntentionWindow = 8,
            mouseIntentionThreshold = 2,
            mouseIntentionPerpFilter = 0.6,
            handheldShakeEnabled = true,
            handheldShakeAmount = 0.002,
            fastFactor = 1.35,
            fov = 70,
            dofEnabled = false,
            dofMode = 1,
            dofIntensity = 0.7,
            dofFocusSpeed = 5,
            dofManualDistance = 10,
            dofLockKey = 76,
            dofMinDistance = 0.5,
            dofMaxDistance = 500,
            dofShowDistance = true,
            dofTrackedCar = 0,
            dofHuntingPrevention = true,
            dofHuntingThreshold = 0.3,
            dofHuntingStableTime = 0.15,
            dofRaycastFrequency = 30,
            handInstabilityEnabled = false,
            handInstabilityAmount = 0.5,
            mouseInertiaEnabled = true,
            mouseInertiaMass = 0.35,
            mouseInertiaDamping = 4,
            mouseInertiaOvershoot = 0.15,
            microDriftEnabled = true,
            microDriftAmount = 0.12,
            microDriftSpeed = 0.3,
            gripAdjustEnabled = true,
            gripAdjustFrequency = 0.15,
            gripAdjustAmount = 0.2,
            motionTremorEnabled = true,
            motionTremorGain = 0.4,
            motionTremorDecay = 2.5,
            motionTremorAmount = 0.3,
            headbobInteractionEnabled = true,
            headbobInteractionAmount = 0.3,
        }
    end
    local function t(x)
        local m = x:gsub("/", "\\")
        local S, z, t = os.rename(m, m)
        if S then
            return true
        elseif t == 13 then
            return true
        end
        return false
    end
    function x.ensureFolderStructure()
        local x = z:gsub("/", "\\")
        if t(x) then
            if m then
                ac.log("[Settings] Preset folder exists: " .. x)
            end
            return true
        end
        if m then
            ac.log("[Settings] Creating preset folder: " .. x)
        end
        os.execute("mkdir \"" .. (x .. "\" 2>nul"))
        if t(x) then
            if m then
                ac.log("[Settings] Preset folder created successfully")
            end
            return true
        end
        if m then
            ac.log("[Settings] Trying alternative folder creation method...")
        end
        os.execute("md \"" .. (x .. "\" 2>nul"))
        local S = t(x)
        if m then
            ac.log("[Settings] Folder exists after creation attempt: " .. tostring(S))
        end
        return S
    end
    function x.save(m)
        if not x.storage then
            return false
        end
        x.storage.moveSpeed = m.moveSpeed
        x.storage.runSpeedMultiplier = m.runSpeedMultiplier
        x.storage.crouchSpeedMultiplier = m.crouchSpeedMultiplier
        x.storage.crouchHeightReduction = m.crouchHeightReduction
        x.storage.deepCrouchHeight = m.deepCrouchHeight
        x.storage.deepCrouchMaxSpeed = m.deepCrouchMaxSpeed
        x.storage.mouseSensitivity = m.mouseSensitivity
        x.storage.smoothing = m.smoothing
        x.storage.cameraEyeHeight = m.cameraEyeHeight
        x.storage.eyeAdjustRate = m.eyeAdjustRate
        x.storage.acceleration = m.acceleration
        x.storage.deceleration = m.deceleration
        x.storage.runAcceleration = m.runAcceleration
        x.storage.crouchAcceleration = m.crouchAcceleration
        x.storage.momentum = m.momentum
        x.storage.momentumDecay = m.momentumDecay
        x.storage.directionChangeSmoothing = m.directionChangeSmoothing
        x.storage.minResidualSpeed = m.minResidualSpeed
        x.storage.residualDecay = m.residualDecay
        x.storage.runToWalkTransition = m.runToWalkTransition
        x.storage.walkToStopTransition = m.walkToStopTransition
        x.storage.runStopInertia = m.runStopInertia
        x.storage.inputSmoothing = m.inputSmoothing
        x.storage.movementCommitment = m.movementCommitment
        x.storage.triggerSmoothness = m.triggerSmoothness
        x.storage.walkCycleFrequency = m.walkCycleFrequency
        x.storage.headBobAmount = m.headBobAmount
        x.storage.headSwayAmount = m.headSwayAmount
        x.storage.rotationShake = m.rotationShake
        x.storage.stepBounceAmount = m.stepBounceAmount
        x.storage.fatigueRate = m.fatigueRate
        x.storage.fatigueRecovery = m.fatigueRecovery
        x.storage.fatigueShakeMultiplier = m.fatigueShakeMultiplier
        x.storage.zoomSpeed = m.zoomSpeed
        x.storage.gamepadZoomSpeed = m.gamepadZoomSpeed
        x.storage.stabilizationStrength = m.stabilizationStrength
        x.storage.enableFOVChange = m.enableFOVChange
        x.storage.naturalPitchAmount = m.naturalPitchAmount
        x.storage.naturalYawAmount = m.naturalYawAmount
        x.storage.naturalRollAmount = m.naturalRollAmount
        x.storage.swayFrequencyMultiplier = m.swayFrequencyMultiplier
        x.storage.swayOctaves = m.swayOctaves
        x.storage.swayPersistence = m.swayPersistence
        x.storage.runEffectsThreshold = m.runEffectsThreshold
        x.storage.swayLookMultiplier = m.swayLookMultiplier
        x.storage.swayLookThreshold = m.swayLookThreshold
        x.storage.swayLookDecay = m.swayLookDecay
        x.storage.breathingEnabled = m.breathingEnabled
        x.storage.breathingFrequency = m.breathingFrequency
        x.storage.breathingAmount = m.breathingAmount
        x.storage.breathingPitchAmount = m.breathingPitchAmount
        x.storage.breathingYawAmount = m.breathingYawAmount
        x.storage.breathingRollAmount = m.breathingRollAmount
        x.storage.breathingVerticalAmount = m.breathingVerticalAmount
        x.storage.breathingLateralAmount = m.breathingLateralAmount
        x.storage.breathingOctaves = m.breathingOctaves
        x.storage.breathingPersistence = m.breathingPersistence
        x.storage.crouchBreathingMultiplier = m.crouchBreathingMultiplier
        x.storage.gimbalEnabled = m.gimbalEnabled
        x.storage.gimbalModeIndex = m.gimbalModeIndex
        x.storage.gimbalMotorSpeed = m.gimbalMotorSpeed
        x.storage.gimbalDeadzoneAngle = m.gimbalDeadzoneAngle
        x.storage.gimbalHorizonLock = m.gimbalHorizonLock
        x.storage.gimbalPanSmoothing = m.gimbalPanSmoothing
        x.storage.gimbalTiltSmoothing = m.gimbalTiltSmoothing
        x.storage.gimbalPanLimit = m.gimbalPanLimit
        x.storage.gimbalTiltLimit = m.gimbalTiltLimit
        x.storage.gimbalStabilizeHeight = m.gimbalStabilizeHeight
        x.storage.gimbalHeightSmoothness = m.gimbalHeightSmoothness
        x.storage.gimbalHeightDamping = m.gimbalHeightDamping
        x.storage.gimbalFloatAmount = m.gimbalFloatAmount
        x.storage.gimbalFloatSpeed = m.gimbalFloatSpeed
        x.storage.gimbalHeightReduction = m.gimbalHeightReduction
        x.storage.gimbalTrickSpeed = m.gimbalTrickSpeed
        x.storage.gimbalInceptionSpeed = m.gimbalInceptionSpeed
        x.storage.gimbalArcPanSpeed = m.gimbalArcPanSpeed
        x.storage.gimbalArcTiltSpeed = m.gimbalArcTiltSpeed
        x.storage.gimbalArcRollSpeed = m.gimbalArcRollSpeed
        x.storage.gimbalArcOrbitSpeed = m.gimbalArcOrbitSpeed
        x.storage.gimbalArcOrbitRadius = m.gimbalArcOrbitRadius
        x.storage.gimbalArcDollySpeed = m.gimbalArcDollySpeed
        x.storage.gimbalArcCraneSpeed = m.gimbalArcCraneSpeed
        x.storage.gimbalArcAcceleration = m.gimbalArcAcceleration
        x.storage.gimbalArcDeceleration = m.gimbalArcDeceleration
        x.storage.lookUpLimit = m.lookUpLimit
        x.storage.lookDownLimit = m.lookDownLimit
        x.storage.useGamepad = m.useGamepad
        x.storage.gamepadIndex = m.gamepadIndex
        x.storage.gamepadMoveSensitivity = m.gamepadMoveSensitivity
        x.storage.gamepadLookSensitivity = m.gamepadLookSensitivity
        x.storage.gamepadDeadzone = m.gamepadDeadzone
        x.storage.gyroEnabled = m.gyroEnabled or false
        x.storage.gyroSensitivity = m.gyroSensitivity or 1
        x.storage.gyroInvertPitch = m.gyroInvertPitch or false
        x.storage.gyroInvertYaw = m.gyroInvertYaw or false
        x.storage.gyroDeadzone = m.gyroDeadzone or 0.02
        x.storage.gyroSmoothing = m.gyroSmoothing or 0.7
        x.storage.xButtonRollEnabled = m.xButtonRollEnabled or true
        x.storage.xButtonRollSpeed = m.xButtonRollSpeed or 90
        x.storage.xButtonRollSmooth = m.xButtonRollSmooth or 5
        x.storage.xButtonRollInvert = m.xButtonRollInvert or false
        x.storage.xButtonRollApply = m.xButtonRollApply or true
        x.storage.allowZoomWithRoll = m.allowZoomWithRoll or false
        x.storage.enableAngleShake = m.enableAngleShake
        x.storage.enableRunningPitch = m.enableRunningPitch
        x.storage.enableStabilization = m.enableStabilization
        x.storage.discreteZoomSteps = m.discreteZoomSteps
        x.storage.discreteZoomSpeed = m.discreteZoomSpeed
        x.storage.discreteZoom_0_5x_FOV = m.discreteZoom_0_5x_FOV
        x.storage.discreteZoom_1_0x_FOV = m.discreteZoom_1_0x_FOV
        x.storage.discreteZoom_1_5x_FOV = m.discreteZoom_1_5x_FOV
        x.storage.discreteZoom_2_0x_FOV = m.discreteZoom_2_0x_FOV
        x.storage.fovMin = m.fovMin
        x.storage.fovMax = m.fovMax
        x.storage.aimbotEnabled = m.aimbotEnabled == true
        x.storage.aimbotMaxRaycastDistance = m.aimbotMaxRaycastDistance or 500
        x.storage.aimbotFallbackDistance = m.aimbotFallbackDistance or 10
        x.storage.aimbotCarDetectionRadius = m.aimbotCarDetectionRadius or 8
        x.storage.aimbotCarTrackingPredictionEnabled = m.aimbotCarTrackingPredictionEnabled or true
        x.storage.aimbotCarTrackingPredictionAmount = m.aimbotCarTrackingPredictionAmount or 0.08
        x.storage.aimbotShowDistance = m.aimbotShowDistance or true
        x.storage.aimbotShowHitInfo = m.aimbotShowHitInfo or true
        x.storage.aimbotPrecisionMode = m.aimbotPrecisionMode or true
        x.storage.aimbotPrecisionMultiplier = m.aimbotPrecisionMultiplier or 0.3
        x.storage.aimbotHumanizerAmount = m.aimbotHumanizerAmount or 0.5
        x.storage.aimbotNaturalTrackingEnabled = m.aimbotNaturalTrackingEnabled or false
        x.storage.aimbotNaturalTrackingToggleMode = m.aimbotNaturalTrackingToggleMode or false
        x.storage.aimbotNaturalTrackingDifficultyMultiplier = m.aimbotNaturalTrackingDifficultyMultiplier or 1.5
        x.storage.flashlightEnabled = m.flashlightEnabled or false
        x.storage.flashlightBrightness = m.flashlightBrightness or 15
        x.storage.flashlightSpot = m.flashlightSpot or 55
        x.storage.flashlightSharpness = m.flashlightSharpness or 0.85
        x.storage.flashlightRange = m.flashlightRange or 25
        x.storage.flashlightHeightOffset = m.flashlightHeightOffset or 0
        x.storage.flashlightDepthOffset = m.flashlightDepthOffset or 0.15
        x.storage.flashlightLateralOffset = m.flashlightLateralOffset or 0
        x.storage.flashlightEnableShadows = m.flashlightEnableShadows or true
        x.storage.flashlightShowInReflections = m.flashlightShowInReflections or true
        x.storage.flashlightWalkSwayEnabled = m.flashlightWalkSwayEnabled or true
        x.storage.flashlightWalkSwayAmount = m.flashlightWalkSwayAmount or 0.08
        x.storage.flashlightWalkSwaySpeed = m.flashlightWalkSwaySpeed or 1
        x.storage.flashlightWalkSwayPitchAmount = m.flashlightWalkSwayPitchAmount or 3
        x.storage.flashlightWalkSwayYawAmount = m.flashlightWalkSwayYawAmount or 4
        x.storage.flashlightIdleSwayEnabled = m.flashlightIdleSwayEnabled or true
        x.storage.flashlightIdleSwayAmount = m.flashlightIdleSwayAmount or 0.015
        x.storage.flashlightIdleSwaySpeed = m.flashlightIdleSwaySpeed or 0.3
        x.storage.flashlightIdleSwayPitchAmount = m.flashlightIdleSwayPitchAmount or 0.8
        x.storage.flashlightIdleSwayYawAmount = m.flashlightIdleSwayYawAmount or 0.5
        x.storage.flashlightTransitionSpeed = m.flashlightTransitionSpeed or 3
        x.storage.flashlightCameraSwayEnabled = m.flashlightCameraSwayEnabled ~= false
        x.storage.flashlightCameraSwayAmount = m.flashlightCameraSwayAmount or 0.15
        x.storage.flashlightCameraSwayRecovery = m.flashlightCameraSwayRecovery or 3
        x.storage.flashlightTremorEnabled = m.flashlightTremorEnabled ~= false
        x.storage.flashlightTremorAmount = m.flashlightTremorAmount or 0.02
        x.storage.flashlightTremorSpeed = m.flashlightTremorSpeed or 8
        x.storage.flashlightTremorRunMultiplier = m.flashlightTremorRunMultiplier or 2.5
        x.storage.flashlightTremorDirectionAmount = m.flashlightTremorDirectionAmount or 1.5
        x.storage.flashlightRunningTiltEnabled = m.flashlightRunningTiltEnabled ~= false
        x.storage.flashlightRunningTiltAmount = m.flashlightRunningTiltAmount or 15
        x.storage.flashlightRunningTiltSpeed = m.flashlightRunningTiltSpeed or 8
        x.storage.flashlightStrobeEnabled = m.flashlightStrobeEnabled or false
        x.storage.flashlightStrobeFrequency = m.flashlightStrobeFrequency or 10
        x.storage.flashlightStrobeDutyCycle = m.flashlightStrobeDutyCycle or 0.5
        x.storage.flashlightStrobeRandomness = m.flashlightStrobeRandomness or 0
        x.storage.flashlightStrobeMinBrightness = m.flashlightStrobeMinBrightness or 0
        x.storage.trackingEnabled = m.trackingEnabled or false
        x.storage.trackingHeightOffset = m.trackingHeightOffset or 0.6
        x.storage.trackingShakeAbsorption = m.trackingShakeAbsorption or 0.3
        x.storage.trackingReactionDelay = m.trackingReactionDelay or 0.08
        x.storage.trackingAcquisitionTime = m.trackingAcquisitionTime or 0.5
        x.storage.trackingSpeed = m.trackingSpeed or 4
        x.storage.trackingRotationSmoothing = m.trackingRotationSmoothing or 0.92
        x.storage.trackingOvershootAmount = m.trackingOvershootAmount or 0.15
        x.storage.trackingOvershootRecovery = m.trackingOvershootRecovery or 3
        x.storage.trackingMicroCorrectionAmount = m.trackingMicroCorrectionAmount or 0.3
        x.storage.trackingMicroCorrectionSpeed = m.trackingMicroCorrectionSpeed or 2.5
        x.storage.trackingPredictionStrength = m.trackingPredictionStrength or 0.3
        x.storage.trackingPredictionError = m.trackingPredictionError or 0.2
        x.storage.trackingDriftAmount = m.trackingDriftAmount or 0.1
        x.storage.trackingDriftSpeed = m.trackingDriftSpeed or 0.3
        x.storage.trackingRandomness = m.trackingRandomness or 0.5
        x.storage.trackingRollAmount = m.trackingRollAmount or 2
        x.storage.trackingRollSpeed = m.trackingRollSpeed or 3
        x.storage.trackingRollRecovery = m.trackingRollRecovery or 2
        x.storage.trackingRollRandomness = m.trackingRollRandomness or 0.3
        x.storage.carControlHideOwnDriver = m.carControlHideOwnDriver ~= false
        x.storage.carControlHideOtherDrivers = m.carControlHideOtherDrivers or false
        x.storage.carControlApplyHandbrake = m.carControlApplyHandbrake ~= false
        x.storage.carControlHandbrakeStrength = m.carControlHandbrakeStrength or 1
        x.storage.carControlBlockGameInputs = m.carControlBlockGameInputs or false
        x.storage.carControlEnterDistance = m.carControlEnterDistance or 3
        x.storage.carControlGamepadIndex = m.carControlGamepadIndex or 0
        x.storage.gameModeOnlineAllowed = m.gameModeOnlineAllowed or false
        x.storage.gameModeOnlineMaxRadius = m.gameModeOnlineMaxRadius or 50
        x.storage.gameModeMaxExitSpeedKmh = m.gameModeMaxExitSpeedKmh or 5
        x.storage.gameModeInputTransitionTime = m.gameModeInputTransitionTime or 0.3
        x.storage.mouseEffectsEnabled = m.mouseEffectsEnabled
        x.storage.mouseSmoothingEnabled = m.mouseSmoothingEnabled
        x.storage.mouseSmoothingAmount = m.mouseSmoothingAmount
        x.storage.mouseSmoothingResponsive = m.mouseSmoothingResponsive
        x.storage.mouseTiltEnabled = m.mouseTiltEnabled
        x.storage.mouseTiltAmount = m.mouseTiltAmount
        x.storage.mouseTiltThreshold = m.mouseTiltThreshold
        x.storage.mouseTiltSpeed = m.mouseTiltSpeed
        x.storage.mouseTiltRecovery = m.mouseTiltRecovery
        x.storage.mouseIntentionFilterEnabled = m.mouseIntentionFilterEnabled
        x.storage.mouseIntentionStrength = m.mouseIntentionStrength
        x.storage.mouseIntentionWindow = m.mouseIntentionWindow
        x.storage.mouseIntentionThreshold = m.mouseIntentionThreshold
        x.storage.mouseIntentionPerpFilter = m.mouseIntentionPerpFilter
        x.storage.handheldShakeEnabled = m.handheldShakeEnabled
        x.storage.handheldShakeAmount = m.handheldShakeAmount
        x.storage.fastFactor = m.fastFactor
        x.storage.fov = m.fov
        x.storage.dofEnabled = m.dofEnabled or false
        x.storage.dofMode = m.dofMode or 1
        x.storage.dofIntensity = m.dofIntensity or 0.7
        x.storage.dofFocusSpeed = m.dofFocusSpeed or 5
        x.storage.dofManualDistance = m.dofManualDistance or 10
        x.storage.dofLockKey = m.dofLockKey or 76
        x.storage.dofMinDistance = m.dofMinDistance or 0.5
        x.storage.dofMaxDistance = m.dofMaxDistance or 500
        x.storage.dofShowDistance = m.dofShowDistance or true
        x.storage.dofTrackedCar = m.dofTrackedCar or 0
        x.storage.dofHuntingPrevention = m.dofHuntingPrevention or true
        x.storage.dofHuntingThreshold = m.dofHuntingThreshold or 0.3
        x.storage.dofHuntingStableTime = m.dofHuntingStableTime or 0.15
        x.storage.dofRaycastFrequency = m.dofRaycastFrequency or 30
        x.storage.avatar_useKN5Model = m.avatar_useKN5Model ~= false
        x.storage.avatar_selectedModelIdx = m.avatar_selectedModelIdx or 0
        x.storage.avatar_modelYOffset = m.avatar_modelYOffset or 0.45
        x.storage.avatar_useAnimation = m.avatar_useAnimation ~= false
        x.storage.avatar_animateBones = m.avatar_animateBones or false
        x.storage.avatar_animSpeed = m.avatar_animSpeed or 1
        x.storage.avatar_walkSpeedThreshold = m.avatar_walkSpeedThreshold or 0.5
        x.storage.avatar_runSpeedThreshold = m.avatar_runSpeedThreshold or 5
        x.storage.avatar_useRaycastGround = m.avatar_useRaycastGround ~= false
        x.storage.avatar_emoteSpeed = m.avatar_emoteSpeed or 0.3
        x.storage.stickman_enabled = m.stickman_enabled ~= false
        x.storage.stickman_showTestStickman = m.stickman_showTestStickman or false
        x.storage.stickman_showRemotePlayers = m.stickman_showRemotePlayers ~= false
        x.storage.stickman_disableInCar = m.stickman_disableInCar ~= false
        x.storage.stickman_syncRate = m.stickman_syncRate or 0.001
        x.storage.stickman_thirdPersonMode = m.stickman_thirdPersonMode or false
        x.storage.stickman_thirdPersonDistance = m.stickman_thirdPersonDistance or 3
        x.storage.stickman_thirdPersonHeight = m.stickman_thirdPersonHeight or 1.8
        x.storage.stickman_thirdPersonSmoothing = m.stickman_thirdPersonSmoothing or 8
        x.storage.stickman_useAdvancedAnimation = m.stickman_useAdvancedAnimation or false
        x.storage.handInstabilityEnabled = m.handInstabilityEnabled or false
        x.storage.handInstabilityAmount = m.handInstabilityAmount or 0.5
        x.storage.mouseInertiaEnabled = m.mouseInertiaEnabled ~= false
        x.storage.mouseInertiaMass = m.mouseInertiaMass or 0.35
        x.storage.mouseInertiaDamping = m.mouseInertiaDamping or 4
        x.storage.mouseInertiaOvershoot = m.mouseInertiaOvershoot or 0.15
        x.storage.microDriftEnabled = m.microDriftEnabled ~= false
        x.storage.microDriftAmount = m.microDriftAmount or 0.12
        x.storage.microDriftSpeed = m.microDriftSpeed or 0.3
        x.storage.gripAdjustEnabled = m.gripAdjustEnabled ~= false
        x.storage.gripAdjustFrequency = m.gripAdjustFrequency or 0.15
        x.storage.gripAdjustAmount = m.gripAdjustAmount or 0.2
        x.storage.motionTremorEnabled = m.motionTremorEnabled ~= false
        x.storage.motionTremorGain = m.motionTremorGain or 0.4
        x.storage.motionTremorDecay = m.motionTremorDecay or 2.5
        x.storage.motionTremorAmount = m.motionTremorAmount or 0.3
        x.storage.headbobInteractionEnabled = m.headbobInteractionEnabled ~= false
        x.storage.headbobInteractionAmount = m.headbobInteractionAmount or 0.3
        return true
    end
    function x.load(m)
        if not x.storage then
            return false
        end
        m.moveSpeed = x.storage.moveSpeed
        m.runSpeedMultiplier = x.storage.runSpeedMultiplier
        m.crouchSpeedMultiplier = x.storage.crouchSpeedMultiplier
        m.crouchHeightReduction = x.storage.crouchHeightReduction
        m.deepCrouchHeight = x.storage.deepCrouchHeight
        m.deepCrouchMaxSpeed = x.storage.deepCrouchMaxSpeed
        m.mouseSensitivity = x.storage.mouseSensitivity
        m.smoothing = x.storage.smoothing
        m.cameraEyeHeight = x.storage.cameraEyeHeight
        m.eyeAdjustRate = x.storage.eyeAdjustRate
        m.acceleration = x.storage.acceleration
        m.deceleration = x.storage.deceleration
        m.runAcceleration = x.storage.runAcceleration
        m.crouchAcceleration = x.storage.crouchAcceleration
        m.momentum = x.storage.momentum
        m.momentumDecay = x.storage.momentumDecay
        m.directionChangeSmoothing = x.storage.directionChangeSmoothing
        m.minResidualSpeed = x.storage.minResidualSpeed
        m.residualDecay = x.storage.residualDecay
        m.runToWalkTransition = x.storage.runToWalkTransition
        m.walkToStopTransition = x.storage.walkToStopTransition
        m.runStopInertia = x.storage.runStopInertia
        m.inputSmoothing = x.storage.inputSmoothing
        m.movementCommitment = x.storage.movementCommitment
        m.triggerSmoothness = x.storage.triggerSmoothness
        m.walkCycleFrequency = x.storage.walkCycleFrequency
        m.headBobAmount = x.storage.headBobAmount
        m.headSwayAmount = x.storage.headSwayAmount
        m.rotationShake = x.storage.rotationShake
        m.stepBounceAmount = x.storage.stepBounceAmount
        m.fatigueRate = x.storage.fatigueRate
        m.fatigueRecovery = x.storage.fatigueRecovery
        m.fatigueShakeMultiplier = x.storage.fatigueShakeMultiplier
        m.zoomSpeed = x.storage.zoomSpeed
        m.gamepadZoomSpeed = x.storage.gamepadZoomSpeed
        m.stabilizationStrength = x.storage.stabilizationStrength
        m.enableFOVChange = x.storage.enableFOVChange
        m.naturalPitchAmount = x.storage.naturalPitchAmount
        m.naturalYawAmount = x.storage.naturalYawAmount
        m.naturalRollAmount = x.storage.naturalRollAmount
        m.swayFrequencyMultiplier = x.storage.swayFrequencyMultiplier
        m.swayOctaves = x.storage.swayOctaves
        m.swayPersistence = x.storage.swayPersistence
        m.runEffectsThreshold = x.storage.runEffectsThreshold or 0.5
        m.swayLookMultiplier = x.storage.swayLookMultiplier
        m.swayLookThreshold = x.storage.swayLookThreshold
        m.swayLookDecay = x.storage.swayLookDecay
        m.breathingEnabled = x.storage.breathingEnabled
        m.breathingFrequency = x.storage.breathingFrequency
        m.breathingAmount = x.storage.breathingAmount
        m.breathingPitchAmount = x.storage.breathingPitchAmount
        m.breathingYawAmount = x.storage.breathingYawAmount
        m.breathingRollAmount = x.storage.breathingRollAmount
        m.breathingVerticalAmount = x.storage.breathingVerticalAmount
        m.breathingLateralAmount = x.storage.breathingLateralAmount
        m.breathingOctaves = x.storage.breathingOctaves
        m.breathingPersistence = x.storage.breathingPersistence
        m.crouchBreathingMultiplier = x.storage.crouchBreathingMultiplier
        m.gimbalEnabled = x.storage.gimbalEnabled
        m.gimbalModeIndex = x.storage.gimbalModeIndex
        m.gimbalMotorSpeed = x.storage.gimbalMotorSpeed
        m.gimbalDeadzoneAngle = x.storage.gimbalDeadzoneAngle
        m.gimbalHorizonLock = x.storage.gimbalHorizonLock
        m.gimbalPanSmoothing = x.storage.gimbalPanSmoothing
        m.gimbalTiltSmoothing = x.storage.gimbalTiltSmoothing
        m.gimbalPanLimit = x.storage.gimbalPanLimit
        m.gimbalTiltLimit = x.storage.gimbalTiltLimit
        m.gimbalStabilizeHeight = x.storage.gimbalStabilizeHeight
        m.gimbalHeightSmoothness = x.storage.gimbalHeightSmoothness
        m.gimbalHeightDamping = x.storage.gimbalHeightDamping
        m.gimbalFloatAmount = x.storage.gimbalFloatAmount
        m.gimbalFloatSpeed = x.storage.gimbalFloatSpeed
        m.gimbalHeightReduction = x.storage.gimbalHeightReduction
        m.gimbalTrickSpeed = x.storage.gimbalTrickSpeed
        m.gimbalInceptionSpeed = x.storage.gimbalInceptionSpeed
        m.gimbalArcPanSpeed = x.storage.gimbalArcPanSpeed
        m.gimbalArcTiltSpeed = x.storage.gimbalArcTiltSpeed
        m.gimbalArcRollSpeed = x.storage.gimbalArcRollSpeed
        m.gimbalArcOrbitSpeed = x.storage.gimbalArcOrbitSpeed
        m.gimbalArcOrbitRadius = x.storage.gimbalArcOrbitRadius
        m.gimbalArcDollySpeed = x.storage.gimbalArcDollySpeed
        m.gimbalArcCraneSpeed = x.storage.gimbalArcCraneSpeed
        m.gimbalArcAcceleration = x.storage.gimbalArcAcceleration
        m.gimbalArcDeceleration = x.storage.gimbalArcDeceleration
        m.lookUpLimit = x.storage.lookUpLimit
        m.lookDownLimit = x.storage.lookDownLimit
        m.useGamepad = x.storage.useGamepad
        m.gamepadIndex = x.storage.gamepadIndex
        m.gamepadMoveSensitivity = x.storage.gamepadMoveSensitivity
        m.gamepadLookSensitivity = x.storage.gamepadLookSensitivity
        m.gamepadDeadzone = x.storage.gamepadDeadzone
        m.gyroEnabled = x.storage.gyroEnabled or false
        m.gyroSensitivity = x.storage.gyroSensitivity or 1
        m.gyroInvertPitch = x.storage.gyroInvertPitch or false
        m.gyroInvertYaw = x.storage.gyroInvertYaw or false
        m.gyroDeadzone = x.storage.gyroDeadzone or 0.02
        m.gyroSmoothing = x.storage.gyroSmoothing or 0.7
        m.xButtonRollEnabled = x.storage.xButtonRollEnabled or true
        m.xButtonRollSpeed = x.storage.xButtonRollSpeed or 90
        m.xButtonRollSmooth = x.storage.xButtonRollSmooth or 5
        m.xButtonRollInvert = x.storage.xButtonRollInvert or false
        m.xButtonRollApply = x.storage.xButtonRollApply or true
        m.allowZoomWithRoll = x.storage.allowZoomWithRoll or false
        m.enableAngleShake = x.storage.enableAngleShake
        m.enableRunningPitch = x.storage.enableRunningPitch
        m.enableStabilization = x.storage.enableStabilization
        m.discreteZoomSteps = x.storage.discreteZoomSteps
        m.discreteZoomSpeed = x.storage.discreteZoomSpeed
        m.discreteZoom_0_5x_FOV = x.storage.discreteZoom_0_5x_FOV or 70
        m.discreteZoom_1_0x_FOV = x.storage.discreteZoom_1_0x_FOV or 45
        m.discreteZoom_1_5x_FOV = x.storage.discreteZoom_1_5x_FOV or 30
        m.discreteZoom_2_0x_FOV = x.storage.discreteZoom_2_0x_FOV or 20
        m.fovMin = x.storage.fovMin or 0.5
        m.fovMax = x.storage.fovMax or 110
        m.aimbotEnabled = x.storage.aimbotEnabled == true
        m.aimbotMaxRaycastDistance = x.storage.aimbotMaxRaycastDistance or 500
        m.aimbotFallbackDistance = x.storage.aimbotFallbackDistance or 10
        m.aimbotCarDetectionRadius = x.storage.aimbotCarDetectionRadius or 8
        m.aimbotCarTrackingPredictionEnabled = x.storage.aimbotCarTrackingPredictionEnabled or true
        m.aimbotCarTrackingPredictionAmount = x.storage.aimbotCarTrackingPredictionAmount or 0.08
        m.aimbotShowDistance = x.storage.aimbotShowDistance or true
        m.aimbotShowHitInfo = x.storage.aimbotShowHitInfo or true
        m.aimbotPrecisionMode = x.storage.aimbotPrecisionMode or true
        m.aimbotPrecisionMultiplier = x.storage.aimbotPrecisionMultiplier or 0.3
        m.aimbotHumanizerAmount = x.storage.aimbotHumanizerAmount or 0.5
        m.aimbotNaturalTrackingEnabled = x.storage.aimbotNaturalTrackingEnabled or false
        m.aimbotNaturalTrackingToggleMode = x.storage.aimbotNaturalTrackingToggleMode or false
        m.aimbotNaturalTrackingDifficultyMultiplier = x.storage.aimbotNaturalTrackingDifficultyMultiplier or 1.5
        m.flashlightEnabled = x.storage.flashlightEnabled or false
        m.flashlightBrightness = x.storage.flashlightBrightness or 15
        m.flashlightSpot = x.storage.flashlightSpot or 55
        m.flashlightSharpness = x.storage.flashlightSharpness or 0.85
        m.flashlightRange = x.storage.flashlightRange or 25
        m.flashlightHeightOffset = x.storage.flashlightHeightOffset or 0
        m.flashlightDepthOffset = x.storage.flashlightDepthOffset or 0.15
        m.flashlightLateralOffset = x.storage.flashlightLateralOffset or 0
        m.flashlightEnableShadows = x.storage.flashlightEnableShadows or true
        m.flashlightShowInReflections = x.storage.flashlightShowInReflections or true
        m.flashlightWalkSwayEnabled = x.storage.flashlightWalkSwayEnabled or true
        m.flashlightWalkSwayAmount = x.storage.flashlightWalkSwayAmount or 0.08
        m.flashlightWalkSwaySpeed = x.storage.flashlightWalkSwaySpeed or 1
        m.flashlightWalkSwayPitchAmount = x.storage.flashlightWalkSwayPitchAmount or 3
        m.flashlightWalkSwayYawAmount = x.storage.flashlightWalkSwayYawAmount or 4
        m.flashlightIdleSwayEnabled = x.storage.flashlightIdleSwayEnabled or true
        m.flashlightIdleSwayAmount = x.storage.flashlightIdleSwayAmount or 0.015
        m.flashlightIdleSwaySpeed = x.storage.flashlightIdleSwaySpeed or 0.3
        m.flashlightIdleSwayPitchAmount = x.storage.flashlightIdleSwayPitchAmount or 0.8
        m.flashlightIdleSwayYawAmount = x.storage.flashlightIdleSwayYawAmount or 0.5
        m.flashlightTransitionSpeed = x.storage.flashlightTransitionSpeed or 3
        m.flashlightCameraSwayEnabled = x.storage.flashlightCameraSwayEnabled ~= false
        m.flashlightCameraSwayAmount = x.storage.flashlightCameraSwayAmount or 0.15
        m.flashlightCameraSwayRecovery = x.storage.flashlightCameraSwayRecovery or 3
        m.flashlightTremorEnabled = x.storage.flashlightTremorEnabled ~= false
        m.flashlightTremorAmount = x.storage.flashlightTremorAmount or 0.02
        m.flashlightTremorSpeed = x.storage.flashlightTremorSpeed or 8
        m.flashlightTremorRunMultiplier = x.storage.flashlightTremorRunMultiplier or 2.5
        m.flashlightTremorDirectionAmount = x.storage.flashlightTremorDirectionAmount or 1.5
        m.flashlightRunningTiltEnabled = x.storage.flashlightRunningTiltEnabled ~= false
        m.flashlightRunningTiltAmount = x.storage.flashlightRunningTiltAmount or 15
        m.flashlightRunningTiltSpeed = x.storage.flashlightRunningTiltSpeed or 8
        m.flashlightStrobeEnabled = x.storage.flashlightStrobeEnabled or false
        m.flashlightStrobeFrequency = x.storage.flashlightStrobeFrequency or 10
        m.flashlightStrobeDutyCycle = x.storage.flashlightStrobeDutyCycle or 0.5
        m.flashlightStrobeRandomness = x.storage.flashlightStrobeRandomness or 0
        m.flashlightStrobeMinBrightness = x.storage.flashlightStrobeMinBrightness or 0
        m.trackingEnabled = x.storage.trackingEnabled or false
        m.trackingHeightOffset = x.storage.trackingHeightOffset or 0.6
        m.trackingShakeAbsorption = x.storage.trackingShakeAbsorption or 0.3
        m.trackingReactionDelay = x.storage.trackingReactionDelay or 0.08
        m.trackingAcquisitionTime = x.storage.trackingAcquisitionTime or 0.5
        m.trackingSpeed = x.storage.trackingSpeed or 4
        m.trackingRotationSmoothing = x.storage.trackingRotationSmoothing or 0.92
        m.trackingOvershootAmount = x.storage.trackingOvershootAmount or 0.15
        m.trackingOvershootRecovery = x.storage.trackingOvershootRecovery or 3
        m.trackingMicroCorrectionAmount = x.storage.trackingMicroCorrectionAmount or 0.3
        m.trackingMicroCorrectionSpeed = x.storage.trackingMicroCorrectionSpeed or 2.5
        m.trackingPredictionStrength = x.storage.trackingPredictionStrength or 0.3
        m.trackingPredictionError = x.storage.trackingPredictionError or 0.2
        m.trackingDriftAmount = x.storage.trackingDriftAmount or 0.1
        m.trackingDriftSpeed = x.storage.trackingDriftSpeed or 0.3
        m.trackingRandomness = x.storage.trackingRandomness or 0.5
        m.trackingRollAmount = x.storage.trackingRollAmount or 2
        m.trackingRollSpeed = x.storage.trackingRollSpeed or 3
        m.trackingRollRecovery = x.storage.trackingRollRecovery or 2
        m.trackingRollRandomness = x.storage.trackingRollRandomness or 0.3
        m.carControlHideOwnDriver = x.storage.carControlHideOwnDriver ~= false
        m.carControlHideOtherDrivers = x.storage.carControlHideOtherDrivers or false
        m.carControlApplyHandbrake = x.storage.carControlApplyHandbrake ~= false
        m.carControlHandbrakeStrength = x.storage.carControlHandbrakeStrength or 1
        m.carControlBlockGameInputs = x.storage.carControlBlockGameInputs or false
        m.carControlEnterDistance = x.storage.carControlEnterDistance or 3
        m.carControlGamepadIndex = x.storage.carControlGamepadIndex or 0
        m.gameModeOnlineAllowed = x.storage.gameModeOnlineAllowed or false
        m.gameModeOnlineMaxRadius = x.storage.gameModeOnlineMaxRadius or 50
        m.gameModeMaxExitSpeedKmh = x.storage.gameModeMaxExitSpeedKmh or 5
        m.gameModeInputTransitionTime = x.storage.gameModeInputTransitionTime or 0.3
        m.mouseEffectsEnabled = x.storage.mouseEffectsEnabled
        m.mouseSmoothingEnabled = x.storage.mouseSmoothingEnabled
        m.mouseSmoothingAmount = x.storage.mouseSmoothingAmount or 0.25
        m.mouseSmoothingResponsive = x.storage.mouseSmoothingResponsive
        m.mouseTiltEnabled = x.storage.mouseTiltEnabled
        m.mouseTiltAmount = x.storage.mouseTiltAmount or 1.5
        m.mouseTiltThreshold = x.storage.mouseTiltThreshold or 20
        m.mouseTiltSpeed = x.storage.mouseTiltSpeed or 5
        m.mouseTiltRecovery = x.storage.mouseTiltRecovery or 3
        m.mouseIntentionFilterEnabled = x.storage.mouseIntentionFilterEnabled
        m.mouseIntentionStrength = x.storage.mouseIntentionStrength or 0.5
        m.mouseIntentionWindow = x.storage.mouseIntentionWindow or 8
        m.mouseIntentionThreshold = x.storage.mouseIntentionThreshold or 2
        m.mouseIntentionPerpFilter = x.storage.mouseIntentionPerpFilter or 0.6
        m.handheldShakeEnabled = x.storage.handheldShakeEnabled
        m.handheldShakeAmount = x.storage.handheldShakeAmount or 0.002
        m.fastFactor = x.storage.fastFactor or 1.35
        m.fov = x.storage.fov or 70
        m.dofEnabled = x.storage.dofEnabled or false
        m.dofMode = x.storage.dofMode or 1
        m.dofIntensity = x.storage.dofIntensity or 0.7
        m.dofFocusSpeed = x.storage.dofFocusSpeed or 5
        m.dofManualDistance = x.storage.dofManualDistance or 10
        m.dofLockKey = x.storage.dofLockKey or 76
        m.dofMinDistance = x.storage.dofMinDistance or 0.5
        m.dofMaxDistance = x.storage.dofMaxDistance or 500
        m.dofShowDistance = x.storage.dofShowDistance or true
        m.dofTrackedCar = x.storage.dofTrackedCar or 0
        m.dofHuntingPrevention = x.storage.dofHuntingPrevention or true
        m.dofHuntingThreshold = x.storage.dofHuntingThreshold or 0.3
        m.dofHuntingStableTime = x.storage.dofHuntingStableTime or 0.15
        m.dofRaycastFrequency = x.storage.dofRaycastFrequency or 30
        m.avatar_useKN5Model = x.storage.avatar_useKN5Model ~= false
        m.avatar_selectedModelIdx = x.storage.avatar_selectedModelIdx or 0
        m.avatar_modelYOffset = x.storage.avatar_modelYOffset or 0.45
        m.avatar_useAnimation = x.storage.avatar_useAnimation ~= false
        m.avatar_animateBones = x.storage.avatar_animateBones or false
        m.avatar_animSpeed = x.storage.avatar_animSpeed or 1
        m.avatar_walkSpeedThreshold = x.storage.avatar_walkSpeedThreshold or 0.5
        m.avatar_runSpeedThreshold = x.storage.avatar_runSpeedThreshold or 5
        m.avatar_useRaycastGround = x.storage.avatar_useRaycastGround ~= false
        m.avatar_emoteSpeed = x.storage.avatar_emoteSpeed or 0.3
        m.stickman_enabled = x.storage.stickman_enabled ~= false
        m.stickman_showTestStickman = x.storage.stickman_showTestStickman or false
        m.stickman_showRemotePlayers = x.storage.stickman_showRemotePlayers ~= false
        m.stickman_disableInCar = x.storage.stickman_disableInCar ~= false
        m.stickman_syncRate = x.storage.stickman_syncRate or 0.001
        m.stickman_thirdPersonMode = x.storage.stickman_thirdPersonMode or false
        m.stickman_thirdPersonDistance = x.storage.stickman_thirdPersonDistance or 3
        m.stickman_thirdPersonHeight = x.storage.stickman_thirdPersonHeight or 1.8
        m.stickman_thirdPersonSmoothing = x.storage.stickman_thirdPersonSmoothing or 8
        m.stickman_useAdvancedAnimation = x.storage.stickman_useAdvancedAnimation or false
        m.handInstabilityEnabled = x.storage.handInstabilityEnabled or false
        m.handInstabilityAmount = x.storage.handInstabilityAmount or 0.5
        m.mouseInertiaEnabled = x.storage.mouseInertiaEnabled ~= false
        m.mouseInertiaMass = x.storage.mouseInertiaMass or 0.35
        m.mouseInertiaDamping = x.storage.mouseInertiaDamping or 4
        m.mouseInertiaOvershoot = x.storage.mouseInertiaOvershoot or 0.15
        m.microDriftEnabled = x.storage.microDriftEnabled ~= false
        m.microDriftAmount = x.storage.microDriftAmount or 0.12
        m.microDriftSpeed = x.storage.microDriftSpeed or 0.3
        m.gripAdjustEnabled = x.storage.gripAdjustEnabled ~= false
        m.gripAdjustFrequency = x.storage.gripAdjustFrequency or 0.15
        m.gripAdjustAmount = x.storage.gripAdjustAmount or 0.2
        m.motionTremorEnabled = x.storage.motionTremorEnabled ~= false
        m.motionTremorGain = x.storage.motionTremorGain or 0.4
        m.motionTremorDecay = x.storage.motionTremorDecay or 2.5
        m.motionTremorAmount = x.storage.motionTremorAmount or 0.3
        m.headbobInteractionEnabled = x.storage.headbobInteractionEnabled ~= false
        m.headbobInteractionAmount = x.storage.headbobInteractionAmount or 0.3
        return true
    end
    function x.exportPreset(S, t)
        if not S or S == "" then
            ac.log("[Settings] Export failed: empty preset name")
            return false, "Please enter a preset name"
        end
        if S:match("[<>:\"/\\|?*]") then
            ac.log("[Settings] Export failed: invalid characters in name: " .. S)
            return false, "Preset name contains invalid characters"
        end
        local X = x.ensureFolderStructure()
        if not X then
            ac.log("[Settings] Export failed: could not create folder: " .. z)
            return false, "Could not create preset folder: " .. z
        end
        local e = z .. ("\\" .. (S .. ".ini"))
        if m then
            ac.log("[Settings] Exporting to: " .. e)
        end
        local W = {
            "; Realistic Walking Camera Preset: " .. S,
            "; Exported: " .. os.date("%Y-%m-%d %H:%M:%S"),
            "",
            "[SETTINGS]",
        }
        local c = 0
        for x, m in pairs(t) do
            if m ~= nil then
                if type(m) == "boolean" or type(m) == "number" then
                    W[#W + 1] = x .. ("=" .. tostring(m))
                    c = c + 1
                end
            end
        end
        if m then
            ac.log("[Settings] Writing " .. (c .. " settings to preset"))
        end
        local r, h = io.open(e, "w")
        if r then
            r:write(table.concat(W, "\
            "))
            r:close()
            if m then
                ac.log("[Settings] Preset exported successfully: " .. S)
            end
            return true, "Preset exported successfully!"
        else
            ac.log("[Settings] Export failed: could not write file: " .. (h or "unknown error"))
            return false, "Could not write file: " .. (h or "unknown error")
        end
    end
    function x.scanPresets()
        x.importPresetFiles = {
        }
        local m = io.popen("dir \"" .. (z:gsub("/", "\\") .. "\\*.ini\" /b 2>nul"))
        if m then
            for m in m:lines() do
                local S = m:match("(.+)%.ini$")
                if S then
                    table.insert(x.importPresetFiles, S)
                end
            end
            m:close()
        end
        return #x.importPresetFiles
    end
    function x.importPreset(m, S)
        if not m or m == "" then
            return false
        end
        local t = z .. ("\\" .. (m .. ".ini"))
        local X = io.open(t, "r")
        if not X then
            return false
        end
        local e = X:read("*all")
        X:close()
        local function W(x)
            local m = x .. "=([^\
            ]+)"
            local S = string.match(e, m)
            return S
        end
        local c = false
        for x, m in pairs(x.defaultValues) do
            local z = W(x)
            if z then
                if type(S[x]) == "boolean" then
                    S[x] = z == "true"
                elseif type(S[x]) == "number" then
                    S[x] = tonumber(z) or S[x]
                end
                c = true
            end
        end
        return c
    end
    return x
end)(...)