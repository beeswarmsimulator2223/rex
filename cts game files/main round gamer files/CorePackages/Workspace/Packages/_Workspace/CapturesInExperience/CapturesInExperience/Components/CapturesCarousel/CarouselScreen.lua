-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CapturesCarousel.CarouselScreen
-- Decompile time: 20.81 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local ContextActionService = game:GetService("ContextActionService")
local LocalizationService = game:GetService("LocalizationService")
local AppCommonLib = require(Parent.AppCommonLib)
local IXPServiceWrapper = require(Parent.IXPServiceWrapper).IXPServiceWrapper
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local Images = UIBlox.App.ImageSet.Images
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local Signal = AppCommonLib.Signal
local useStyle = UIBlox.Core.Style.useStyle
local useCallback = React.useCallback
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useEffect = React.useEffect
local useEffectOnce = RoactUtils.Hooks.useEffectOnce
local useRef = React.useRef
local useScreenSize = RobloxAppHooks.useScreenSize
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useState = React.useState
local CapturesCarousel = require(Parent_2.Components.CapturesCarousel.CapturesCarousel)
local CapturesToastType = require(Parent_2.Enums.CapturesToastType)
local CarouselClosed = require(Parent_2.Actions.CarouselClosed)
local CarouselCTAContainer = require(Parent_2.Components.CapturesCarousel.CarouselCTAContainer)
local Constants = require(Parent_2.Constants)
local DeleteCapture = require(Parent_2.Thunks.DeleteCapture)
local DeleteWarningModal = require(Parent_2.Components.Common.DeleteWarningModal)
local EventNames = require(Parent_2.Analytics.EventNames)
local getTimestampFromCapture = require(Parent_2.Utils.getTimestampFromCapture)
local PermissionModal = require(Parent_2.Components.Common.PermissionModal)
local ToastContainer = require(Parent_2.Components.Common.ToastContainer)
local ToastTriggered = require(Parent_2.Actions.ToastTriggered)

require(Parent_2.Types)

local useAnalytics = require(Parent_2.Analytics.useAnalytics)
local FFlagUseMediaPlayerInCarousel = require(Parent.SharedFlags).FFlagUseMediaPlayerInCarousel
local FFlagCapturesCarouselMomentsButton = require(Parent_2.Flags.FFlagCapturesCarouselMomentsButton)
local FStringSocialCaptureTakenIXPLayer = require(Parent.SharedFlags).FStringSocialCaptureTakenIXPLayer
local u136 = UDim2.fromOffset(32, 32)

local function getTitle(a1) -- Line: 58; upvalues: getTimestampFromCapture (val), LocalizationService (val)
    local v1 = getTimestampFromCapture(a1)

    if not v1 then
        return ""
    end

    assert(typeof(v1) == "number", "Expected timestamp to be a number")

    local v2 = DateTime.fromUnixTimestampMillis(v1)
    local RobloxLocaleId = LocalizationService.RobloxLocaleId

    return (("%* %*"):format(v2:FormatLocalTime("L", RobloxLocaleId), (v2:FormatLocalTime("LT", RobloxLocaleId))))
end

return function(a1)
    -- Line: 76
    -- upvalues: useAnalytics (val), useDispatch (val), useStyle (val), useSelector (val), Constants (val)
    -- upvalues: FFlagCapturesCarouselMomentsButton (val), useRef (val), Signal (val), useState (val)
    -- upvalues: useScreenSize (val), useEffectOnce (val), IXPServiceWrapper (val)
    -- upvalues: FStringSocialCaptureTakenIXPLayer (val), useEffect (val), ToastTriggered (val), CapturesToastType (val)
    -- upvalues: useCallback (val), EventNames (val), CarouselClosed (val), DeleteCapture (val)
    -- upvalues: ContextActionService (val), getTitle (val), React (val), FFlagUseMediaPlayerInCarousel (val)
    -- upvalues: ImageSetButton (val), Images (val), u136 (val), normalizeFontFace (val), CapturesCarousel (val)
    -- upvalues: CarouselCTAContainer (val), DeleteWarningModal (val), PermissionModal (val), ToastContainer (val)
    -- types: a1: table
    local u2 = useAnalytics()
    local u4 = useDispatch()
    local v1 = useStyle()
    local u9 = useSelector(function(a1) -- Line: 81; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].Captures
    end)
    local u12 = useSelector(function(a1) -- Line: 85; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].Carousel.IsOpen
    end)
    local u15 = useSelector(function(a1) -- Line: 89; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].Carousel.SelectedCaptureIndex
    end)
    local u18 = useSelector(function(a1) -- Line: 93; upvalues: Constants (upval)
        return a1[Constants.RoduxKey].Carousel.IsDeleteWarningModalOpen
    end)
    local v2 = if not FFlagCapturesCarouselMomentsButton then
        false
    else
        useSelector(function(a1) -- Line: 100; upvalues: Constants (upval)
            return a1[Constants.RoduxKey].MomentsCreationFlow.IsOpen
        end)
    local u28 = useRef(Signal.new())
    local v3, u32 = useState(false)
    local v4, u36 = useState(false)
    local v5 = useScreenSize()

    useEffectOnce(
        function() -- Line: 110; upvalues: IXPServiceWrapper (upval), FStringSocialCaptureTakenIXPLayer (upval)
            IXPServiceWrapper:LogUserLayerExposure(FStringSocialCaptureTakenIXPLayer)
        end,
        u12
    )

    local v6 = {u12}
    useEffect(
        function() -- Line: 114; upvalues: u4 (val), ToastTriggered (upval), CapturesToastType (upval)
            u4(ToastTriggered(CapturesToastType.None))
        end,
        v6
    )

    local v7 = useCallback(
        function() -- Line: 118; upvalues: u32 (val), u2 (val), EventNames (upval), u4 (val), CarouselClosed (upval)
            u32(false)
            u2.fireEvent(EventNames.CapturesCarouselClosed)
            u4(CarouselClosed())
        end,
        {}
    )
    local u58 = useCallback(
        function() -- Line: 124; upvalues: u32 (val), u2 (val), EventNames (upval), u4 (val), CarouselClosed (upval)
            u32(false)
            u2.fireEvent(EventNames.CapturesCarouselClosedByKeyboard)
            u4(CarouselClosed())
        end,
        {}
    )
    v6 = useCallback(
        function() -- Line: 130; upvalues: u36 (val)
            u36(true)
        end,
        {}
    )
    local v8 = useCallback(
        function() -- Line: 134; upvalues: u36 (val)
            u36(false)
        end,
        {}
    )
    local v9 = {u9, u15}
    local v10 = useCallback(
        function() -- Line: 138; upvalues: u32 (val), u9 (val), u15 (val), u4 (val), DeleteCapture (upval), u28 (val)
            u32(true)

            local u5 = u9[u15]
            u28.current:fire(function()
                -- Line: 142
                -- upvalues: u4 (upval), DeleteCapture (upval), u5 (val), u32 (upval)
                u4(DeleteCapture(u5))
                u32(false)
            end)
        end,
        v9
    )
    local u78 = if not FFlagCapturesCarouselMomentsButton then nil else v2
    local v11 = {u12, u18, u58, u78}

    useEffect(
        function() -- Line: 153; upvalues: u12 (val), u18 (val), ContextActionService (upval), u78 (val), u58 (val)
            if u12 and not u18 then
                local v1 = ContextActionService
                local Escape = Enum.KeyCode.Escape

                v1:BindCoreAction(
                    "CapturesCarouselCloseShortcutAction",
                    function(a1, a2) -- Line: 158; upvalues: u78 (upval), u58 (upval)
                        if u78 then
                            return
                        end

                        if a2 == Enum.UserInputState.End then
                            u58()
                        end
                    end,
                    false,
                    Escape
                )

                return function() -- Line: 169; upvalues: ContextActionService (upval)
                    ContextActionService:UnbindCoreAction("CapturesCarouselCloseShortcutAction")
                end
            end
        end,
        v11
    )

    if not u12 then
        return nil
    end

    v9 = v5.Y - 32 - 40 - 8 - 16 - 16
    v11 = getTitle(u9[u15])

    return React.createElement(
        "Frame",
        {
            Active = true,
            BorderSizePixel = 0,
            BackgroundColor3 = v1.Theme.BackgroundContrast.Color,
            BackgroundTransparency = v1.Theme.BackgroundContrast.Transparency,
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.fromScale(1, 1),
        },
        {
            CarouselContainer = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
                {
                    UIListLayout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            Padding = UDim.new(0, 8),
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                        }
                    ),
                    Padding = React.createElement(
                        "UIPadding",
                        {PaddingBottom = UDim.new(0, 16), PaddingTop = UDim.new(0, 8)}
                    ),
                    TitleFrame = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            Size = UDim2.new(1, 0, 0, 32),
                            ZIndex = if not FFlagUseMediaPlayerInCarousel then 2 else 1,
                        },
                        {
                            CloseButton = React.createElement(
                                ImageSetButton,
                                {
                                    AnchorPoint = Vector2.new(0, 0.5),
                                    BackgroundTransparency = 1,
                                    Image = Images["icons/navigation/close"],
                                    ImageColor3 = v1.Theme.IconEmphasis.Color,
                                    ImageTransparency = v1.Theme.IconEmphasis.Transparency,
                                    Position = UDim2.new(0, 42, 0.5, 0),
                                    Size = u136,
                                    [React.Event.Activated] = v7,
                                }
                            ),
                            DropShadow = React.createElement(
                                "TextLabel",
                                {
                                    BackgroundTransparency = 1,
                                    LayoutOrder = 1,
                                    ZIndex = 1,
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    AutomaticSize = Enum.AutomaticSize.X,
                                    FontFace = normalizeFontFace(v1.Tokens.Typography.TitleLarge.Font),
                                    Position = UDim2.new(0.5, 0, 0.5, 2),
                                    Size = UDim2.fromScale(0, 1),
                                    Text = v11,
                                    TextColor3 = v1.Theme.DropShadow.Color,
                                    TextSize = v1.Font.BaseSize * v1.Font.Header2.RelativeSize,
                                    TextTransparency = v1.Theme.DropShadow.Transparency,
                                    TextXAlignment = Enum.TextXAlignment.Center,
                                    TextYAlignment = Enum.TextYAlignment.Center,
                                },
                                {
                                    UIStroke = React.createElement(
                                        "UIStroke",
                                        {
                                            Thickness = 1,
                                            ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual,
                                            Color = v1.Theme.DropShadow.Color,
                                            LineJoinMode = Enum.LineJoinMode.Round,
                                            Transparency = v1.Theme.DropShadow.Transparency,
                                        }
                                    ),
                                }
                            ),
                            Title = React.createElement(
                                "TextLabel",
                                {
                                    BackgroundTransparency = 1,
                                    LayoutOrder = 1,
                                    ZIndex = 2,
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    AutomaticSize = Enum.AutomaticSize.X,
                                    FontFace = normalizeFontFace(v1.Tokens.Typography.TitleLarge.Font),
                                    Position = UDim2.fromScale(0.5, 0.5),
                                    Size = UDim2.fromScale(0, 1),
                                    Text = v11,
                                    TextColor3 = v1.Theme.TextEmphasis.Color,
                                    TextSize = v1.Font.BaseSize * v1.Font.Header2.RelativeSize,
                                    TextXAlignment = Enum.TextXAlignment.Center,
                                    TextYAlignment = Enum.TextYAlignment.Center,
                                }
                            ),
                        }
                    ),
                    CapturesCarousel = React.createElement(
                        CapturesCarousel,
                        {
                            LayoutOrder = 2,
                            deleteItemSignal = u28.current,
                            isDisabled = if not FFlagCapturesCarouselMomentsButton then v3 else v3 or v2,
                            isPlaybackPaused = if not FFlagCapturesCarouselMomentsButton then nil else v2,
                            maxHeight = v9,
                            ZIndex = if not FFlagUseMediaPlayerInCarousel then 1 else 2,
                        }
                    ),
                    CTAContainer = React.createElement(
                        CarouselCTAContainer,
                        {
                            height = 40,
                            LayoutOrder = 3,
                            deleteItem = v10,
                            isDisabled = v3 or u18,
                            openPermissionModal = v6,
                            ZIndex = if not FFlagUseMediaPlayerInCarousel then 2 else 1,
                        }
                    ),
                }
            ),
            DeleteWarningModal = React.createElement(
                DeleteWarningModal,
                {zIndex = 3, deleteItem = v10}
            ),
            PermissionModal = React.createElement(
                PermissionModal,
                {zIndex = 3, closeModal = v8, visible = v4}
            ),
            ToastsFrame = React.createElement(
                "Frame",
                {
                    Active = false,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1),
                    ZIndex = Constants.ZIndex.Toasts,
                },
                {ToastContainer = React.createElement(ToastContainer)}
            ),
        }
    )
end