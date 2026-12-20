-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CoreUI.CaptureControlsView
-- Decompile time: 23.58 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local CaptureService = game:GetService("CaptureService")
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local Foundation = require(Parent.Foundation)
local IXPServiceWrapper = require(Parent.IXPServiceWrapper).IXPServiceWrapper
local Localization = require(Parent.Localization)
local SocialStopwatch = require(Parent.SocialStopwatch)
local Icon = Foundation.Icon
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local Image = Foundation.Image
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local Tooltip = Foundation.Tooltip
local View = Foundation.View
local GalleryButtonContent = require(Parent_2.Components.CoreUI.GalleryButtonContent)
local VideoCaptureControl = require(Parent_2.Components.CoreUI.VideoCaptureControl)
local VoiceChatIndicator = require(Parent_2.Components.CoreUI.VoiceChatIndicator)
local CapturesContext = require(Parent_2.Context.CapturesContext)
local CapturesPolicy = require(Parent_2.App.CapturesPolicy)
local CarouselOpened = require(Parent_2.Actions.CarouselOpened)
local Constants = require(Parent_2.Constants)
local EventNames = require(Parent_2.Analytics.EventNames)
local GetLatestCaptureStore = require(Parent_2.Stores.GetLatestCaptureStore)
local TakeCapture = require(Parent_2.Thunks.TakeCapture)
local findCaptureIndex = require(Parent_2.Utils.findCaptureIndex)
local SnapDirection = require(Parent_2.Enums.SnapDirection)
local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local useCallback = React.useCallback
local useCaptureControlsController = require(Parent_2.Hooks.useCaptureControlsController)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useEffect = React.useEffect
local useLocalization = Localization.Hooks.useLocalization
local usePlayShutterSound = require(Parent_2.Hooks.usePlayShutterSound)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useLatestCapture = require(Parent_2.Hooks.useLatestCapture)
local useSystemMenuDetection = require(Parent_2.Hooks.useSystemMenuDetection)
local useTokens = Foundation.Hooks.useTokens
local useTopbarInset = require(Parent_2.Hooks.useTopbarInset)
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local u136 = game:DefineFastFlag("DebugOverrideCaptureControlsVideoGuacPolicy", false)
local FStringSocialCaptureIXPLayer = require(Parent.SharedFlags).FStringSocialCaptureIXPLayer
local FFlagKeepSideSheetOpenBesideMenu = require(Parent.SharedFlags).FFlagKeepSideSheetOpenBesideMenu
local FFlagCapturesControlsUseBuilderIcons = require(Parent_2.Flags.FFlagCapturesControlsUseBuilderIcons)
local FFlagCapturesControlsGalleryButton = require(Parent_2.Flags.FFlagCapturesControlsGalleryButton)
local FFlagCapturesDragAreaExpandHorizontal = require(Parent_2.Flags.FFlagCapturesDragAreaExpandHorizontal)
local FFlagCapturesDragAreaExpandVertical = require(Parent_2.Flags.FFlagCapturesDragAreaExpandVertical)
local FFlagCapturesEntrypointDraggedEvent = require(Parent_2.Flags.FFlagCapturesEntrypointDraggedEvent)
local u166 = if not FFlagCapturesControlsGalleryButton then "size-1200-1200" else "size-1000-1000"
local FrameCameraCenter = if not FFlagCapturesControlsUseBuilderIcons then
    "icons/controls/screenCapture"
else
    IconName.FrameCameraCenter
local Large = if not FFlagCapturesControlsUseBuilderIcons then nil else IconSize.Large
local u176 = {}
u176[SnapDirection.Bottom] = PopoverSide.Top
u176[SnapDirection.Left] = PopoverSide.Right
u176[SnapDirection.Right] = PopoverSide.Left
u176[SnapDirection.Top] = PopoverSide.Bottom

return (CapturesPolicy.connect(function(a1) -- Line: 366; upvalues: CaptureService (val), u136 (val)
    return {
        hasVideoCaptureCapability = a1.hasVideoCaptureCapability() and CaptureService:CanCaptureVideo() or u136,
    }
end)(function(a1)
    -- Line: 89
    -- upvalues: useAnalytics (val), useDispatch (val), useLocalization (val), FFlagCapturesControlsGalleryButton (val)
    -- upvalues: useTokens (val), React (val), CapturesContext (val), useSystemMenuDetection (val)
    -- upvalues: useLatestCapture (val), useSelector (val), Constants (val), useTopbarInset (val), useEffect (val)
    -- upvalues: IXPServiceWrapper (val), FStringSocialCaptureIXPLayer (val), usePlayShutterSound (val)
    -- upvalues: FFlagCapturesDragAreaExpandHorizontal (val), FFlagCapturesDragAreaExpandVertical (val)
    -- upvalues: useScreenSize (val), FFlagCapturesEntrypointDraggedEvent (val), EventNames (val)
    -- upvalues: useCaptureControlsController (val), useCallback (val), SocialStopwatch (val), TakeCapture (val)
    -- upvalues: GetLatestCaptureStore (val), findCaptureIndex (val), CarouselOpened (val), GalleryButtonContent (val)
    -- upvalues: View (val), FFlagKeepSideSheetOpenBesideMenu (val), Foundation (val), VideoCaptureControl (val)
    -- upvalues: u176 (val), u166 (val), Tooltip (val), PopoverAlign (val), Icon (val), FrameCameraCenter (val)
    -- upvalues: Large (val), VoiceChatIndicator (val), FFlagCapturesControlsUseBuilderIcons (val), IconName (val)
    -- upvalues: Image (val)
    -- types: a1: table
    local v1, v2, v3, v4
    local u2 = useAnalytics()
    local u4 = useDispatch()
    local v5 = useLocalization({
        captureScreenshot = "Feature.Captures.Title.CaptureScreenshotTooltip",
        gallery = if not FFlagCapturesControlsGalleryButton then nil else "Feature.Captures.Title.Gallery",
    })
    local u15 = useTokens()
    local openGallery = if not FFlagCapturesControlsGalleryButton then
        nil
    else
        React.useContext(CapturesContext).openGallery
    local v6 = if not FFlagCapturesControlsGalleryButton then false else useSystemMenuDetection()
    local u30 = if not FFlagCapturesControlsGalleryButton then nil else useLatestCapture()
    local u35 = if not FFlagCapturesControlsGalleryButton then
        nil
    else
        useSelector(function(a1) -- Line: 103; upvalues: Constants (upval)
            return a1[Constants.RoduxKey].Captures
        end)
    local u37 = useTopbarInset()
    local u40 = useSelector(function(a1) -- Line: 110; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].IsActive
    end)
    local v7 = useSelector(function(a1) -- Line: 114; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].IsVideoCaptureActive.status
    end)
    local v8 = {u40}

    useEffect(
        function() -- Line: 118; upvalues: u40 (val), IXPServiceWrapper (upval), FStringSocialCaptureIXPLayer (upval)
            if u40 then
                IXPServiceWrapper:LogFlagLinkedUserLayerExposure(FStringSocialCaptureIXPLayer)
            end
        end,
        v8
    )

    local u50 = usePlayShutterSound()
    local v9 = {u37, u15}
    local v10 = React.useMemo(
        function() -- Line: 126; upvalues: u37 (val), u15 (val), FFlagCapturesDragAreaExpandHorizontal (upval)
            return Vector2.new(u37.Min.X - u15.Padding.Small + (if not FFlagCapturesDragAreaExpandHorizontal then 0 else u15.Padding.Large), u37.Height - u15.Padding.XSmall - u15.Padding.XXSmall)
        end,
        v9
    )
    local u65 = if not FFlagCapturesDragAreaExpandVertical then nil else useScreenSize()

    if not FFlagCapturesDragAreaExpandVertical then
        v9 = nil
    else
        v2 = {u37, u15, u65}
        v9 = React.useMemo(
            function()
                -- Line: 144
                -- upvalues: u65 (val), u37 (val), u15 (val), FFlagCapturesDragAreaExpandHorizontal (upval)
                if u65 ~= nil and not (u65.X <= u37.Max.X) then
                    local v1 = u37.Max.X + u15.Padding.Small - u15.Padding.Large
                    return v1
                        - (if not FFlagCapturesDragAreaExpandHorizontal then u15.Padding.Large else 0)
                end

                return nil
            end,
            v2
        )
    end

    if not FFlagCapturesEntrypointDraggedEvent then
        v1 = nil
    else
        local useCallback_2 = React.useCallback
        local v11 = {u2.fireEvent}
        v1 = useCallback_2(
            function() -- Line: 157; upvalues: u2 (val), EventNames (upval)
                u2.fireEvent(EventNames.CapturesEntrypointDragged)
            end,
            v11
        )
    end

    v2 = useCaptureControlsController(u40, v10, v9, v1)
    local dragContainerRef = v2.dragContainerRef
    local dragDetectorRef = v2.dragDetectorRef
    local dragItemAnchorPointBinding = v2.dragItemAnchorPointBinding
    local dragItemPositionBinding = v2.dragItemPositionBinding
    local dragItemRef = v2.dragItemRef
    local isItemHorizontal = v2.isItemHorizontal
    local screenshotButtonRef = v2.screenshotButtonRef
    local snapDirection = v2.snapDirection
    local v12 = {u40}

    useEffect(
        function() -- Line: 174; upvalues: u40 (val), u2 (val), EventNames (upval)
            if u40 then
                u2.fireEvent(EventNames.CapturesEntrypointViewed)
            end
        end,
        v12
    )

    v12 = {u50}
    local v13 = useCallback(
        function()
            -- Line: 180
            -- upvalues: SocialStopwatch (upval), u2 (val), EventNames (upval), u50 (val), u4 (val), TakeCapture (upval)
            if not SocialStopwatch.Stopwatch.get(SocialStopwatch.Events.CaptureTaken) then
                SocialStopwatch.Stopwatch.start(SocialStopwatch.Events.CaptureTaken)
            end

            u2.fireEvent(EventNames.CapturesEntrypointActivated)
            u50()
            u4(TakeCapture())
        end,
        v12
    )

    if not FFlagCapturesControlsGalleryButton then
        v3 = nil
    else
        local v14 = {openGallery, u30, u35, u2.fireEvent, u4}
        v3 = useCallback(
            function()
                -- Line: 193
                -- upvalues: GetLatestCaptureStore (upval), u2 (val), EventNames (upval), u30 (val), openGallery (val)
                -- upvalues: u35 (val), findCaptureIndex (upval), u4 (val), CarouselOpened (upval)
                local v1 = GetLatestCaptureStore(false).getLatestCaptureFilePath(false)
                u2.fireEvent(
                    EventNames.CapturesControlsGalleryButtonClicked,
                    {galleryButtonContent = if not u30 then "Icon" else "Thumbnail"}
                )

                if openGallery() and u30 ~= nil and u35 ~= nil then
                    local v2 = findCaptureIndex(u35, u30, v1)

                    if v2 then
                        u2.fireEvent(EventNames.CapturesCarouselOpened)
                        u4(CarouselOpened(v2))
                    end
                end
            end,
            v14
        )
    end

    v12 = if not FFlagCapturesControlsGalleryButton then
        nil
    else
        React.createElement(
            GalleryButtonContent,
            {latestCapture = u30}
        )
    local createElement_2 = React.createElement
    local v15 = {
        Position = UDim2.fromOffset(0, -u37.Height),
        Size = UDim2.new(1, 0, 1, u37.Height),
    }
    v15.Visible = if not FFlagKeepSideSheetOpenBesideMenu then
        nil
    else
        if not a1.isHidden then nil else if v7 then nil else false
    v15.tag = if not FFlagCapturesDragAreaExpandHorizontal then
        "padding-x-large padding-y-medium"
    else
        {["padding-y-medium"] = true}
    v15.ZIndex = Constants.ZIndex.Entrypoint
    local v16 = {}
    local createElement_3 = React.createElement
    local v17 = {}

    if not u40 then
        v4 = nil
    else
        local v18
        local createElement_4 = React.createElement
        local v19 = {
            AnchorPoint = dragItemAnchorPointBinding:map(function(a1) -- Line: 242
                return Vector2.new(a1.x, a1.y)
            end),
            onActivated = function() -- Line: 245
            end,
            Position = dragItemPositionBinding:map(function(a1) -- Line: 246
                return UDim2.fromOffset(a1.xOffset, a1.yOffset)
            end),
            ref = dragItemRef,
        }
        v19.stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None}
        v19.tag = {
            ["row auto-x padding-x-small padding-y-xsmall size-0-1100"] = isItemHorizontal,
            ["col auto-y padding-y-small padding-x-xsmall size-1100-0"] = not isItemHorizontal,
            ["align-x-center align-y-center bg-over-media-0 flex-evenly radius-circle"] = true,
        }
        local v20 = {
            DragDetector = React.createElement(
                "UIDragDetector",
                {
                    DragStyle = Enum.UIDragDetectorDragStyle.Scriptable,
                    BoundingUI = dragContainerRef,
                    ref = dragDetectorRef,
                    ResponseStyle = Enum.UIDragDetectorResponseStyle.CustomOffset,
                }
            ),
        }
        v20.VideoCaptureControl = if not a1.hasVideoCaptureCapability then
            nil
        else
            React.createElement(
                VideoCaptureControl,
                {layoutOrder = 1, popoverSide = u176[snapDirection]}
            )
        v20.ScreenshotCTA = if v7 then
            nil
        else
            React.createElement(
                View,
                {
                    LayoutOrder = 2,
                    tag = {
                        [u166] = true,
                        ["anchor-center-center auto-xy clip position-center-center radius-circle"] = true,
                    },
                    onActivated = v13,
                    ref = screenshotButtonRef,
                },
                {
                    ScreenshotIconWithTooltip = React.createElement(
                        Tooltip,
                        {
                            align = PopoverAlign.Center,
                            side = u176[snapDirection],
                            title = v5.captureScreenshot,
                        },
                        React.createElement(
                            View,
                            {tag = u166},
                            {
                                React.createElement(
                                    Icon,
                                    {
                                        AnchorPoint = Vector2.new(0.5, 0.5),
                                        Position = UDim2.fromScale(0.5, 0.5),
                                        name = FrameCameraCenter,
                                        size = Large,
                                        style = u15.Color.Content.Emphasis,
                                    }
                                ),
                            }
                        )
                    ),
                }
            )

        if not FFlagCapturesControlsGalleryButton or not openGallery or v7 then
            v18 = nil
        else
            v18 = React.createElement(
                View,
                {
                    LayoutOrder = 3,
                    tag = "position-center-center anchor-center-center size-1000-1000 auto-xy radius-circle clip",
                    testId = "--social-captures-controls-gallery-button",
                    onActivated = v3,
                },
                {
                    GalleryButtonContent = v12,
                    GalleryTooltip = if v6 then
                        nil
                    else
                        React.createElement(
                            Tooltip,
                            {
                                align = PopoverAlign.Center,
                                side = u176[snapDirection],
                                title = v5.gallery,
                            },
                            React.createElement(
                                View,
                                {tag = "size-1000-1000"}
                            )
                        ),
                }
            )
        end

        v20.GalleryCTA = v18
        v20.VoiceChatIndicator = if not v7 then
            nil
        else
            React.createElement(
                VoiceChatIndicator,
                {
                    layoutOrder = if not FFlagCapturesControlsGalleryButton then 3 else 4,
                    popoverSide = u176[snapDirection],
                }
            )
        local createElement_14 = React.createElement
        local v21 = {}
        local v22 = if not FFlagCapturesControlsUseBuilderIcons then
            React.createElement(
                Image,
                {
                    Image = "component_assets/dragger_small",
                    tag = "anchor-center-center content-muted position-center-center size-600-400",
                    Rotation = if not isItemHorizontal then 0 else 90,
                }
            )
        else
            React.createElement(
                Icon,
                {
                    tag = "position-center-center anchor-center-center",
                    name = IconName.SixDotsTwoColumnGrid,
                    Rotation = if not isItemHorizontal then 90 else 0,
                    style = u15.Color.Content.Muted,
                }
            )
        v21.DragAffordanceIcon = v22
        v20.DragAffordance = createElement_14(
            View,
            {
                tag = "anchor-center-center auto-xy padding-xxsmall position-center-center",
                LayoutOrder = if not FFlagCapturesControlsGalleryButton then 4 else 5,
            },
            v21
        )
        v4 = createElement_4(View, v19, v20)
    end

    v17.CaptureControls = v4
    v16.PaddedContainer = createElement_3(
        View,
        {tag = "anchor-center-center position-center-center size-full", ref = dragContainerRef},
        v17
    )

    return createElement_2(View, v15, v16)
end))