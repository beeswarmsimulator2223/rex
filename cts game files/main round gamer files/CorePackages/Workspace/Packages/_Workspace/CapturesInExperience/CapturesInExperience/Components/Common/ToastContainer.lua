-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.Common.ToastContainer
-- Decompile time: 21.24 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local Dash = require(Parent.Dash)
local Foundation = require(Parent.Foundation)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local SocialStopwatch = require(Parent.SocialStopwatch)
local UIBlox = require(Parent.UIBlox)
local IconName = Foundation.Enums.IconName
local Images = UIBlox.App.ImageSet.Images
local Toast = UIBlox.App.Dialog.Toast
local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useLocalization = Localization.Hooks.useLocalization
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local CapturesToastType = require(Parent_2.Enums.CapturesToastType)
local CaptureType = require(Parent_2.Enums.CaptureType)
local CarouselOpened = require(Parent_2.Actions.CarouselOpened)
local Constants = require(Parent_2.Constants)
local EventNames = require(Parent_2.Analytics.EventNames)
local ExternalShareSourceType = require(Parent_2.Enums.ExternalShareSourceType)
local getSaveToStoragePermission = require(Parent_2.Utils.getSaveToStoragePermission)
local ShareCapture = require(Parent_2.Thunks.ShareCapture)
local StartMomentsCreationFlow = require(Parent_2.Thunks.StartMomentsCreationFlow)
local ToastVanished = require(Parent_2.Actions.ToastVanished)

require(Parent_2.Types)

local ToastController = require(script.Parent.ToastController)
local FFlagBuildExperienceInGameCaptureToChat = require(Parent.SharedFlags).FFlagBuildExperienceInGameCaptureToChat
local GetMomentsCapabilities = require(Parent.MomentsCommon).Stores.GetMomentsCapabilities
local FFlagCreateMomentsToast = require(Parent_2.Flags.FFlagCreateMomentsToast)
local FFlagCapturesInExpMomentsToastDownloadButton = require(Parent_2.Flags.FFlagCapturesInExpMomentsToastDownloadButton)
local FFlagCapturesInExpMomentsToastShareButton = require(Parent_2.Flags.FFlagCapturesInExpMomentsToastShareButton)
local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent_2.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)
local FFlagCapturesOmitToastContentDuration = require(Parent_2.Flags.FFlagCapturesOmitToastContentDuration)
local FFlagCapturesCarouselMomentsButton = require(Parent_2.Flags.FFlagCapturesCarouselMomentsButton)
local Captures = require(Parent.MomentsCommon).Analytics.FunnelEventNames.CreationIntentSource.Captures
local v1 = true

if (UserInputService:GetPlatform()) ~= Enum.Platform.Windows then
    v1 = (UserInputService:GetPlatform()) == Enum.Platform.OSX
end

local function isVideoCapture(a1)
    -- Line: 90
    -- upvalues: FFlagCapturesInExpMomentsToastDownloadButton (val), FFlagEnableCapturesGalleryRetrievalCoreScript (val)
    -- upvalues: CaptureType (val)
    if not a1 then
        return false
    end

    local captureInfo = a1.captureInfo

    if not captureInfo then
        return false
    end

    if FFlagCapturesInExpMomentsToastDownloadButton and typeof(captureInfo) ~= "table" then
        return captureInfo.CaptureType == Enum.CaptureType.Video
    end

    if FFlagEnableCapturesGalleryRetrievalCoreScript then
        return captureInfo.CaptureType == Enum.CaptureType.Video
    end

    return captureInfo.type == CaptureType.Video
end

local u159 = {}
local CaptureSavedToDevice = CapturesToastType.CaptureSavedToDevice
u159[CaptureSavedToDevice] = {
    toastTitleKey = "captureSavedToDevice",
    iconImage = Images["icons/status/success"],
    onActivated = if not v1 then
        nil
    else
        function(a1, a2, a3)
            -- Line: 115
            -- upvalues: EventNames (val), FFlagCapturesInExpMomentsToastDownloadButton (val)
            -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (val), CaptureType (val)
            local v1
            a1.fireEvent(EventNames.CapturesSavedToDeviceToastOpenButtonActivated)

            if a3 then
                local captureInfo = a3.captureInfo
                v1 = if captureInfo then
                    if not FFlagCapturesInExpMomentsToastDownloadButton then
                        if not FFlagEnableCapturesGalleryRetrievalCoreScript then
                            captureInfo.type == CaptureType.Video
                        else
                            captureInfo.CaptureType == Enum.CaptureType.Video
                    else
                        if typeof(captureInfo) == "table" then
                            if not FFlagEnableCapturesGalleryRetrievalCoreScript then
                                captureInfo.type == CaptureType.Video
                            else
                                captureInfo.CaptureType == Enum.CaptureType.Video
                        else
                            captureInfo.CaptureType == Enum.CaptureType.Video
                else
                    false
            else
                v1 = false
            end

            if v1 then
                game:OpenVideosFolder()
                return
            end

            game:OpenScreenshotsFolder()
        end,
    toastCTAKey = if not v1 then nil else "openInFiles",
}
u159[CapturesToastType.CaptureTaken] = {
    toastCTAKey = "shareAction",
    toastSubtitleKey = "shareCaptureDescription",
    toastTitleKey = "captureSaved",
    iconImage = Images["icons/controls/screenshot"],
    onActivated = function(a1, a2, a3)
        -- Line: 129
        -- upvalues: EventNames (val), FFlagCapturesInExpMomentsToastDownloadButton (val)
        -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (val), CaptureType (val), SocialStopwatch (val)
        -- upvalues: ShareCapture (val), ExternalShareSourceType (val)
        local v1
        a1.fireEvent(EventNames.CapturesShareToastButtonActivated)

        if a3 then
            local captureInfo = a3.captureInfo
            v1 = if captureInfo then
                if not FFlagCapturesInExpMomentsToastDownloadButton then
                    if not FFlagEnableCapturesGalleryRetrievalCoreScript then
                        captureInfo.type == CaptureType.Video
                    else
                        captureInfo.CaptureType == Enum.CaptureType.Video
                else
                    if typeof(captureInfo) == "table" then
                        if not FFlagEnableCapturesGalleryRetrievalCoreScript then
                            captureInfo.type == CaptureType.Video
                        else
                            captureInfo.CaptureType == Enum.CaptureType.Video
                    else
                        captureInfo.CaptureType == Enum.CaptureType.Video
            else
                false
        else
            v1 = false
        end

        if v1 then
            a1.fireEvent(EventNames.CapturesVideoShareToastButtonActivated)
        end

        if a3 and a3.captureInfo then
            if not SocialStopwatch.Stopwatch.get(SocialStopwatch.Events.CaptureShared) then
                SocialStopwatch.Stopwatch.start(SocialStopwatch.Events.CaptureShared)
            end

            a2(ShareCapture(a3.captureInfo, ExternalShareSourceType.Toast))
        end
    end,
}
u159[CapturesToastType.CaptureTakenWithAction] = {
    toastTitleKey = "captureSaved",
    iconImage = Images["icons/controls/screenshot"],
    onActivated = function(a1, a2, a3) -- Line: 149
        if a3 and a3.toastAction and a3.captureInfo then
            a3.toastAction.onActivated(a3.captureInfo)
        end
    end,
}
u159[CapturesToastType.CapturesActivated] = {toastTitleKey = "capturesEnabled", iconImage = Images["icons/status/success"]}
local CaptureTakenWithMomentsCTA = CapturesToastType.CaptureTakenWithMomentsCTA
u159[CaptureTakenWithMomentsCTA] = {duration = if not FFlagCreateMomentsToast then nil else 5}
u159[CapturesToastType.MomentFailed] = {
    toastSubtitleKey = "momentFailedDescription",
    toastTitleKey = "momentFailedTitle",
    iconImage = Images["icons/status/alert"],
}
u159[CapturesToastType.MomentProcessing] = {}
u159[CapturesToastType.VideoCaptureFailed] = {toastTitleKey = "videoCaptureFailed", iconImage = Images["icons/status/alert"]}
u159[CapturesToastType.VideoCaptureInitializationCapturingAlreadyError] = {
    toastTitleKey = "videoCaptureInitializationCapturingAlreadyError",
    iconImage = Images["icons/status/alert"],
}
u159[CapturesToastType.VideoCaptureInitializationNoDeviceSupportError] = {
    toastTitleKey = "videoCaptureInitializationNoDeviceSupportError",
    iconImage = Images["icons/status/alert"],
}
u159[CapturesToastType.VideoCaptureInitializationNoSpaceOnDeviceError] = {
    toastTitleKey = "videoCaptureInitializationNoSpaceOnDeviceError",
    iconImage = Images["icons/status/alert"],
}
u159[CapturesToastType.VideoCaptureInitializationOtherError] = {toastTitleKey = "videoCaptureInitializationOtherError", iconImage = Images["icons/status/alert"]}
u159[CapturesToastType.VideoCaptureOtherError] = {toastTitleKey = "videoCaptureOtherError", iconImage = Images["icons/status/alert"]}
u159[CapturesToastType.ViewCapture] = {
    toastCTAKey = "viewAction",
    toastTitleKey = "captureSaved",
    iconImage = Images["icons/controls/screenshot"],
    onActivated = function(a1, a2) -- Line: 193; upvalues: EventNames (val), CarouselOpened (val)
        a1.fireEvent(EventNames.CapturesViewToastButtonActivated)
        a2(CarouselOpened(1))
    end,
}

local function v2(a1)
    -- Line: 206
    -- upvalues: useAnalytics (val), useDispatch (val), useLocalization (val), useSelector (val), Constants (val)
    -- upvalues: React (val), CapturesToastType (val), u159 (val), ToastVanished (val)
    -- upvalues: FFlagBuildExperienceInGameCaptureToChat (val), Dash (val), FFlagCapturesOmitToastContentDuration (val)
    -- upvalues: GetMomentsCapabilities (val), FFlagCreateMomentsToast (val)
    -- upvalues: FFlagCapturesInExpMomentsToastShareButton (val), IconName (val), SocialStopwatch (val)
    -- upvalues: ShareCapture (val), ExternalShareSourceType (val), EventNames (val), ToastController (val)
    -- upvalues: HttpService (val), StartMomentsCreationFlow (val), FFlagCapturesCarouselMomentsButton (val)
    -- upvalues: Captures (val), FFlagCapturesInExpMomentsToastDownloadButton (val), getSaveToStoragePermission (val)
    -- upvalues: Toast (val)
    -- types: a1: table
    local v1, v2, v3
    local u2 = useAnalytics()
    local u4 = useDispatch()
    local u27 = useLocalization({
        captureSaved = "Feature.Captures.Toast.CaptureSaved",
        captureSavedToDevice = "Feature.Captures.Toast.CaptureSavedToDevice",
        capturesEnabled = "Feature.Captures.Toast.CapturesEnabled",
        createAction = "Feature.Captures.Action.Create",
        discoverPostWatch = "Feature.Captures.Description.DiscoverPostWatch",
        momentFailedDescription = "Feature.Moments.Label.MomentFailedToPostBody",
        momentFailedTitle = "Feature.Moments.Label.MomentFailedToPostTitle",
        momentProcessingDescription = "Feature.Captures.Description.MomentProcessing",
        momentProcessingTitle = "Feature.Captures.Toast.MomentProcessing",
        momentsTitle = "Feature.Captures.Toast.CreateMoment2",
        openInFiles = "Feature.Captures.Action.OpenInFiles",
        shareAction = "Feature.Captures.Action.Share",
        shareCaptureDescription = "Feature.Captures.Description.ShareCTA",
        videoCaptureFailed = "Feature.Captures.Toast.VideoCaptureFailed",
        videoCaptureInitializationCapturingAlreadyError = "Feature.Captures.Toast.VideoCaptureInitializationCapturingAlreadyError",
        videoCaptureInitializationNoDeviceSupportError = "Feature.Captures.Toast.VideoCaptureInitializationNoDeviceSupportError",
        videoCaptureInitializationNoSpaceOnDeviceError = "Feature.Captures.Toast.VideoCaptureInitializationNoSpaceOnDeviceError",
        videoCaptureInitializationOtherError = "Feature.Captures.Toast.VideoCaptureInitializationOtherError",
        videoCaptureOtherError = "Feature.Captures.Toast.VideoCaptureOtherError",
        viewAction = "Feature.Captures.Action.ViewCapture",
    })
    local u30 = useSelector(function(a1) -- Line: 233; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].Toast.ToastType
    end)
    local u33 = useSelector(function(a1) -- Line: 237; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].Toast.ToastConfig
    end)
    local v4 = useSelector(function(a1) -- Line: 241; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].Toast.IsDismissed
    end)
    local u40 = React.useCallback(function(a1) -- Line: 245; upvalues: u27 (val)
        if a1 then
            return u27[a1]
        end

        return nil
    end)
    local v5 = {u30, u33}
    local u47 = React.useMemo(
        function()
            -- Line: 252
            -- upvalues: u30 (val), CapturesToastType (upval), u159 (upval), u4 (val), ToastVanished (upval), u2 (val)
            -- upvalues: u33 (val), Constants (upval), u40 (val), FFlagBuildExperienceInGameCaptureToChat (upval)
            -- upvalues: Dash (upval)
            if u30 == CapturesToastType.None then
                return nil
            end

            local u6 = u159[u30]
            local u7 = u30
            local v1 = nil

            if u6.onActivated then
                function v1()
                    -- Line: 268
                    -- upvalues: u6 (val), u2 (upval), u4 (upval), u33 (upval), u7 (val), u30 (upval)
                    -- upvalues: ToastVanished (upval)
                    u6.onActivated(u2, u4, u33)

                    if u7 == u30 then
                        u4(ToastVanished())
                    end
                end
            end

            local duration = u6.duration or Constants.ToastDuration
            local text = u40(u6.toastCTAKey)

            if FFlagBuildExperienceInGameCaptureToChat and u33 and u33.toastAction then
                text = u33.toastAction.text
            end

            return Dash.join(
                u6,
                {
                    buttonText = text,
                    duration = duration,
                    onActivated = v1,
                    onDismissed = function() -- Line: 260; upvalues: u7 (val), u30 (upval), u4 (upval), ToastVanished (upval)
                        if u7 == u30 then
                            u4(ToastVanished())
                        end
                    end,
                    toastCTAKey = Dash.None,
                    toastSubtitle = u40(u6.toastSubtitleKey),
                    toastSubtitleKey = Dash.None,
                    toastTitle = u40(u6.toastTitleKey),
                    toastTitleKey = Dash.None,
                }
            )
        end,
        v5
    )

    if not FFlagCapturesOmitToastContentDuration then
        v3 = nil
    else
        local v6 = {u47}
        v3 = React.useMemo(
            function() -- Line: 297; upvalues: u47 (val), Dash (upval)
                if u47 == nil then
                    return nil
                end

                return Dash.join(
                    u47,
                    {duration = Dash.None}
                )
            end,
            v6
        )
    end

    if not u47 then
        return nil
    end

    if u30 == CapturesToastType.CaptureTakenWithMomentsCTA
        and not GetMomentsCapabilities(false).getCanCreateMoments(false) then
        return nil
    end

    if not FFlagCreateMomentsToast then
        local createElement_7 = React.createElement
        local Fragment_3 = React.Fragment
        v1 = {}
        local createElement_8 = React.createElement
        v2 = {duration = u47.duration, show = not v4}
        v2.toastContent = if not FFlagCapturesOmitToastContentDuration then
            u47
        else
            if not v3 then u47 else v3
        v1[u30] = (createElement_8(Toast, v2))

        return createElement_7(
            Fragment_3,
            {},
            v1
        )
    end

    if u30 == CapturesToastType.CaptureTakenWithMomentsCTA then
        v5 = nil

        if FFlagCapturesInExpMomentsToastShareButton and a1.enableShareCaptureCTA then
            v5 = {
                icon = IconName.ArrowUpFromLandscapeRectangle,
                onActivated = function()
                    -- Line: 324
                    -- upvalues: u33 (val), SocialStopwatch (upval), u4 (val), ShareCapture (upval)
                    -- upvalues: ExternalShareSourceType (upval), u2 (val), EventNames (upval)
                    if u33 and u33.captureInfo then
                        if not SocialStopwatch.Stopwatch.get(SocialStopwatch.Events.CaptureShared) then
                            SocialStopwatch.Stopwatch.start(SocialStopwatch.Events.CaptureShared)
                        end

                        u4(ShareCapture(u33.captureInfo, ExternalShareSourceType.Toast))
                    end

                    u2.fireEvent(EventNames.CapturesCreateMomentToastShareActivated)
                end,
            }
        end

        return React.createElement(
            ToastController,
            {
                icon = "icons/brands/moments_large",
                title = u40("momentsTitle"),
                text = u40("discoverPostWatch"),
                actionText = u40("createAction"),
                onAction = function()
                    -- Line: 341
                    -- upvalues: u33 (val), HttpService (upval), u4 (val), StartMomentsCreationFlow (upval), u2 (val)
                    -- upvalues: EventNames (upval), FFlagCapturesCarouselMomentsButton (upval), Captures (upval)
                    if u33 and u33.captureInfo then
                        local v1 = HttpService:GenerateGUID(false)
                        u4(StartMomentsCreationFlow(u33.captureInfo, v1))

                        u2.fireEvent(
                            EventNames.XExpMomentCreationStarted,
                            {
                                creationSessionId = v1,
                                source = if not FFlagCapturesCarouselMomentsButton then nil else Captures,
                            }
                        )
                    end

                    u2.fireEvent(EventNames.CapturesCreateMomentToastButtonActivated)
                end,
                iconAction = if v5 then
                    v5
                else
                    if not FFlagCapturesInExpMomentsToastDownloadButton then
                        nil
                    else
                        {
                            icon = IconName.ArrowDownToLine,
                            onActivated = function()
                                -- Line: 356
                                -- upvalues: u33 (val), getSaveToStoragePermission (upval), u4 (val), u2 (val)
                                -- upvalues: EventNames (upval)
                                if u33 and u33.captureInfo then
                                    getSaveToStoragePermission(
                                        {u33.captureInfo},
                                        nil,
                                        u4
                                    )
                                end

                                u2.fireEvent(EventNames.CapturesCreateMomentToastDownloadActivated)
                            end,
                        },
                onDismissed = function() -- Line: 364; upvalues: u4 (val), ToastVanished (upval)
                    u4(ToastVanished())
                end,
                duration = u47.duration,
                show = not v4,
            }
        )
    end

    if u30 == CapturesToastType.MomentProcessing then
        return React.createElement(
            ToastController,
            {
                icon = "icons/brands/moments_large",
                title = u40("momentProcessingTitle"),
                text = u40("momentProcessingDescription"),
                onDismissed = function() -- Line: 375; upvalues: u4 (val), ToastVanished (upval)
                    u4(ToastVanished())
                end,
                duration = u47.duration,
                show = not v4,
            }
        )
    end

    if u30 == CapturesToastType.MomentFailed then
        local createElement_3 = React.createElement
        local Fragment = React.Fragment
        v1 = {}
        v1[u30] = (React.createElement(
            ToastController,
            {
                icon = "icons/brands/moments_large",
                title = u40("momentFailedTitle"),
                text = u40("momentFailedDescription"),
                onDismissed = function() -- Line: 388; upvalues: u4 (val), ToastVanished (upval)
                    u4(ToastVanished())
                end,
                duration = u47.duration,
                show = not v4,
            }
        ))

        return createElement_3(
            Fragment,
            {},
            v1
        )
    end

    local createElement_5 = React.createElement
    local Fragment_2 = React.Fragment
    v1 = {}
    local createElement_6 = React.createElement
    v2 = {duration = u47.duration, show = not v4}
    v2.toastContent = if not FFlagCapturesOmitToastContentDuration then
        u47
    else
        if not v3 then u47 else v3
    v1[u30] = (createElement_6(Toast, v2))

    return createElement_5(
        Fragment_2,
        {},
        v1
    )
end

if FFlagCapturesInExpMomentsToastShareButton then
    v2 = require(Parent_2.App.CapturesPolicy).connect(function(a1) -- Line: 421
        return {enableShareCaptureCTA = a1.enableShareCaptureCTA()}
    end)(v2)
end

return v2