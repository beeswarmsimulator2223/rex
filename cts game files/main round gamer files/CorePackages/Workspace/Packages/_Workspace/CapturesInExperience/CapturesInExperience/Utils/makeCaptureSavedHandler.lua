-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.makeCaptureSavedHandler
-- Decompile time: 19.74 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local SocialStopwatch = require(Parent.SocialStopwatch)
local CapturesPolicy = require(Parent_2.App.CapturesPolicy)
local CheckMomentsEligibility = require(Parent_2.Thunks.CheckMomentsEligibility)
local CapturesToastType = require(Parent_2.Enums.CapturesToastType)
local Constants = require(Parent_2.Constants)
local EventNames = require(Parent_2.Analytics.EventNames)
local RetrieveCaptures = require(Parent_2.Thunks.RetrieveCaptures)
local ToastTriggered = require(Parent_2.Actions.ToastTriggered)
local TriggerSourceType = require(Parent_2.Enums.TriggerSourceType)

require(Parent_2.Types)

local WaitForMomentsEligibility = require(Parent_2.Thunks.WaitForMomentsEligibility)
local captureGenerations = require(Parent_2.Utils.captureGenerations)
local fetchCapturesFromGallery = require(Parent_2.Utils.fetchCapturesFromGallery)
local GetLatestCaptureStore = require(Parent_2.Stores.GetLatestCaptureStore)
local findMatchingCapture = require(Parent_2.Utils.findMatchingCapture)
local getCaptureObject = require(Parent_2.Utils.getCaptureObject)
local pendingCaptureToastAction = require(Parent_2.Utils.pendingCaptureToastAction)
local waitForFlashOverlay = require(Parent_2.Utils.waitForFlashOverlay)
local SharedFlags = require(Parent.SharedFlags)
local FFlagBuildExperienceInGameCaptureToChat = SharedFlags.FFlagBuildExperienceInGameCaptureToChat
local FFlagBuildExperienceInGameShellComposer = SharedFlags.FFlagBuildExperienceInGameShellComposer
local GetMomentsCapabilities = require(Parent.MomentsCommon).Stores.GetMomentsCapabilities
local FFlagCapturesControlsGalleryButton = require(Parent_2.Flags.FFlagCapturesControlsGalleryButton)
local FIntCapturesControlsGalleryThumbnailSeconds = require(Parent_2.Flags.FIntCapturesControlsGalleryThumbnailSeconds)
local FFlagCreateMomentsToast = require(Parent_2.Flags.FFlagCreateMomentsToast)
local FFlagMomentsCaptureEndIxpEnabled = require(Parent_2.Flags.FFlagMomentsCaptureEndIxpEnabled)
local FFlagCapturesInExpMomentsEligibilityRetry = require(Parent_2.Flags.FFlagCapturesInExpMomentsEligibilityRetry)
local FFlagCapturesInExpLazyMomentsEligibility = require(Parent_2.Flags.FFlagCapturesInExpLazyMomentsEligibility)
local FIntMomentsInExperienceMinCaptureSeconds = require(Parent_2.Flags.FIntMomentsInExperienceMinCaptureSeconds)
local FFlagCapturesLogCaptureCreated = require(Parent_2.Flags.FFlagCapturesLogCaptureCreated)
local CaptureType = require(Parent_2.Enums.CaptureType)
local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent_2.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)
local EngineFeature = game:GetEngineFeature("CaptureServiceEnableXExperiencePostingApis")

local function triggerDefaultToast(a1, a2, a3, a4, a5)
    -- Line: 53
    -- upvalues: ToastTriggered (val), CapturesToastType (val), EventNames (val)
    -- types: a2: boolean, a4: boolean, a5: function
    if not a2 then
        a1:dispatch((ToastTriggered(CapturesToastType.ViewCapture)))
    else
        a1:dispatch(
            (ToastTriggered(
                CapturesToastType.CaptureTaken,
                {captureInfo = a3}
            ))
        )
    end

    if a4 then
        a5(EventNames.CapturesVideoShareToastViewed)
    end

    a5(EventNames.CapturesShareToastViewed)
end

return function(a1, a2, a3)
    -- Line: 75
    -- upvalues: captureGenerations (val), Constants (val), WaitForMomentsEligibility (val), CapturesToastType (val)
    -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (val), CaptureType (val)
    -- upvalues: FFlagCapturesInExpLazyMomentsEligibility (val), TriggerSourceType (val)
    -- upvalues: FFlagCapturesLogCaptureCreated (val), EventNames (val), SocialStopwatch (val), RetrieveCaptures (val)
    -- upvalues: waitForFlashOverlay (val), FFlagCapturesControlsGalleryButton (val), GetLatestCaptureStore (val)
    -- upvalues: getCaptureObject (val), FIntCapturesControlsGalleryThumbnailSeconds (val)
    -- upvalues: FFlagBuildExperienceInGameCaptureToChat (val), pendingCaptureToastAction (val)
    -- upvalues: FFlagBuildExperienceInGameShellComposer (val), ToastTriggered (val), CapturesPolicy (val)
    -- upvalues: FFlagCreateMomentsToast (val), GetMomentsCapabilities (val), EngineFeature (val)
    -- upvalues: FIntMomentsInExperienceMinCaptureSeconds (val), FFlagMomentsCaptureEndIxpEnabled (val)
    -- upvalues: FFlagCapturesInExpMomentsEligibilityRetry (val), CheckMomentsEligibility (val)
    -- upvalues: triggerDefaultToast (val), fetchCapturesFromGallery (val), findMatchingCapture (val)
    -- types: a3: function
    local function waitForSavedCaptureEligibility(a1_2, a2)
        -- Line: 81
        -- upvalues: captureGenerations (upval), a1 (val), Constants (upval), WaitForMomentsEligibility (upval)
        -- upvalues: CapturesToastType (upval)
        -- types: a1_2: number, a2: number?
        local v1 = captureGenerations.getLatestScreenshot()
        local v2 = (a1:getState())[Constants.RoduxKey]
        local Toast = v2.Toast
        local v3 = a1:dispatch((WaitForMomentsEligibility(a1_2, Constants.MomentsEligibilityTimeout, a2)))

        if captureGenerations.getLatestScreenshot() ~= v1 then
            return false, v3
        end

        local v4 = (a1:getState())[Constants.RoduxKey]
        local IsOpen = v4.Carousel.IsOpen and not v2.Carousel.IsOpen
        local IsActive = v2.IsActive and not v4.IsActive

        if not IsOpen and not IsActive then
            local Toast_2 = v4.Toast

            if Toast_2 ~= Toast
                and Toast_2.ToastType ~= CapturesToastType.None
                and not Toast_2.IsDismissed then
                return false, v3
            end

            return true, v3
        end

        return false, v3
    end

    return function(a1_2, a2)
        -- Line: 122
        -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (upval), CaptureType (upval)
        -- upvalues: FFlagCapturesInExpLazyMomentsEligibility (upval), TriggerSourceType (upval)
        -- upvalues: captureGenerations (upval), FFlagCapturesLogCaptureCreated (upval), a3 (val), EventNames (upval)
        -- upvalues: SocialStopwatch (upval), a1 (val), RetrieveCaptures (upval), waitForFlashOverlay (upval)
        -- upvalues: FFlagCapturesControlsGalleryButton (upval), Constants (upval), GetLatestCaptureStore (upval)
        -- upvalues: getCaptureObject (upval), FIntCapturesControlsGalleryThumbnailSeconds (upval)
        -- upvalues: FFlagBuildExperienceInGameCaptureToChat (upval), pendingCaptureToastAction (upval)
        -- upvalues: FFlagBuildExperienceInGameShellComposer (upval), ToastTriggered (upval), CapturesToastType (upval)
        -- upvalues: CapturesPolicy (upval), FFlagCreateMomentsToast (upval), GetMomentsCapabilities (upval)
        -- upvalues: EngineFeature (upval), FIntMomentsInExperienceMinCaptureSeconds (upval)
        -- upvalues: FFlagMomentsCaptureEndIxpEnabled (upval), FFlagCapturesInExpMomentsEligibilityRetry (upval)
        -- upvalues: CheckMomentsEligibility (upval), triggerDefaultToast (upval), waitForSavedCaptureEligibility (val)
        -- upvalues: fetchCapturesFromGallery (upval), findMatchingCapture (upval)
        local v1, v2, v3, v4, v5
        local v6 = if not FFlagEnableCapturesGalleryRetrievalCoreScript then
            a1_2.type == CaptureType.Video
        else
            a1_2.CaptureType == Enum.CaptureType.Video
        local v7 = nil

        if FFlagCapturesInExpLazyMomentsEligibility and a2 == TriggerSourceType.UserSave then
            v7 = captureGenerations.takeExpectedSave(v6)
        end

        if FFlagCapturesLogCaptureCreated then
            local CapturesCaptureCreated = EventNames.CapturesCaptureCreated
            v5 = {}
            local Video = if not v6 then CaptureType.Screenshot else CaptureType.Video
            v5.captureType = Video
            v5.triggerSource = a2

            a3(CapturesCaptureCreated, v5)
        end

        if a2 == TriggerSourceType.UserSave and not v6 then
            v3 = SocialStopwatch.Stopwatch.stop(SocialStopwatch.Events.CaptureTaken)
            a3(
                EventNames.CapturesEntrypointLatency,
                {statValue = if not v3 then nil else v3.timeElapsed}
            )
        end

        a1:dispatch((RetrieveCaptures()))
        waitForFlashOverlay(a1)

        if FFlagCapturesControlsGalleryButton
            and a2 == TriggerSourceType.UserSave
            and not (a1:getState())[Constants.RoduxKey].IsMenuOpen then
            local u89 = GetLatestCaptureStore(false)
            local u99 = getCaptureObject(a1_2)

            u89.setLatestCapture(u99, if typeof(a1_2) ~= "table" then nil else a1_2.filePath)

            task.delay(
                FIntCapturesControlsGalleryThumbnailSeconds,
                function() -- Line: 166; upvalues: u89 (val), u99 (val)
                    if (u89.getLatestCapture(false)) == u99 then
                        u89.clearLatestCapture()
                    end
                end
            )
        end

        if FFlagBuildExperienceInGameCaptureToChat and a2 == TriggerSourceType.UserSave then
            v3 = pendingCaptureToastAction.consume()
            v4 = if not v3 then nil else getCaptureObject(a1_2)

            if FFlagBuildExperienceInGameShellComposer
                and v4 ~= nil
                and v3 ~= nil
                and v3.autoActivate == true then
                v3.onActivated(v4)
                return
            end

            if v4 ~= nil then
                a1:dispatch(
                    (ToastTriggered(
                        CapturesToastType.CaptureTakenWithAction,
                        {captureInfo = v4, toastAction = v3}
                    ))
                )
                return
            end
        end

        if a2 == TriggerSourceType.PromptedShare then
            return
        end

        v3 = CapturesPolicy.PolicyImplementation.read()
        v4 = if not v3 then false else CapturesPolicy.Mapper(v3).enableShareCaptureCTA()
        v5 = getCaptureObject(a1_2)
        local v8 = false
        local GameId = if not FFlagCreateMomentsToast then nil else game.GameId
        local v9 = GetMomentsCapabilities(false).getCanCreateMoments(false)

        if FFlagCreateMomentsToast and EngineFeature and v9 then
            v1 = false

            if v5 ~= nil then
                v1 = v5.CaptureType == Enum.CaptureType.Video
            end

            local TimeLength = if not v1 then nil else v5.TimeLength
            v2 = false

            if v5 ~= nil then
                v2 = not v1

                if not v2 then
                    v2 = false

                    if type(TimeLength) == "number" then
                        v2 = FIntMomentsInExperienceMinCaptureSeconds <= TimeLength
                    end
                end
            end

            v8 = v2
        end

        if FFlagMomentsCaptureEndIxpEnabled
            and FFlagCapturesInExpMomentsEligibilityRetry
            and not FFlagCreateMomentsToast
            and not FFlagCapturesInExpLazyMomentsEligibility then
            a1:dispatch((CheckMomentsEligibility(game.GameId)))
        end

        if v8 and GameId ~= nil then
            local v10

            if not FFlagCapturesInExpLazyMomentsEligibility then
                if FFlagCapturesInExpMomentsEligibilityRetry then
                    a1:dispatch((CheckMomentsEligibility(GameId)))
                end

                if (a1:getState())[Constants.RoduxKey].MomentsEligibility.byUniverseId[GameId]
                    == true then
                    v10 = v5

                    if FFlagCreateMomentsToast and v5 then
                        v2 = fetchCapturesFromGallery()
                        v10 = findMatchingCapture(v2, v5) or v5
                    end

                    a1:dispatch(
                        (ToastTriggered(
                            CapturesToastType.CaptureTakenWithMomentsCTA,
                            {captureInfo = v10}
                        ))
                    )

                    a3(EventNames.CapturesCreateMomentToastViewed)

                    return
                end

                triggerDefaultToast(a1, v4, a1_2, v6, a3)

                return
            end

            v1, v10 = waitForSavedCaptureEligibility(GameId, v7)

            if not v1 then
                return
            end

            if v10 and GetMomentsCapabilities(false).getCanCreateMoments(false) then
                if not ((a1:getState())[Constants.RoduxKey].MomentsEligibility.byUniverseId[GameId]
                    == true) then
                    triggerDefaultToast(a1, v4, a1_2, v6, a3)
                    return
                end

                v10 = v5

                if FFlagCreateMomentsToast and v5 then
                    v2 = fetchCapturesFromGallery()
                    v10 = findMatchingCapture(v2, v5) or v5
                end

                a1:dispatch(
                    (ToastTriggered(
                        CapturesToastType.CaptureTakenWithMomentsCTA,
                        {captureInfo = v10}
                    ))
                )

                a3(EventNames.CapturesCreateMomentToastViewed)

                return
            end

            triggerDefaultToast(a1, v4, a1_2, v6, a3)

            return
        end

        triggerDefaultToast(a1, v4, a1_2, v6, a3)
    end
end