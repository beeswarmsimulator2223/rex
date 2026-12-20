-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Components.GalleryView
-- Decompile time: 9.46 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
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
local CaptureItem = require(MomentsCreation.Components.CaptureItem)
local ScrollingGridView = MomentsCommon.ScrollingGridView
local useCallback = React.useCallback
local useDeviceInsets = MomentsCommon.Hooks.useDeviceInsets
local useTokens = Foundation.Hooks.useTokens
local Constants = require(MomentsCreation.Constants)
local fireAnalyticsEvent = require(MomentsCreation.Analytics.fireAnalyticsEvent)
local makeCreationEventFields = require(MomentsCreation.Analytics.makeCreationEventFields)
local useCreationFlowStrings = require(MomentsCreation.Hooks.useCreationFlowStrings)
local FFlagMomentsReframeTool = require(MomentsCreation.Flags.FFlagMomentsReframeTool)
local EventNames = MomentsCommon.Analytics.EventNames
local SessionManager = MomentsCommon.Analytics.SessionManager
local FunnelEventNames = MomentsCommon.Analytics.FunnelEventNames

return function(a1)
    -- Line: 68
    -- upvalues: useDeviceInsets (val), useTokens (val), useCreationFlowStrings (val), React (val), Cryo (val)
    -- upvalues: SessionManager (val), FunnelEventNames (val), fireAnalyticsEvent (val), EventNames (val)
    -- upvalues: makeCreationEventFields (val), useCallback (val), FFlagMomentsReframeTool (val), CaptureItem (val)
    -- upvalues: View (val), Text (val), Chip (val), Foundation (val), Image (val), VideoCamera (val)
    -- upvalues: ScrollingGridView (val), Constants (val), Button (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    local v1 = useDeviceInsets()
    local v2 = useTokens()
    local u6 = useCreationFlowStrings()
    local u10, u11 = React.useState(nil)
    local u15 = React.useRef(false)
    local useMemo = React.useMemo
    local v3 = {a1.captures, u10}
    local v4 = useMemo(
        function() -- Line: 75; upvalues: u10 (val), a1 (val), Cryo (upval)
            if not u10 then
                return a1.captures
            end

            return Cryo.List.filter(
                a1.captures,
                function(a1) -- Line: 80; upvalues: u10 (upval)
                    return a1.CaptureType == u10
                end
            )
        end,
        v3
    )
    local useEffect = React.useEffect
    local v5 = {a1.captures}

    useEffect(
        function()
            -- Line: 85
            -- upvalues: a1 (val), u15 (val), SessionManager (upval), FunnelEventNames (upval)
            -- upvalues: fireAnalyticsEvent (upval), EventNames (upval), makeCreationEventFields (upval)
            if #a1.captures == 0 and u15.current == false then
                u15.current = true
                local v1 = SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow)

                fireAnalyticsEvent(EventNames.EditingFlowGalleryNoCapturesAvailable, makeCreationEventFields.makeCreationBaseFields(v1))
            end
        end,
        v5
    )

    v5 = {a1.onCaptureSelected}
    local u33 = useCallback(
        function(a1_2) -- Line: 98; upvalues: a1 (val)
            a1.onCaptureSelected(a1_2)
        end,
        v5
    )
    local ReframeBadgeLabel = if not FFlagMomentsReframeTool then nil else u6.ReframeBadgeLabel
    v5 = {a1.selectedCapture, u33}

    if FFlagMomentsReframeTool then
        table.insert(v5, ReframeBadgeLabel)
    end

    local v6 = useCallback(
        function(a1_2, a2)
            -- Line: 108
            -- upvalues: React (upval), CaptureItem (upval), u33 (val), a1 (val), ReframeBadgeLabel (val)
            -- types: a2: number
            return React.createElement(
                CaptureItem,
                {
                    zIndex = 1,
                    capture = a1_2,
                    onActivated = u33,
                    selected = a1.selectedCapture == a1_2,
                    dmrTagLabel = ReframeBadgeLabel,
                }
            )
        end,
        v5
    )
    local v7 = {u6}
    local v8 = useCallback(
        function() -- Line: 118; upvalues: React (upval), View (upval), Text (upval), u6 (val)
            return React.createElement(
                View,
                {tag = "shrink size-full-full"},
                {
                    EmptyState = React.createElement(
                        Text,
                        {
                            tag = "position-top-center anchor-top-center auto-xy padding-large text-body-medium text-align-x-center text-align-y-center content-action-emphasis",
                            Text = u6.GeneralEmptyStateText,
                        }
                    ),
                }
            )
        end,
        v7
    )
    local v9 = useCallback(
        function() -- Line: 129; upvalues: u11 (val)
            u11(nil)
        end,
        {}
    )
    v7 = useCallback(
        function() -- Line: 133; upvalues: u11 (val)
            u11(Enum.CaptureType.Screenshot)
        end,
        {}
    )
    local v10 = useCallback(
        function() -- Line: 137; upvalues: u11 (val)
            u11(Enum.CaptureType.Video)
        end,
        {}
    )
    local v11 = {a1.onShowMore}
    local v12 = useCallback(
        function() -- Line: 141; upvalues: a1 (val)
            if a1.onShowMore then
                a1.onShowMore()
            end
        end,
        v11
    )
    local createElement = React.createElement
    v11 = View
    local v13 = {
        tag = "col align-x-center align-y-bottom shrink gap-large position-bottom-center anchor-bottom-center size-full-0 auto-y",
        LayoutOrder = a1.layoutOrder,
        padding = {
            top = UDim.new(0, v2.Padding.Large),
            bottom = UDim.new(0, (math.max(v1.bottom, v2.Padding.Large))),
        },
    }
    local v14 = {}
    local createElement_2 = React.createElement
    local v15 = {
        LayoutOrder = 1,
        tag = "row gap-small position-top-center anchor-top-center size-full-0 auto-y",
        padding = {
            left = UDim.new(0, (math.max(v1.left, v2.Padding.XLarge))),
            right = UDim.new(0, (math.max(v1.right, v2.Padding.XLarge))),
        },
    }
    local v16 = {
        AllChip = React.createElement(
            Chip,
            {
                LayoutOrder = 1,
                isChecked = u10 == nil,
                onActivated = v9,
                size = Foundation.Enums.ChipSize.Small,
                text = u6.GeneralAllChipLabel,
            }
        ),
        PhotosChip = React.createElement(
            Chip,
            {
                LayoutOrder = 2,
                isChecked = u10 == Enum.CaptureType.Screenshot,
                leading = Image,
                onActivated = v7,
                size = Foundation.Enums.ChipSize.Small,
                text = u6.GeneralPhotosChipLabel,
            }
        ),
        VideosChip = React.createElement(
            Chip,
            {
                LayoutOrder = 3,
                isChecked = u10 == Enum.CaptureType.Video,
                leading = VideoCamera,
                onActivated = v10,
                size = Foundation.Enums.ChipSize.Small,
                text = u6.GeneralVideosChipLabel,
            }
        ),
    }
    v14.FilterButtons = createElement_2(View, v15, v16)
    local createElement_6 = React.createElement
    v15 = {
        LayoutOrder = 2,
        tag = "row shrink gap-small position-top-center anchor-top-center size-full-full",
        padding = {left = UDim.new(0, v1.left), right = UDim.new(0, v1.right)},
    }
    v16 = {
        CaptureGrid = React.createElement(
            ScrollingGridView,
            {
                aspectRatio = 1,
                layoutOrder = 1,
                itemConfig = {padding = 2, maxItemsPerRow = 5, minItemsPerPage = 6, minItemWidth = 100},
                items = v4,
                onShowMoreCallback = v12,
                padding = {bottom = UDim.new(0, v2.Padding.Large)},
                renderEmptyState = v8,
                renderItem = v6,
                shouldShowShowMoreButton = a1.hasMoreCaptures == true,
                showMoreButtonText = u6.GeneralCtaShowMore,
            }
        ),
    }
    v14.CaptureGrid = createElement_6(View, v15, v16)
    v14.ButtonContainer = React.createElement(
        View,
        {
            LayoutOrder = 3,
            tag = "align-x-center size-full-0 auto-y",
            padding = {
                left = UDim.new(0, (math.max(v1.left, v2.Padding.XLarge))),
                right = UDim.new(0, (math.max(v1.right, v2.Padding.XLarge))),
            },
        },
        {
            ButtonConstraint = React.createElement(
                View,
                {
                    tag = "size-full-0 auto-y",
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
                            text = u6.PublishingCtaContinue,
                            variant = ButtonVariant.Emphasis,
                        }
                    ),
                }
            ),
        }
    )

    return createElement(v11, v13, v14)
end