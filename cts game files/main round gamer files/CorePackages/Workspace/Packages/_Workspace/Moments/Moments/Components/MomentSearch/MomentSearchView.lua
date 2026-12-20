-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.MomentSearch.MomentSearchView
-- Decompile time: 24.94 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local BuilderIcons = require(Parent.BuilderIcons)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)

require(Parent.ReactFocusNavigation)

local MomentSearchTileView = require(script.Parent.MomentSearchTileView)
local MomentSearchDesktopPopover = require(script.Parent.MomentSearchDesktopPopover)
local MomentSearchRecommendationsSwimlane = require(script.Parent.MomentSearchRecommendationsSwimlane)
local MomentSearchExperienceCaption = require(script.Parent.MomentSearchExperienceCaption)

require(Moments.Components.Feed.FeedTypes)

local MomentsFeedSurface = require(Moments.Components.MomentsFeedSurface)
local MomentsBackHeader = require(Moments.Components.MomentsBackHeader)
local MomentOverlayInsetContext = require(Moments.Components.Feed.Items.Moment.MomentOverlayInsetContext)
local FFlagMomentsSearchInterface = require(Moments.Flags.FFlagMomentsSearchInterface)
local View = Foundation.View
local Text = Foundation.Text
local ScrollView = Foundation.ScrollView
local Enums = Foundation.Enums
local usePreferences = Foundation.Hooks.usePreferences
local u74 = {dampingRatio = 1, frequency = 4}
local u75 = {}
u75[Enum.KeyCode.ButtonB] = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack

if not FFlagMomentsSearchInterface then
    u75[Enum.KeyCode.Escape] = FocusNavigationUtils.FocusNavigationEventNameEnum.NavigateBack
end

local function noop() -- Line: 83
end

return function(a1)
    -- Line: 85
    -- upvalues: usePreferences (val), Foundation (val), React (val), ReactOtter (val), u74 (val), View (val)
    -- upvalues: MomentSearchTileView (val), MomentSearchExperienceCaption (val), FFlagMomentsSearchInterface (val)
    -- upvalues: MomentsBackHeader (val), Text (val), BuilderIcons (val), Enums (val)
    -- upvalues: MomentSearchRecommendationsSwimlane (val), ScrollView (val), MomentSearchDesktopPopover (val)
    -- upvalues: FocusNavigationUtils (val), u75 (val), noop (val), MomentOverlayInsetContext (val)
    -- upvalues: MomentsFeedSurface (val)
    -- types: a1: table
    local createElement_12, createElement_13, error, v1, v2, v3, v4, v5, v6
    local u3 = a1.presentation == "popover"
    local onCancel = a1.onCancel or a1.onBack
    local reducedMotion = usePreferences().reducedMotion
    local v7 = Foundation.Hooks.useTokens()
    local v8, u18 = React.useState(0)
    local v9 = if not u3 then 1 else 0
    local v10, u28 = ReactOtter.useAnimatedBinding(v9)
    local v11 = {u3, reducedMotion, u28}

    React.useEffect(
        function() -- Line: 95; upvalues: u3 (val), u28 (val), ReactOtter (upval), reducedMotion (val), u74 (upval)
            if not u3 or reducedMotion then
                u28(ReactOtter.instant(1))
                return
            end

            u28(ReactOtter.spring(1, u74))
        end,
        v11
    )

    local v12 = v10:map(function(a1) -- Line: 107; types: a1: number
        return UDim2.new(a1, (1 - a1) * 400, 0, 0)
    end)
    local v13 = {}

    for i, j in a1.recommendations do
        v13[j.id] = (React.createElement(
            View,
            {tag = "col gap-small", LayoutOrder = i, Size = UDim2.fromOffset(110, 194)},
            {
                Tile = React.createElement(
                    View,
                    {LayoutOrder = 1, Size = UDim2.fromOffset(110, 154)},
                    {Content = React.createElement(MomentSearchTileView, j)}
                ),
                Title = React.createElement(
                    MomentSearchExperienceCaption,
                    {LayoutOrder = 2, title = j.title, universeId = j.universeId}
                ),
            }
        ))
    end

    v11 = {
        Layout = React.createElement(
            "UIGridLayout",
            {
                CellPadding = UDim2.fromOffset(2, 2),
                CellSize = a1.cellSize,
                FillDirectionMaxCells = a1.columns,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }

    if a1.status ~= "loading" then
        for k, n in a1.results do
            v1 = table.clone(n)
            v1.LayoutOrder = k
            v11[n.id] = (React.createElement(MomentSearchTileView, v1))
        end
    elseif #a1.results ~= 0 then
        for m, i5 in a1.results do
            v1 = table.clone(i5)
            v1.LayoutOrder = m
            v11[i5.id] = (React.createElement(MomentSearchTileView, v1))
        end
    else
        local v14

        for i6 = 1, 12 do
            v14 = ("loading-%*"):format(i6)
            v11[v14] = (React.createElement(
                Foundation.Skeleton,
                {LayoutOrder = i6, Size = a1.cellSize}
            ))
        end
    end

    local v15 = a1.status == "error"
    local v16 = false

    if a1.status == "ready" then
        v16 = false

        if #a1.results == 0 then
            v16 = not a1.hasMore
        end
    end

    local showLoadMore = if not FFlagMomentsSearchInterface then
        a1.hasMore
    else
        if a1.showLoadMore == nil then a1.hasMore else a1.showLoadMore
    local showLanding = a1.showLanding
    local v17 = u3 or FFlagMomentsSearchInterface
    v1 = {}

    if showLanding and #a1.recommendations == 0 then
        for i7 = 1, 5 do
            v2 = ("placeholder-%*"):format(i7)
            v1[v2] = (React.createElement(
                View,
                {
                    tag = "col gap-small",
                    LayoutOrder = i7,
                    Size = UDim2.fromOffset(110, 194),
                    testId = ("--moments-search-recommended-placeholder-%*"):format(i7),
                },
                {
                    Tile = React.createElement(
                        Foundation.Skeleton,
                        {LayoutOrder = 1, Size = UDim2.fromOffset(110, 154)}
                    ),
                    Title = React.createElement(
                        Foundation.Skeleton,
                        {LayoutOrder = 2, Size = UDim2.fromOffset(110, 16)}
                    ),
                }
            ))
        end
    end

    local v18 = if a1.selectedSource == nil then
        nil
    else
        React.createElement(
            MomentsBackHeader,
            {onBack = a1.onCloseViewer}
        )
    local v19 = not FFlagMomentsSearchInterface and #a1.recommendations > 0
    v2 = {}

    if not showLanding then
        v3 = nil
    else
        v3 = React.createElement(
            View,
            {
                LayoutOrder = 1,
                testId = "--moments-search-recommended",
                tag = {
                    ["row align-y-center gap-small size-full-0 auto-y"] = true,
                    ["padding-y-medium"] = v17,
                    ["padding-medium"] = not v17,
                },
                onActivated = if not v19 then nil else a1.onOpenRecommendations,
            },
            {
                Title = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "auto-xy text-heading-small content-emphasis",
                        Text = a1.labels.recommended,
                    }
                ),
                Chevron = if not v19 then
                    nil
                else
                    React.createElement(
                        Foundation.Icon,
                        {
                            LayoutOrder = 2,
                            name = BuilderIcons.Icon.ChevronSmallRight,
                            size = Enums.IconSize.Small,
                        }
                    ),
            }
        )
    end

    v2.RecommendedTitle = v3
    v2.RecommendedTitleGap = if not FFlagMomentsSearchInterface or not u3 or not showLanding then
        nil
    else
        React.createElement(
            View,
            {
                LayoutOrder = 2,
                testId = "--moments-search-recommended-title-gap",
                Size = UDim2.new(1, 0, 0, v7.Size.Size_50),
            }
        )
    v2.Recommendations = if not showLanding then
        nil
    else
        React.createElement(
            MomentSearchRecommendationsSwimlane,
            {LayoutOrder = 3, gap = a1.gap},
            if not (#a1.recommendations > 0) then v1 else v13
        )
    v2.Grid = if a1.status == "idle" then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 3, tag = "size-full-0 auto-y", testId = "--moments-search-results"},
            v11
        )

    if v15 then
        createElement_12 = React.createElement
        v4 = {}
        createElement_13 = React.createElement
        v5 = {LayoutOrder = 1, tag = "size-full-0 auto-y text-title-medium text-wrap content-emphasis"}
        error = if not v15 then a1.labels.empty else a1.labels.error
        v5.Text = error
        v4.Title = createElement_13(Text, v5)
        v4.Retry = if not v15 then
            nil
        else
            React.createElement(
                Foundation.Button,
                {
                    LayoutOrder = 2,
                    testId = "--moments-search-retry",
                    text = a1.labels.retry,
                    onActivated = a1.onRetry,
                }
            )
        v3 = createElement_12(
            View,
            {LayoutOrder = 4, tag = "col align-x-center gap-medium size-full-0 auto-y padding-xlarge"},
            v4
        )
    elseif not v16 then
        v3 = nil
    else
        createElement_12 = React.createElement
        v4 = {}
        createElement_13 = React.createElement
        v5 = {LayoutOrder = 1, tag = "size-full-0 auto-y text-title-medium text-wrap content-emphasis"}
        error = if not v15 then a1.labels.empty else a1.labels.error
        v5.Text = error
        v4.Title = createElement_13(Text, v5)
        v4.Retry = if not v15 then
            nil
        else
            React.createElement(
                Foundation.Button,
                {
                    LayoutOrder = 2,
                    testId = "--moments-search-retry",
                    text = a1.labels.retry,
                    onActivated = a1.onRetry,
                }
            )
        v3 = createElement_12(
            View,
            {LayoutOrder = 4, tag = "col align-x-center gap-medium size-full-0 auto-y padding-xlarge"},
            v4
        )
    end

    v2.Message = v3
    v2.More = if not showLoadMore or v15 then
        nil
    else
        React.createElement(
            View,
            {
                LayoutOrder = 5,
                tag = "col align-x-center size-full-0 auto-y padding-xlarge",
                testId = "--moments-search-more-container",
            },
            {
                Button = React.createElement(
                    Foundation.Button,
                    {
                        testId = "--moments-search-more",
                        text = a1.labels.more,
                        isDisabled = a1.status == "loading",
                        onActivated = a1.onMore,
                    }
                ),
            }
        )
    v3 = if not u3 then
        React.createElement(
            ScrollView,
            {
                LayoutOrder = 2,
                tag = "fill size-full-0",
                testId = "--moments-search-scroll",
                scrollingFrameRef = a1.scrollRef,
                onAbsoluteSizeChanged = a1.onSizeChanged,
                onCanvasPositionChanged = a1.onScrolled,
                onAbsoluteCanvasSizeChanged = a1.onLayoutChanged,
                onAbsoluteWindowSizeChanged = a1.onLayoutChanged,
                scroll = {
                    AutomaticCanvasSize = Enum.AutomaticSize.Y,
                    CanvasSize = UDim2.new(),
                    ScrollingDirection = Enum.ScrollingDirection.Y,
                },
                layout = {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                },
            },
            v2
        )
    else
        React.createElement(
            View,
            {LayoutOrder = 2, tag = "col size-full-0 auto-y", testId = "--moments-search-scroll"},
            v2
        )
    local createElement_18 = React.createElement
    v4 = {testId = "--moments-search-content"}
    v4.tag = {["col size-full-0 auto-y"] = u3, ["col size-full"] = not u3}
    v4.padding = a1.padding
    v4.onAbsoluteSizeChanged = if not u3 then
        nil
    else
        function(a1) -- Line: 310; upvalues: u18 (val); types: a1: userdata
            u18(a1.AbsoluteSize.Y)
        end
    local v20 = {}
    local createElement_19 = React.createElement
    local v21 = {}

    if u3 then
        v6 = nil
    else
        local createElement_20 = React.createElement
        local IconButton = Foundation.IconButton
        local v22 = {LayoutOrder = 1, testId = "--moments-search-back"}
        local ArrowLargeLeft = if not FFlagMomentsSearchInterface then
            BuilderIcons.Icon.ChevronLargeLeft
        else
            BuilderIcons.Icon.ArrowLargeLeft
        v22.icon = ArrowLargeLeft
        v22.onActivated = a1.onBack
        v6 = createElement_20(IconButton, v22)
    end

    v21.Back = v6
    local createElement_21 = React.createElement
    local v23 = {}
    local createElement_22 = React.createElement
    local v24 = {tag = "size-full-0 auto-y"}
    local v25 = if not u3 then Vector2.new(0, 0) else Vector2.new(0.5, 0)
    v24.AnchorPoint = v25
    v25 = if not u3 then UDim2.fromScale(0, 0) else UDim2.fromScale(0.5, 0)
    v24.Position = v25
    v24.Size = if not u3 then UDim2.fromScale(1, 0) else v12
    v23.InputContainer = createElement_22(
        View,
        v24,
        {
            Input = React.createElement(
                Foundation.TextInput,
                {
                    label = "",
                    hasClearButton = true,
                    testId = "--moments-search-input",
                    text = a1.text,
                    placeholder = a1.labels.search,
                    width = UDim.new(1, 0),
                    size = Enums.InputSize.Medium,
                    leadingIcon = BuilderIcons.Icon.MagnifyingGlass,
                    textBoxRef = a1.inputRef,
                    onChanged = a1.onChanged,
                    onReturnPressed = a1.onSubmit,
                }
            ),
        }
    )
    v21.InputGrow = createElement_21(
        View,
        {LayoutOrder = 2, tag = "fill size-0-0 auto-y"},
        v23
    )
    v21.Cancel = if not u3 then
        nil
    else
        React.createElement(
            Foundation.Button,
            {
                LayoutOrder = 3,
                testId = "--moments-search-cancel",
                text = a1.labels.cancel,
                variant = Enums.ButtonVariant.Utility,
                size = Enums.InputSize.Medium,
                onActivated = onCancel,
            }
        )
    v20.Header = createElement_19(
        View,
        {
            LayoutOrder = 1,
            tag = {
                ["row align-y-center gap-small size-full-0 auto-y"] = true,
                ["padding-y-medium"] = v17,
                ["padding-medium"] = not v17,
            },
        },
        v21
    )
    v20.Body = v3
    local v26 = createElement_18(View, v4, v20)

    return React.createElement(
        FocusNavigationUtils.FocusRoot,
        {
            isAutoFocusRoot = true,
            surfaceIdentifier = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
            isFocusable = a1.isFocusable,
            eventMap = u75,
            eventHandlers = a1.backEventHandlers,
        },
        {
            Page = React.createElement(
                View,
                {
                    testId = "--moments-search",
                    tag = {["size-full"] = true, ["bg-surface-0"] = not u3},
                },
                {
                    InputSink = if u3 then
                        nil
                    else
                        React.createElement(
                            View,
                            {
                                tag = "size-full",
                                ZIndex = 1,
                                onActivated = noop,
                                stateLayer = {affordance = Enums.StateLayerAffordance.None},
                            }
                        ),
                    Content = React.createElement(
                        View,
                        {
                            tag = "size-full",
                            ZIndex = 2,
                            testId = "--moments-search-page-content",
                            Visible = a1.selectedSource == nil,
                        },
                        {
                            Search = if not u3 then
                                v26
                            else
                                React.createElement(
                                    MomentSearchDesktopPopover,
                                    {
                                        fillAvailable = false,
                                        onDismiss = onCancel,
                                        contentHeight = if not a1.showLanding then v8 else math.max(v8, 296),
                                    },
                                    v26
                                ),
                        }
                    ),
                    Viewer = if a1.selectedSource == nil then
                        nil
                    else
                        React.createElement(
                            View,
                            {tag = "size-full bg-surface-0", ZIndex = 3},
                            {
                                Inset = React.createElement(
                                    MomentOverlayInsetContext.Context.Provider,
                                    {value = a1.bottomInset},
                                    {
                                        Feed = React.createElement(
                                            MomentsFeedSurface,
                                            {
                                                source = a1.selectedSource,
                                                initialIndex = a1.selectedIndex,
                                                active = a1.playbackActive,
                                                playbackActive = a1.playbackActive,
                                                header = v18,
                                            }
                                        ),
                                    }
                                ),
                            }
                        ),
                }
            ),
        }
    )
end