-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Components.GalleryView
-- Decompile time: 7.29 ms

local MomentsCreationFlow = script:FindFirstAncestor("MomentsCreationFlow")
local Parent = MomentsCreationFlow.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local Chip = Foundation.Chip
local InputSize = Foundation.Enums.InputSize
local Text = Foundation.Text
local View = Foundation.View
local Image = BuilderIcons.Icon.Image
local VideoCamera = BuilderIcons.Icon.VideoCamera
local CaptureItem = require(MomentsCreationFlow.Components.CaptureItem)
local ScrollingGridView = MomentsCommon.ScrollingGridView
local useCallback = React.useCallback
local useContext = React.useContext
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useTokens = Foundation.Hooks.useTokens
local CreationFlowContext = require(MomentsCreationFlow.Context.CreationFlowContext)
local Constants = require(MomentsCreationFlow.Constants)
local CreationFlowLocalization = require(MomentsCreationFlow.Enums.CreationFlowLocalization)
local EventNames = require(MomentsCreationFlow.Analytics.EventNames)

return function(a1)
    -- Line: 50
    -- upvalues: useDeviceInsets (val), useTokens (val), useContext (val), CreationFlowContext (val), React (val)
    -- upvalues: Cryo (val), EventNames (val), useCallback (val), CaptureItem (val), View (val), Text (val)
    -- upvalues: CreationFlowLocalization (val), Chip (val), Foundation (val), Image (val), VideoCamera (val)
    -- upvalues: ScrollingGridView (val), Constants (val), Button (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = useDeviceInsets()
    local v2 = useTokens()
    local u7 = useContext(CreationFlowContext)
    local u11, u12 = React.useState(nil)
    local u16 = React.useRef(false)
    local useMemo = React.useMemo
    local v3 = {a1.captures, u11}
    local v4 = useMemo(
        function() -- Line: 57; upvalues: u11 (val), a1 (val), Cryo (upval)
            if not u11 then
                return a1.captures
            end

            return Cryo.List.filter(
                a1.captures,
                function(a1) -- Line: 62; upvalues: u11 (upval)
                    return a1.CaptureType == u11
                end
            )
        end,
        v3
    )
    local useEffect = React.useEffect
    local v5 = {a1.captures}

    useEffect(
        function() -- Line: 67; upvalues: a1 (val), u16 (val), u7 (val), EventNames (upval)
            if #a1.captures == 0 and u16.current == false then
                u16.current = true
                u7.fireEvent(EventNames.EditingFlowGalleryNoCapturesAvailable)
            end
        end,
        v5
    )

    v5 = {a1.selectedCapture, a1.onCaptureSelected}
    local v6 = useCallback(
        function(a1_2, a2)
            -- Line: 74
            -- upvalues: React (upval), CaptureItem (upval), a1 (val)
            -- types: a1_2: userdata, a2: number
            return React.createElement(
                CaptureItem,
                {
                    zIndex = 1,
                    capture = a1_2,
                    onActivated = a1.onCaptureSelected,
                    selected = a1.selectedCapture == a1_2,
                }
            )
        end,
        v5
    )
    local v7 = {u7}
    v3 = useCallback(
        function()
            -- Line: 83
            -- upvalues: React (upval), View (upval), Text (upval), u7 (val), CreationFlowLocalization (upval)
            return React.createElement(
                View,
                {tag = "shrink size-full-full"},
                {
                    EmptyState = React.createElement(
                        Text,
                        {
                            tag = "anchor-top-center auto-xy content-action-emphasis padding-large position-top-center text-align-x-center text-align-y-center text-body-medium",
                            Text = u7.getLocalization(CreationFlowLocalization.GeneralEmptyStateText),
                        }
                    ),
                }
            )
        end,
        v7
    )
    v5 = useCallback(
        function() -- Line: 94; upvalues: u12 (val)
            u12(nil)
        end,
        {}
    )
    v7 = useCallback(
        function() -- Line: 98; upvalues: u12 (val)
            u12(Enum.CaptureType.Screenshot)
        end,
        {}
    )
    local v8 = useCallback(
        function() -- Line: 102; upvalues: u12 (val)
            u12(Enum.CaptureType.Video)
        end,
        {}
    )
    local v9 = {u7}
    local v10 = useCallback(
        function() -- Line: 106; upvalues: u7 (val)
            u7.fetchAdditionalCaptures()
        end,
        v9
    )
    local createElement = React.createElement
    v9 = View
    local v11 = {
        tag = "align-x-center auto-y align-y-bottom anchor-bottom-center gap-large position-bottom-center col shrink size-full-0",
        LayoutOrder = a1.layoutOrder,
    }
    local v12 = {
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, v2.Padding.Large),
                PaddingBottom = UDim.new(0, (math.max(v1.bottom, v2.Padding.Large))),
            }
        ),
    }
    local createElement_3 = React.createElement
    local v13 = {
        Padding = React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, (math.max(v1.left, v2.Padding.XLarge))),
                PaddingRight = UDim.new(0, (math.max(v1.right, v2.Padding.XLarge))),
            }
        ),
        AllChip = React.createElement(
            Chip,
            {
                LayoutOrder = 1,
                isChecked = u11 == nil,
                onActivated = v5,
                size = Foundation.Enums.ChipSize.Small,
                text = u7.getLocalization(CreationFlowLocalization.GeneralAllChipLabel),
            }
        ),
        PhotosChip = React.createElement(
            Chip,
            {
                LayoutOrder = 2,
                isChecked = u11 == Enum.CaptureType.Screenshot,
                leading = Image,
                onActivated = v7,
                size = Foundation.Enums.ChipSize.Small,
                text = u7.getLocalization(CreationFlowLocalization.GeneralPhotosChipLabel),
            }
        ),
        VideosChip = React.createElement(
            Chip,
            {
                LayoutOrder = 3,
                isChecked = u11 == Enum.CaptureType.Video,
                leading = VideoCamera,
                onActivated = v8,
                size = Foundation.Enums.ChipSize.Small,
                text = u7.getLocalization(CreationFlowLocalization.GeneralVideosChipLabel),
            }
        ),
    }
    v12.FilterButtons = createElement_3(
        View,
        {
            LayoutOrder = 1,
            tag = "auto-y anchor-top-center gap-small position-top-center row size-full-0",
        },
        v13
    )
    v12.CaptureGrid = React.createElement(
        View,
        {
            LayoutOrder = 2,
            tag = "anchor-top-center gap-small position-top-center row shrink size-full-full",
        },
        {
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, v1.left),
                    PaddingRight = UDim.new(0, v1.right),
                }
            ),
            CaptureGrid = React.createElement(
                ScrollingGridView,
                {
                    aspectRatio = 1,
                    layoutOrder = 1,
                    itemConfig = {padding = 2, maxItemsPerRow = 5, minItemsPerPage = 6, minItemWidth = 100},
                    items = v4,
                    onShowMoreCallback = v10,
                    padding = {bottom = UDim.new(0, v2.Padding.Large)},
                    renderEmptyState = v3,
                    renderItem = v6,
                    shouldShowShowMoreButton = not u7.capturesPagesIsFinished(),
                    showMoreButtonText = u7.getLocalization(CreationFlowLocalization.GeneralCtaShowMore),
                }
            ),
        }
    )
    v12.ButtonContainer = React.createElement(
        View,
        {LayoutOrder = 3, tag = "align-x-center auto-y size-full-0"},
        {
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, (math.max(v1.left, v2.Padding.XLarge))),
                    PaddingRight = UDim.new(0, (math.max(v1.right, v2.Padding.XLarge))),
                }
            ),
            ButtonConstraint = React.createElement(
                View,
                {
                    tag = "auto-y size-full-0",
                    sizeConstraint = {MaxSize = Constants.BottomBarSizeConstraint},
                },
                {
                    NextButton = React.createElement(
                        Button,
                        {
                            LayoutOrder = 1,
                            fillBehavior = Foundation.Enums.FillBehavior.Fill,
                            isDisabled = not a1.selectedCapture,
                            onActivated = a1.onNextCallback,
                            size = InputSize.Medium,
                            text = u7.getLocalization(CreationFlowLocalization.PublishingCtaContinue),
                            variant = ButtonVariant.Emphasis,
                        }
                    ),
                }
            ),
        }
    )

    return createElement(v9, v11, v12)
end