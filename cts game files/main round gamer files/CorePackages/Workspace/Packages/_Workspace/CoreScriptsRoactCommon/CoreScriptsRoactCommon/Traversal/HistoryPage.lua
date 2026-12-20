-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsRoactCommon.CoreScriptsRoactCommon.Traversal.HistoryPage
-- Decompile time: 24.52 ms

local GuiService = game:GetService("GuiService")
local Parent = script:FindFirstAncestor("CoreScriptsRoactCommon").Parent
local AppCommonLib = require(Parent.AppCommonLib)
local CollectionViews = require(Parent.CollectionViews)
local Cryo = require(Parent.Cryo)
local DiscoveryAnalytics = require(Parent.DiscoveryAnalytics)
local Foundation = require(Parent.Foundation)
local GameCollections = require(Parent.GameCollections)
local Impressions = require(Parent.Impressions)
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local RoactServiceTags = require(Parent.RoactServiceTags)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local ViewportUtils = require(Parent.ViewportUtils)
local SharedFlags = require(Parent.SharedFlags)
local Constants = require(script.Parent.Constants)
local TraversalExperienceCard = require(script.Parent.TraversalExperienceCard)
local TraversalTelemetry = require(script.Parent.TraversalTelemetry)
local u70 = game:DefineFastInt("MaxTraversalHistoryCardsPerRow709", 6)
local FFlagTraversalHistoryDiscoveryTelemetry = SharedFlags.FFlagTraversalHistoryDiscoveryTelemetry
local FFlagTraversalExpPagePaddingFixes = require(script.Parent.Flags).FFlagTraversalExpPagePaddingFixes
local u83 = game:DefineFastFlag("TraversalUseDiscoveryCollectionViews", false)
local u89 = game:DefineFastFlag("TraversalUseXSmallCollectionItems", false)
local FFlagIntegrateTraversalHistoryInSideSheet = SharedFlags.FFlagIntegrateTraversalHistoryInSideSheet
local Signal = AppCommonLib.Signal
local CollectionLayoutCalculators = CollectionViews.CollectionLayoutCalculators
local CollectionItemSize = CollectionViews.CollectionViewTypes.CollectionItemSize
local gamePlayIntent = DiscoveryAnalytics.Events.gamePlayIntent
local IconButton = Foundation.IconButton
local IconName = Foundation.Enums.IconName
local Text = Foundation.Text
local View = Foundation.View
local ScrollView = Foundation.ScrollView
local useTokens = Foundation.Hooks.useTokens
local SendGameImpressions = GameCollections.SendGameImpressions
local ImpressionsTrackerWithoutNavigation = Impressions.ImpressionsTrackerWithoutNavigation
local useViewportBounds = ViewportUtils.useViewportBounds
local useLocalization = Localization.Hooks.useLocalization
local AppEventIngestService = RoactServiceTags.AppEventIngestService
local RoactAnalytics = RoactServiceTags.RoactAnalytics
local useRoactService = RobloxAppHooks.useRoactService

local function getCardsPerRowAndCardWidth(a1) -- Line: 73; types: a1: table
    local availableWidth = a1.availableWidth
    local maxCardsPerRow = a1.maxCardsPerRow
    local minCardWidth = a1.minCardWidth
    local v1 = a1.cardGap or 0
    local v2 = math.floor((availableWidth + v1) / (minCardWidth + v1))
    local v3 = math.floor((availableWidth - v1 * (v2 - 1)) / v2)
    local v4 = math.floor((availableWidth - v1 * (maxCardsPerRow - 1)) / maxCardsPerRow)

    if v2 < 1 then
        return 1, minCardWidth
    end

    if v3 < v4 then
        return maxCardsPerRow, v4
    end

    return v2, v3
end

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 95
        -- upvalues: useRoactService (val), AppEventIngestService (val), RoactAnalytics (val), useTokens (val)
        -- upvalues: useLocalization (val), FFlagTraversalExpPagePaddingFixes (val), React (val), u83 (val), u89 (val)
        -- upvalues: GuiService (val), CollectionItemSize (val), CollectionLayoutCalculators (val)
        -- upvalues: CollectionViews (val), getCardsPerRowAndCardWidth (val), u70 (val), Signal (val), Cryo (val)
        -- upvalues: TraversalExperienceCard (val), Constants (val), TraversalTelemetry (val)
        -- upvalues: FFlagTraversalHistoryDiscoveryTelemetry (val), gamePlayIntent (val), DiscoveryAnalytics (val)
        -- upvalues: useViewportBounds (val), SendGameImpressions (val), FFlagIntegrateTraversalHistoryInSideSheet (val)
        -- upvalues: View (val), IconButton (val), IconName (val), Text (val), ScrollView (val)
        -- upvalues: ImpressionsTrackerWithoutNavigation (val)
        -- types: a1: table
        local u72, v1
        local u4 = useRoactService(AppEventIngestService)
        local u7 = useRoactService(RoactAnalytics)
        local v2 = useTokens()
        local v3 = useLocalization({
            historyTitle = "CoreScripts.TopBar.Traversal.History",
            historyDescription = "CoreScripts.InGameMenu.Traversal.HistoryDescription",
        })
        local Large = if not FFlagTraversalExpPagePaddingFixes then
            v2.Gap.Small
        else
            v2.Gap.Large
        local XLarge = v2.Padding.XLarge
        local v4, u25 = React.useState(0)

        if not u83 then
            local v5, v6 = getCardsPerRowAndCardWidth({
                availableWidth = v4,
                maxCardsPerRow = u70,
                minCardWidth = v2.Size.Size_2500,
                cardGap = Large,
            })
            v1 = v5
            u72 = v6
        else
            u72 = CollectionViews.calculateItemWidth(CollectionLayoutCalculators.calculateNumColumns(v4, 0, Large, if not u89 then CollectionItemSize.Small else if GuiService.ViewportDisplaySize ~= Enum.DisplaySize.Small then CollectionItemSize.Small else CollectionItemSize.XSmall, v2), Large, 0, v4, 0)
        end

        local u78 = math.max(v1, 1)
        local u87 = math.floor(#a1.historyItems / u78)
        local u91 = React.useRef(nil)
        local u95 = React.useRef({})
        local u100 = React.useCallback(
            function(a1, a2) -- Line: 130; upvalues: u95 (val)
                u95.current[a1] = a2
            end,
            {}
        )
        local u104 = React.useRef(nil)
        local u109 = React.useMemo(
            function() -- Line: 134; upvalues: Signal (upval)
                return Signal.new()
            end,
            {}
        )
        local v7 = Cryo.List.map(
            a1.historyItems,
            function(a1_2, a2)
                -- Line: 138
                -- upvalues: React (upval), TraversalExperienceCard (upval), Constants (upval), a1 (val)
                -- upvalues: TraversalTelemetry (upval), FFlagTraversalHistoryDiscoveryTelemetry (upval)
                -- upvalues: gamePlayIntent (upval), u4 (val), DiscoveryAnalytics (upval), u72 (ref), u100 (val)
                return React.createElement(
                    TraversalExperienceCard,
                    {
                        key = a2,
                        name = a1_2.name,
                        image = a1_2.image,
                        impressionIndex = a2,
                        impressionTag = Constants.CardImpressionTag,
                        rating = a1_2.rating,
                        onActivated = function()
                            -- Line: 146
                            -- upvalues: a1 (upval), TraversalTelemetry (upval), a1_2 (val), a2 (val)
                            -- upvalues: FFlagTraversalHistoryDiscoveryTelemetry (upval), gamePlayIntent (upval)
                            -- upvalues: u4 (upval), DiscoveryAnalytics (upval)
                            if not a1.onCardItemActivated then
                                return
                            end

                            TraversalTelemetry.sendHistoryPageExperienceTileClick({
                                integration_id = "history_landing_game_tile",
                                event_type = "click",
                                destination_universe_id = tostring(a1_2.universeId),
                                recency_pos = a2,
                            })

                            if FFlagTraversalHistoryDiscoveryTelemetry then
                                gamePlayIntent(
                                    u4,
                                    DiscoveryAnalytics.Constants.Context.InExpHistoryTile,
                                    {
                                        placeId = tostring(a1_2.placeId),
                                        universeId = tostring(a1_2.universeId),
                                        sortEntryIndex = tostring(a2),
                                    }
                                )
                            end

                            a1.onCardItemActivated(a1_2.universeId)
                        end,
                        width = u72,
                        ref = function(a1) -- Line: 168; upvalues: u100 (upval), a2 (val)
                            u100(a2, a1)
                        end,
                    }
                )
            end
        )
        local u124 = React.useRef(false)
        local useEffect = React.useEffect
        local v8 = {a1.onLoadMoreHistory, u78, u87}

        useEffect(
            function() -- Line: 177; upvalues: u124 (val), u91 (val), u104 (val), a1 (val), u87 (val), u78 (ref)
                if u124.current then
                    return
                end

                if u91.current and u104.current and a1.onLoadMoreHistory then
                    local v1 = u91.current * u87

                    if v1 + u91.current <= u104.current.AbsoluteSize.Y then
                        u124.current = true
                        a1.onLoadMoreHistory((math.max(math.floor((u104.current.AbsoluteSize.Y - v1) / u91.current), 1)) * u78)
                    end
                end
            end,
            v8
        )

        local v9 = useViewportBounds()
        local useCallback_2 = React.useCallback
        local v10 = {a1.historyItems, u7, u78, u4, u87}
        local v11 = useCallback_2(
            function(a1_2)
                -- Line: 205
                -- upvalues: FFlagTraversalHistoryDiscoveryTelemetry (upval), a1 (val), SendGameImpressions (upval)
                -- upvalues: u4 (val), u7 (val), u78 (ref), u87 (val)
                if FFlagTraversalHistoryDiscoveryTelemetry then
                    local v1 = {}

                    for i, j in a1.historyItems do
                        if j then
                            table.insert(
                                v1,
                                {
                                    placeId = tostring(j.placeId),
                                    universeId = tostring(j.universeId),
                                    uiIndex = i,
                                }
                            )
                        end
                    end

                    SendGameImpressions.sendFromTraversalHistoryPage(u4, u7, a1_2, v1, u78, u87)
                end
            end,
            v10
        )
        local useCallback_3 = React.useCallback
        local v12 = {a1.onHistoryClose}
        v8 = useCallback_3(
            function() -- Line: 237; upvalues: TraversalTelemetry (upval), a1 (val)
                TraversalTelemetry.sendHistoryPageBackButtonClick({integration_id = "history_landing_back_button", event_type = "click"})
                a1.onHistoryClose()
            end,
            v12
        )
        local v13 = {XLarge}
        v10 = React.useCallback(
            function(a1) -- Line: 246; upvalues: XLarge (val), u25 (val), u95 (val), u91 (val); types: a1: userdata
                u25(a1.AbsoluteSize.X - 2 * XLarge)

                if u95.current[1] then
                    u91.current = u95.current[1].AbsoluteSize.Y
                end
            end,
            v13
        )
        local useCallback_5 = React.useCallback
        local v14 = {a1.onLoadMoreHistory, u78, u109}
        v12 = useCallback_5(
            function(a1_2) -- Line: 255; upvalues: u109 (val), a1 (val), u91 (val), u78 (ref); types: a1_2: userdata
                u109:fire()

                if a1.onLoadMoreHistory and u91.current then
                    local Y = a1_2.CanvasPosition.Y
                    local Y_2 = a1_2.AbsoluteWindowSize.Y
                    local Y_3 = a1_2.AbsoluteCanvasSize.Y
                    local current = u91.current

                    if Y_3 <= Y + Y_2 + current then
                        a1.onLoadMoreHistory(u78)
                    end
                end
            end,
            v14
        )
        v13 = if not FFlagTraversalExpPagePaddingFixes then
            UDim.new(0, XLarge)
        else
            {left = UDim.new(0, XLarge), right = UDim.new(0, XLarge)}

        if FFlagIntegrateTraversalHistoryInSideSheet then
            v13 = {
                left = UDim.new(0, XLarge),
                right = UDim.new(0, XLarge),
                top = UDim.new(0, v2.Padding.Small),
            }
        end

        return (React.createElement(
            View,
            {
                tag = "col auto-xy size-full-0",
                selectionGroup = {
                    SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
                    SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
                    SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
                    SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
                },
            },
            {
                TopContainer = if FFlagIntegrateTraversalHistoryInSideSheet then
                    nil
                else
                    if not FFlagTraversalExpPagePaddingFixes then
                        React.createElement(
                            IconButton,
                            {icon = IconName.ChevronLargeLeft, onActivated = v8, ref = a2}
                        )
                    else
                        React.createElement(
                            View,
                            {tag = "size-full-0 auto-y padding-x-small padding-bottom-large"},
                            {
                                ChevronButton = React.createElement(
                                    IconButton,
                                    {
                                        icon = IconName.ChevronLargeLeft,
                                        onActivated = v8,
                                        ref = a2,
                                    }
                                ),
                            }
                        ),
                Header = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        tag = "col auto-y size-full-0 "
                            .. (if not FFlagTraversalExpPagePaddingFixes then
                                "padding-left-medium padding-top-small padding-bottom-large"
                            else
                                ""),
                        padding = if not FFlagTraversalExpPagePaddingFixes then
                            nil
                        else
                            {
                                left = UDim.new(0, XLarge),
                                bottom = UDim.new(0, v2.Padding.XLarge),
                            },
                    },
                    {
                        Title = not FFlagIntegrateTraversalHistoryInSideSheet
                            and React.createElement(
                                Text,
                                {
                                    tag = "auto-xy text-heading-small text-truncate-split",
                                    Text = v3.historyTitle,
                                }
                            ),
                        Description = React.createElement(
                            Text,
                            {
                                tag = "auto-xy text-body-large text-truncate-split",
                                Text = v3.historyDescription,
                            }
                        ),
                    }
                ),
                ScrollContent = React.createElement(
                    ScrollView,
                    {
                        tag = "size-full shrink",
                        LayoutOrder = 2,
                        selectionGroup = false,
                        padding = v13,
                        layout = {
                            Wraps = true,
                            FillDirection = Enum.FillDirection.Horizontal,
                            Padding = UDim.new(0, Large),
                        },
                        scroll = {
                            AutomaticCanvasSize = Enum.AutomaticSize.Y,
                            CanvasSize = UDim2.new(0, 0, 0, 0),
                            ScrollingDirection = Enum.ScrollingDirection.Y,
                        },
                        onAbsoluteSizeChanged = v10,
                        onCanvasPositionChanged = v12,
                        scrollingFrameRef = u104,
                        selection = {Selectable = false},
                    },
                    v7
                ),
                TraversalHistoryCardImpressionTracker = FFlagTraversalHistoryDiscoveryTelemetry
                    and React.createElement(
                        ImpressionsTrackerWithoutNavigation,
                        {
                            parentRef = u104,
                            impressionsTag = Constants.CardImpressionTag,
                            scrollViewPositionChangedSignal = u109,
                            sendImpressions = v11,
                            viewPortBounds = v9,
                        }
                    ),
            }
        ))
    end)
)