-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.Components.FilterPillCarousel
-- Decompile time: 4.60 ms

local GameFilters = script:FindFirstAncestor("GameFilters")
local Parent = GameFilters.Parent
local Cryo = require(Parent.Cryo)

require(Parent.DiscoveryTypes)

local React = require(Parent.React)
local ScreenSizeImpressionsTracker = require(Parent.Impressions).ScreenSizeImpressionsTracker
local FrameBoundsImpressionsTracker = require(Parent.Impressions).FrameBoundsImpressionsTracker
local VariableItemWidthCarousel = require(Parent.VariableItemWidthCarousel).VariableItemWidthCarousel
local useCollectionImpressionsSignal = require(Parent.CollectionViews).useCollectionImpressionsSignal
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local FilterPill = require(GameFilters.Components.FilterPill)
local FFlagLuaAppUseFrameBoundsImpressions = require(Parent.SharedFlags).FFlagLuaAppUseFrameBoundsImpressions

require(GameFilters.FilterCallbackTypes)

return function(a1)
    -- Line: 41
    -- upvalues: useTokens (val), React (val), useCollectionImpressionsSignal (val), normalizeFontFace (val)
    -- upvalues: FilterPill (val), Cryo (val), VariableItemWidthCarousel (val)
    -- upvalues: FFlagLuaAppUseFrameBoundsImpressions (val), FrameBoundsImpressionsTracker (val)
    -- upvalues: ScreenSizeImpressionsTracker (val)
    -- types: a1: table
    local u2 = useTokens()
    local u6, u7 = React.useState({})
    local v1 = React.useRef(nil)
    local u14 = "FilterPillCarousel_" .. a1.sortIndex
    local v2, v3 = useCollectionImpressionsSignal(a1.scrollViewPositionChangedSignal)

    return React.createElement(
        React.Fragment,
        nil,
        {
            FilterCarousel = React.createElement(
                VariableItemWidthCarousel,
                {
                    scrollButtonEnabled = true,
                    title = if not a1.title then
                        ""
                    else
                        if a1.title ~= "" then
                            (React.useCallback(
                                function()
                                    -- Line: 59
                                    -- upvalues: u2 (val), React (upval), a1 (val), normalizeFontFace (upval)
                                    local BodyMedium = u2.Typography.BodyMedium
                                    local Muted = u2.Color.Content.Muted

                                    return React.createElement(
                                        "TextLabel",
                                        {
                                            BackgroundTransparency = 1,
                                            TextWrapped = false,
                                            LayoutOrder = 1,
                                            Text = a1.title,
                                            Size = UDim2.new(0, 0, 0, 0),
                                            AutomaticSize = Enum.AutomaticSize.XY,
                                            FontFace = normalizeFontFace(BodyMedium.Font),
                                            TextSize = BodyMedium.FontSize,
                                            TextTransparency = Muted.Transparency,
                                            TextColor3 = Muted.Color3,
                                            TextTruncate = Enum.TextTruncate.SplitWord,
                                            TextXAlignment = Enum.TextXAlignment.Left,
                                        }
                                    )
                                end,
                                {a1.title, u2}
                            ))
                        else
                            "",
                    items = a1.filters,
                    renderItem = React.useCallback(
                        function(a1_2, a2)
                            -- Line: 81
                            -- upvalues: React (upval), FilterPill (upval), a1 (val), u14 (val), u7 (val), Cryo (upval)
                            -- upvalues: u6 (val)
                            -- types: a2: number
                            return React.createElement(
                                FilterPill,
                                {
                                    analyticsInfo = a1.analyticsInfo,
                                    filter = a1_2,
                                    impressionsTag = u14,
                                    index = a2,
                                    onFilterApplied = a1.onFilterApplied,
                                    onAbsoluteSizeChanged = function(a1)
                                        -- Line: 88
                                        -- upvalues: u7 (upval), Cryo (upval), u6 (upval), a2 (val)
                                        -- types: a1: userdata?
                                        if a1 then
                                            local v1 = u7
                                            local join = Cryo.Dictionary.join
                                            local v2 = u6
                                            local v3 = {}
                                            v3[a2] = a1.AbsoluteSize.X

                                            v1(join(v2, v3))
                                        end
                                    end,
                                    pageContext = a1.pageContext,
                                    sendFilterClick = a1.sendFilterClick,
                                }
                            )
                        end,
                        {
                            a1.analyticsInfo,
                            u14,
                            a1.onFilterApplied,
                            u6,
                            a1.pageContext,
                            a1.sendFilterClick,
                        }
                    ),
                    onCanvasPositionChanged = v3,
                    calculateItemWidth = React.useCallback(
                        function(a1) -- Line: 107; upvalues: u6 (val); types: a1: number
                            return u6[a1] or 0
                        end,
                        {u6}
                    ),
                    itemHeight = u2.Size.Size_800,
                    headerContentPadding = u2.Padding.XSmall,
                    itemPadding = u2.Padding.XSmall,
                    sideMargin = a1.sideMargin,
                    LayoutOrder = a1.sortIndex,
                    scrollingFrameRef = v1,
                    ref = a1.containerRef,
                }
            ),
            ImpressionsTracker = React.createElement(
                if not FFlagLuaAppUseFrameBoundsImpressions then ScreenSizeImpressionsTracker else FrameBoundsImpressionsTracker,
                {
                    impressionsTag = u14,
                    pageContext = a1.pageContext,
                    parentRef = v1,
                    scrollViewPositionChangedSignal = v2,
                    sendImpressions = a1.sendImpressions,
                    dataUpdatedTimestamp = a1.dataUpdatedTimestamp,
                }
            ),
        }
    )
end