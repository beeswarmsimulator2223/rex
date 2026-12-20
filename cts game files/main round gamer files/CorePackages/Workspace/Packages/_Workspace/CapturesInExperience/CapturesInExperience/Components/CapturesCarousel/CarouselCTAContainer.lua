-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CapturesCarousel.CarouselCTAContainer
-- Decompile time: 23.89 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local Signals = require(Parent.Signals)
local SocialStopwatch = require(Parent.SocialStopwatch)
local UIBlox = require(Parent.UIBlox)
local GetMomentsCapabilities = MomentsCommon.Stores.GetMomentsCapabilities
local IconButton = UIBlox.App.Button.IconButton
local Images = UIBlox.App.ImageSet.Images
local useStyle = UIBlox.Core.Style.useStyle
local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useRef = React.useRef
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local canCreateMoments = require(Parent_2.Utils.canCreateMoments)
local CapturesPolicy = require(Parent_2.App.CapturesPolicy)
local CaptureType = require(Parent_2.Enums.CaptureType)
local CheckMomentsEligibility = require(Parent_2.Thunks.CheckMomentsEligibility)
local Constants = require(Parent_2.Constants)
local DeleteWarningModalOpened = require(Parent_2.Actions.DeleteWarningModalOpened)
local EventNames = require(Parent_2.Analytics.EventNames)
local ExternalShareSourceType = require(Parent_2.Enums.ExternalShareSourceType)
local getIsDeleteWarningModalOptedOut = require(Parent_2.Utils.getIsDeleteWarningModalOptedOut)
local getCaptureObject = require(Parent_2.Utils.getCaptureObject)
local getSaveToStoragePermission = require(Parent_2.Utils.getSaveToStoragePermission)
local isEligibleForMoments = require(Parent_2.Utils.isEligibleForMoments)
local ShareCapture = require(Parent_2.Thunks.ShareCapture)
local StartMomentsCreationFlow = require(Parent_2.Thunks.StartMomentsCreationFlow)

require(Parent_2.Types)

local FFlagEnableCapturesGalleryRetrievalCoreScript = require(Parent_2.Flags.FFlagEnableCapturesGalleryRetrievalCoreScript)
local FFlagCapturesCarouselMomentsButton = require(Parent_2.Flags.FFlagCapturesCarouselMomentsButton)
local FFlagCreateMomentsToast = require(Parent_2.Flags.FFlagCreateMomentsToast)
local FIntMomentsInExperienceMinCaptureSeconds = require(Parent_2.Flags.FIntMomentsInExperienceMinCaptureSeconds)
local u122 = UDim.new(0.12, 0)
local u126 = UDim2.fromOffset(36, 36)
local u130 = UDim.new(0, 8)
local CapturesCarousel = MomentsCommon.Analytics.FunnelEventNames.CreationIntentSource.CapturesCarousel
local u135 = {0, -1, 1}

local function canCreateMomentFromCapture(a1) -- Line: 65; upvalues: FIntMomentsInExperienceMinCaptureSeconds (val)
    if a1 == nil then
        return false
    end

    if a1.CaptureType ~= Enum.CaptureType.Video then
        return true
    end

    local TimeLength = a1.TimeLength
    local v1 = false

    if type(TimeLength) == "number" then
        v1 = FIntMomentsInExperienceMinCaptureSeconds <= TimeLength
    end

    return v1
end

return (CapturesPolicy.connect(function(a1) -- Line: 379
    return {enableShareCaptureCTA = a1.enableShareCaptureCTA()}
end)(function(a1)
    -- Line: 78
    -- upvalues: useAnalytics (val), useDispatch (val), useStyle (val), useRef (val), useSelector (val), Constants (val)
    -- upvalues: FFlagCapturesCarouselMomentsButton (val), FFlagCreateMomentsToast (val), React (val)
    -- upvalues: canCreateMoments (val), Signals (val), GetMomentsCapabilities (val), u135 (val), getCaptureObject (val)
    -- upvalues: FIntMomentsInExperienceMinCaptureSeconds (val), CheckMomentsEligibility (val)
    -- upvalues: isEligibleForMoments (val), getSaveToStoragePermission (val)
    -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (val), CaptureType (val), EventNames (val)
    -- upvalues: SocialStopwatch (val), ShareCapture (val), ExternalShareSourceType (val)
    -- upvalues: StartMomentsCreationFlow (val), CapturesCarousel (val), getIsDeleteWarningModalOptedOut (val)
    -- upvalues: DeleteWarningModalOpened (val), u130 (val), u122 (val), IconButton (val), Images (val), u126 (val)
    -- types: a1: table
    local v1, v2, v3
    local u2 = useAnalytics()
    local u4 = useDispatch()
    local v4 = useStyle()
    local u9 = useRef(0)
    local u12 = useSelector(function(a1) -- Line: 85; upvalues: Constants (upval)
        local SelectedCaptureIndex = a1[Constants.RoduxKey].Carousel.SelectedCaptureIndex
        return a1[Constants.RoduxKey].Captures[SelectedCaptureIndex]
    end)
    local v5 = FFlagCapturesCarouselMomentsButton and FFlagCreateMomentsToast
    local u19 = if not v5 then
        nil
    else
        useSelector(function(a1) -- Line: 95; upvalues: Constants (upval)
            return a1[Constants.RoduxKey].Captures
        end)
    local u24 = if not v5 then
        nil
    else
        useSelector(function(a1) -- Line: 102; upvalues: Constants (upval)
            return a1[Constants.RoduxKey].Carousel.SelectedCaptureIndex
        end)
    local u33 = false

    if v5 then
        local v6
        v6, v2 = React.useState(function() -- Line: 115; upvalues: canCreateMoments (upval)
            return canCreateMoments()
        end)
        u33 = v6
        local u34 = v2

        React.useEffect(
            function()
                -- Line: 119
                -- upvalues: Signals (upval), GetMomentsCapabilities (upval), u34 (ref), canCreateMoments (upval)
                return Signals.createEffect(function(a1)
                    -- Line: 120
                    -- upvalues: GetMomentsCapabilities (upval), u34 (upval), canCreateMoments (upval)
                    GetMomentsCapabilities(a1).getCanCreateMoments(a1)
                    u34(canCreateMoments())
                end)
            end,
            {}
        )
    end

    if v5 then
        v2 = {u19, u24, u33, u4}
        React.useEffect(
            function()
                -- Line: 135
                -- upvalues: u19 (val), u24 (val), u33 (ref), u135 (upval), getCaptureObject (upval)
                -- upvalues: FIntMomentsInExperienceMinCaptureSeconds (upval), u4 (val), CheckMomentsEligibility (upval)
                if u19 ~= nil and u24 ~= nil and u33 then
                    local TimeLength, v1, v2, v3

                    if u19[u24] == nil then
                        return
                    end

                    local v4 = {}
                    local v5 = nil
                    local v6 = nil

                    for i, j in u135, v5, v6 do
                        v1 = u19[u24 + j]
                        v2 = if not v1 then nil else getCaptureObject(v1)

                        if v2 then
                            if v2 == nil then
                                v3 = false
                            elseif v2.CaptureType == Enum.CaptureType.Video then
                                TimeLength = v2.TimeLength
                                v3 = false

                                if type(TimeLength) == "number" then
                                    v3 = FIntMomentsInExperienceMinCaptureSeconds <= TimeLength
                                end
                            else
                                v3 = true
                            end

                            if v3 and not v4[v2.SourceUniverseId] then
                                v4[v2.SourceUniverseId] = true
                                u4(CheckMomentsEligibility(v2.SourceUniverseId))
                            end
                        end
                    end
                end
            end,
            v2
        )
    end

    if not v5 then
        v1 = nil
    else
        v2 = {u12}
        v1 = React.useMemo(
            function() -- Line: 165; upvalues: u12 (val), getCaptureObject (upval)
                if u12 == nil then
                    return nil
                end

                return getCaptureObject(u12)
            end,
            v2
        )
    end

    local SourceUniverseId = if not v1 then nil else v1.SourceUniverseId
    local u87 = if not (if not v5 then
        false
    else
        useSelector(function(a1)
            -- Line: 178
            -- upvalues: SourceUniverseId (val), isEligibleForMoments (upval), Constants (upval)
            if SourceUniverseId == nil then
                return false
            end

            return isEligibleForMoments(a1[Constants.RoduxKey].MomentsEligibility, SourceUniverseId)
        end)) then
        nil
    else
        v1
    local useCallback = React.useCallback
    local v7 = {a1.isDisabled}
    local u111 = useCallback(
        function() -- Line: 189; upvalues: a1 (val), u9 (val)
            if a1.isDisabled or DateTime.now().UnixTimestampMillis - u9.current < 500 then
                return true
            end

            return false
        end,
        v7
    )
    local u116 = React.useCallback(
        function() -- Line: 203; upvalues: u9 (val)
            u9.current = DateTime.now().UnixTimestampMillis
        end,
        {}
    )
    local useCallback_3 = React.useCallback
    local v8 = {u12, u111, u116, a1.openPermissionModal}
    v7 = useCallback_3(
        function()
            -- Line: 208
            -- upvalues: u111 (val), getSaveToStoragePermission (upval)
            -- upvalues: FFlagEnableCapturesGalleryRetrievalCoreScript (upval), u12 (val), a1 (val), u4 (val)
            -- upvalues: u116 (val), CaptureType (upval), u2 (val), EventNames (upval)
            if u111() then
                return
            end

            getSaveToStoragePermission(
                if not FFlagEnableCapturesGalleryRetrievalCoreScript then u12 else {u12},
                a1.openPermissionModal,
                u4
            )

            u116()

            if if not FFlagEnableCapturesGalleryRetrievalCoreScript then
                u12.type == CaptureType.Video
            else
                u12.CaptureType == Enum.CaptureType.Video then
                u2.fireEvent(EventNames.CapturesCarouselVideoSaveToExternalStorageActivated)
                return
            end

            u2.fireEvent(EventNames.CapturesCarouselSaveToExternalStorageActivated)
        end,
        v8
    )
    local useCallback_4 = React.useCallback
    local v9 = {u12, a1.isDisabled, u111, u116}
    local v10 = useCallback_4(
        function()
            -- Line: 230
            -- upvalues: u111 (val), u116 (val), FFlagEnableCapturesGalleryRetrievalCoreScript (upval), u12 (val)
            -- upvalues: CaptureType (upval), u2 (val), EventNames (upval), SocialStopwatch (upval), u4 (val)
            -- upvalues: ShareCapture (upval), ExternalShareSourceType (upval)
            if u111() then
                return
            end

            u116()

            if not (if not FFlagEnableCapturesGalleryRetrievalCoreScript then
                u12.type == CaptureType.Video
            else
                u12.CaptureType == Enum.CaptureType.Video) then
                u2.fireEvent(EventNames.CapturesCarouselShareActivated)
            else
                u2.fireEvent(EventNames.CapturesCarouselVideoShareActivated)
            end

            if SocialStopwatch.Stopwatch.get(SocialStopwatch.Events.CaptureShared) == nil then
                SocialStopwatch.Stopwatch.start(SocialStopwatch.Events.CaptureShared)
            end

            u4(ShareCapture(u12, ExternalShareSourceType.CapturesCarousel))
        end,
        v9
    )

    if not v5 then
        v8 = nil
    else
        local useCallback_5 = React.useCallback
        local v11 = {u87, u111, u116, u2.fireEvent, u4}
        v8 = useCallback_5(
            function()
                -- Line: 257
                -- upvalues: u87 (val), u111 (val), u116 (val), u4 (val), StartMomentsCreationFlow (upval)
                -- upvalues: CapturesCarousel (upval), u2 (val), EventNames (upval)
                if u87 ~= nil and not u111() then
                    u116()

                    local v1 = (game:GetService("HttpService")):GenerateGUID(false)
                    u4(StartMomentsCreationFlow(u87, v1, CapturesCarousel))

                    u2.fireEvent(
                        EventNames.XExpMomentCreationStarted,
                        {creationSessionId = v1, source = CapturesCarousel}
                    )

                    u2.fireEvent(EventNames.CapturesCarouselCreateMomentActivated)
                end
            end,
            v11
        )
    end

    local useCallback_6 = React.useCallback
    local v12 = {u12, a1.deleteItem, a1.isDisabled, u111, u116}
    v9 = useCallback_6(
        function()
            -- Line: 276
            -- upvalues: u111 (val), u116 (val), FFlagEnableCapturesGalleryRetrievalCoreScript (upval), u12 (val)
            -- upvalues: CaptureType (upval), u2 (val), EventNames (upval), getIsDeleteWarningModalOptedOut (upval)
            -- upvalues: a1 (val), u4 (val), DeleteWarningModalOpened (upval)
            if u111() then
                return
            end

            u116()

            if not (if not FFlagEnableCapturesGalleryRetrievalCoreScript then
                u12.type == CaptureType.Video
            else
                u12.CaptureType == Enum.CaptureType.Video) then
                u2.fireEvent(EventNames.CapturesDeleteActivatedInCarousel)
            else
                u2.fireEvent(EventNames.CapturesVideoDeleteActivatedInCarousel)
            end

            if not getIsDeleteWarningModalOptedOut() then
                u4(DeleteWarningModalOpened())
                return
            end

            assert(a1.deleteItem ~= nil, "props.deleteItem should not be nil")
            a1.deleteItem()
        end,
        v12
    )
    local createElement = React.createElement
    local v13 = {
        BorderSizePixel = 0,
        AutomaticSize = Enum.AutomaticSize.None,
        BackgroundColor3 = v4.Theme.BackgroundContrast.Color,
        BackgroundTransparency = v4.Theme.BackgroundContrast.Transparency,
        LayoutOrder = a1.LayoutOrder,
        Size = UDim2.new(1, 0, 0, a1.height),
        ZIndex = a1.ZIndex,
    }
    local v14 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = u130}
        ),
    }
    v14.UIPadding = React.createElement(
        "UIPadding",
        {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)}
    )
    v14.Layout = React.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            Padding = u122,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Center,
        }
    )

    if not FFlagCapturesCarouselMomentsButton or not v8 or not u87 then
        v3 = nil
    else
        local v15

        if u87 == nil then
            v15 = false
        elseif u87.CaptureType == Enum.CaptureType.Video then
            local TimeLength = u87.TimeLength
            v15 = false

            if type(TimeLength) == "number" then
                v15 = FIntMomentsInExperienceMinCaptureSeconds <= TimeLength
            end
        else
            v15 = true
        end

        v3 = if not v15 then
            nil
        else
            React.createElement(
                IconButton,
                {
                    layoutOrder = 0,
                    showBackground = false,
                    backgroundColor = v4.Theme.BackgroundUIContrast,
                    icon = Images["icons/brands/moments"],
                    onActivated = v8,
                    size = u126,
                }
            )
    end

    v14.CreateMomentButton = v3

    if not FFlagEnableCapturesGalleryRetrievalCoreScript then end

    v14.SaveButton = (React.createElement(
        IconButton,
        {
            layoutOrder = 1,
            showBackground = false,
            backgroundColor = v4.Theme.BackgroundUIContrast,
            icon = Images["icons/actions/download_medium"],
            onActivated = v7,
            size = u126,
        }
    ))
    local enableShareCaptureCTA = a1.enableShareCaptureCTA
        and React.createElement(
            IconButton,
            {
                layoutOrder = 2,
                showBackground = false,
                backgroundColor = v4.Theme.BackgroundUIContrast,
                icon = Images["icons/actions/share"],
                onActivated = v10,
                size = u126,
            }
        )
    v14.ShareButton = enableShareCaptureCTA
    v14.DeleteButton = React.createElement(
        IconButton,
        {
            layoutOrder = 4,
            showBackground = false,
            icon = Images["icons/actions/edit/delete"],
            onActivated = v9,
            size = u126,
        }
    )

    return (createElement("Frame", v13, v14))
end))