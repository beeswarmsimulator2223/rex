-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Features.SearchLandingPageWidgets.SearchLandingPageWidgets
-- Decompile time: 4.74 ms

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local React = require(Parent.React)
local AXCommon = require(Parent.AXCommon)
local UIBlox = require(Parent.UIBlox)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local IxpUtils = require(Parent.IxpUtils)
local GridMetrics = UIBlox.App.Grid.GridMetrics

require(AvatarExperienceSearch.Components.SuggestedItemList)

local RecentSearchTermsWidget = require(AvatarExperienceSearch.Features.RecentSearchTermsWidget.RecentSearchTermsWidget)
local RecentlyViewedSearchItemsWidget = require(AvatarExperienceSearch.Features.RecentlyViewedSearchItemsWidget.RecentlyViewedSearchItemsWidget)

require(AvatarExperienceSearch.Features.RecentlyViewedSearchItemsWidget.useRecentlyViewedSearchItemsWidgetProps)

local AXRecentlyViewedSearchItemsIXPTest = AXCommon.Experiments.AXRecentlyViewedSearchItemsIXPTest

return function(a1)
    -- Line: 31
    -- upvalues: useTokens (val), React (val), GridMetrics (val), IxpUtils (val)
    -- upvalues: AXRecentlyViewedSearchItemsIXPTest (val), RecentSearchTermsWidget (val)
    -- upvalues: RecentlyViewedSearchItemsWidget (val)
    -- types: a1: table
    local u2 = useTokens()
    local u6, u7 = React.useState(0)
    local v1 = React.useRef(nil)
    local v2 = React.useRef(nil)
    local v3 = {u6}
    local v4 = React.useMemo(
        function() -- Line: 40; upvalues: GridMetrics (upval), u6 (val), u2 (val)
            return GridMetrics.getSmallMetrics(math.max(u6 - u2.Size.Size_400 * 2, 0), u2.Size.Size_250)
        end,
        v3
    )
    v3 = 1
    local v5 = 2
    local v6 = IxpUtils.readTestVariable(AXRecentlyViewedSearchItemsIXPTest.EnabledForUser)

    if v6 and IxpUtils.readTestVariable(AXRecentlyViewedSearchItemsIXPTest.EnabledTopVariant) then
        v3 = 2
        v5 = 1
    end

    local createElement = React.createElement
    local v7 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        AutomaticCanvasSize = Enum.AutomaticSize.XY,
        CanvasSize = UDim2.fromScale(1, 1),
        Size = UDim2.fromScale(1, 1),
        ScrollBarThickness = 0,
        ScrollingDirection = Enum.ScrollingDirection.Y,
    }

    v7[React.Change.AbsoluteSize] = function(a1) -- Line: 44; upvalues: u7 (val)
        u7(a1.AbsoluteSize.X)
    end

    local v8 = {
        UIListLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, u2.Size.Size_600),
            }
        ),
    }
    v8.UIPadding = React.createElement(
        "UIPadding",
        {PaddingBottom = UDim.new(0, u2.Size.Size_1200)}
    )
    v8.RecentSearchTermsWidget = if not (#a1.suggestedSearchTerms > 0) then
        nil
    else
        React.createElement(
            RecentSearchTermsWidget,
            {
                hasQuery = a1.hasQuery,
                items = a1.suggestedSearchTerms,
                firstSuggestedItemRef = if v3 ~= 1 then v1 else a1.firstSuggestedItemRef,
                searchBarRef = a1.searchBarRef,
                LayoutOrder = v3,
            }
        )
    v8.RecentlyViewedSearchItemsWidget = if not v6
        or a1.hasQuery or not a1.recentlyViewedItems or not (#a1.recentlyViewedItems > 0) then
        nil
    else
        React.createElement(
            RecentlyViewedSearchItemsWidget,
            {
                items = a1.recentlyViewedItems,
                firstSuggestedItemRef = if v5 ~= 1 then v2 else a1.firstSuggestedItemRef,
                nextSelectionDown = if v5 ~= 1 then a1.searchBarRef else v1,
                nextSelectionUp = if v5 ~= 1 then v1 else a1.searchBarRef,
                itemWidth = v4.itemWidth,
                itemsPerRow = v4.itemsPerRow,
                LayoutOrder = v5,
            }
        )

    return createElement("ScrollingFrame", v7, v8)
end