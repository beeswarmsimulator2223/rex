-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Features.SearchLandingPage.SearchLandingPage
-- Decompile time: 4.32 ms

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local React = require(Parent.React)
local useDesignTokens = require(Parent.Style).useDesignTokens
local AXCommon = require(Parent.AXCommon)
local useNavigationFocus = require(Parent.Navigation).useNavigationFocus
local FFlagAXAddSearchTrendingChips = require(Parent.AvatarExperienceFlags).FFlagAXAddSearchTrendingChips
local FFlagAXHideSearchTrendingChipsInAutocomplete = require(AvatarExperienceSearch.Flags.FFlagAXHideSearchTrendingChipsInAutocomplete)
local FFlagAXUnifiedAutocompleteExposureLogging = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedAutocompleteExposureLogging
local FlexLayout = require(AvatarExperienceSearch.Components.FlexLayout)
local SearchBar = require(AvatarExperienceSearch.Components.SearchBar)
local SearchViewExposureLogger = require(AvatarExperienceSearch.Components.SearchViewExposureLogger)
local SuggestedItemList = require(AvatarExperienceSearch.Components.SuggestedItemList)
local SearchEmptyState = require(AvatarExperienceSearch.Components.SearchEmptyState)
local SearchLandingPageWidgets = require(AvatarExperienceSearch.Features.SearchLandingPageWidgets.SearchLandingPageWidgets)
local TrendingSearchTermsWidgetContainer = require(AvatarExperienceSearch.Features.TrendingSearchTermsWidget.TrendingSearchTermsWidgetContainer)
local AXRecentlyViewedSearchItemsIXPTest = AXCommon.Experiments.AXRecentlyViewedSearchItemsIXPTest

local function mapTokens(a1) -- Line: 26; upvalues: AXRecentlyViewedSearchItemsIXPTest (val)
    local v1 = {
        backgroundColor = a1.Color.Surface.Surface_0.Color3,
        backgroundTransparency = a1.Color.Surface.Surface_0.Transparency,
        itemListPadding = a1.Size.Size_400,
    }
    local Size_400 = if not AXRecentlyViewedSearchItemsIXPTest.isEnabled() then
        a1.Size.Size_300
    else
        a1.Size.Size_400
    v1.searchBarPadding = Size_400
    v1.emptyStatePadding = a1.Size.Size_1000
    v1.spaceBetweenSearchAndList = a1.Size.Size_200

    return v1
end

return function(a1)
    -- Line: 54
    -- upvalues: useDesignTokens (val), mapTokens (val), AXRecentlyViewedSearchItemsIXPTest (val)
    -- upvalues: useNavigationFocus (val), React (val), FFlagAXAddSearchTrendingChips (val)
    -- upvalues: FFlagAXHideSearchTrendingChipsInAutocomplete (val), FlexLayout (val), SearchBar (val)
    -- upvalues: FFlagAXUnifiedAutocompleteExposureLogging (val), SearchViewExposureLogger (val)
    -- upvalues: TrendingSearchTermsWidgetContainer (val), SuggestedItemList (val), SearchEmptyState (val)
    -- upvalues: SearchLandingPageWidgets (val)
    local v1 = useDesignTokens(mapTokens)

    if AXRecentlyViewedSearchItemsIXPTest.isEnabled() then
        local u8 = useNavigationFocus()
        local v2 = {u8}

        React.useEffect(
            function() -- Line: 63; upvalues: u8 (val), a1 (val)
                if u8 and a1.searchBarRef and a1.searchBarRef.current then
                    a1.searchBarRef.current:CaptureFocus()
                end
            end,
            v2
        )
    end

    local v3 = #a1.suggestedSearchTerms > 0
    local v4 = FFlagAXAddSearchTrendingChips

    if FFlagAXHideSearchTrendingChipsInAutocomplete then
        v4 = v4 and not a1.hasQuery
    end

    local createElement = React.createElement
    local v5 = {
        BorderSizePixel = 0,
        margin = 0,
        reverse = true,
        BackgroundColor3 = v1.backgroundColor,
        BackgroundTransparency = v1.backgroundTransparency,
        Size = UDim2.fromScale(1, 1),
        AutomaticSize = Enum.AutomaticSize.XY,
        padding = a1.padding,
        flexDirection = Enum.FillDirection.Vertical,
    }
    v5.rigidSlot = React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = 0,
            Size = UDim2.fromScale(1, 0),
            AutomaticSize = Enum.AutomaticSize.XY,
        },
        {
            SearchBarFramePadding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, v1.searchBarPadding),
                    PaddingBottom = UDim.new(0, v1.searchBarPadding),
                    PaddingLeft = UDim.new(0, v1.searchBarPadding),
                    PaddingRight = UDim.new(0, v1.searchBarPadding),
                }
            ),
            Layout = if not FFlagAXAddSearchTrendingChips then
                nil
            else
                React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, v1.spaceBetweenSearchAndList),
                    }
                ),
            SearchBar = React.createElement(
                SearchBar,
                {
                    showCancelButton = true,
                    autofocus = true,
                    onCancel = a1.onCancelSearch,
                    onClear = a1.onClearSearch,
                    onChange = a1.onChangeSearchQuery,
                    onSubmit = a1.onSubmitSearch,
                    ref = a1.searchBarRef,
                    nextSelectionDown = a1.firstSuggestedItemRef,
                }
            ),
            SearchViewExposureLogger = if not FFlagAXUnifiedAutocompleteExposureLogging then
                nil
            else
                React.createElement(SearchViewExposureLogger),
            TrendingSearchTermsWidget = if not v4 then
                nil
            else
                React.createElement(
                    TrendingSearchTermsWidgetContainer,
                    {LayoutOrder = 1, onSubmitSearch = a1.onSubmitSearch}
                ),
        }
    )
    v5.flexSlot = if AXRecentlyViewedSearchItemsIXPTest.isEnabled() then
        if a1.shouldShowEmptyState then
            React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Size = UDim2.fromScale(1, 0),
                },
                {
                    EmptyStatePadding = React.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0, v1.emptyStatePadding),
                            PaddingLeft = UDim.new(0, v1.emptyStatePadding),
                            PaddingRight = UDim.new(0, v1.emptyStatePadding),
                        }
                    ),
                    SearchEmptyState = React.createElement(SearchEmptyState),
                }
            )
        else
            if not AXRecentlyViewedSearchItemsIXPTest.isEnabled() then
                nil
            else
                React.createElement(
                    SearchLandingPageWidgets,
                    {
                        hasQuery = a1.hasQuery,
                        suggestedSearchTerms = a1.suggestedSearchTerms,
                        recentlyViewedItems = a1.recentlyViewedItems,
                        searchBarRef = a1.searchBarRef,
                        firstSuggestedItemRef = a1.firstSuggestedItemRef,
                    }
                )
    else
        if v3 then
            React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    AutomaticSize = Enum.AutomaticSize.XY,
                    Size = UDim2.fromScale(1, 1),
                },
                {
                    Padding = React.createElement(
                        "UIPadding",
                        {
                            PaddingLeft = UDim.new(0, v1.itemListPadding),
                            PaddingRight = UDim.new(0, v1.itemListPadding),
                        }
                    ),
                    SuggestedItemList = React.createElement(
                        SuggestedItemList,
                        {
                            items = a1.suggestedSearchTerms,
                            firstSuggestedItemRef = a1.firstSuggestedItemRef,
                            nextSelectionUp = a1.searchBarRef,
                        }
                    ),
                }
            )
        else
            if a1.shouldShowEmptyState then
                React.createElement(
                    "Frame",
                    {
                        BorderSizePixel = 0,
                        BackgroundTransparency = 1,
                        AutomaticSize = Enum.AutomaticSize.XY,
                        Size = UDim2.fromScale(1, 0),
                    },
                    {
                        EmptyStatePadding = React.createElement(
                            "UIPadding",
                            {
                                PaddingTop = UDim.new(0, v1.emptyStatePadding),
                                PaddingLeft = UDim.new(0, v1.emptyStatePadding),
                                PaddingRight = UDim.new(0, v1.emptyStatePadding),
                            }
                        ),
                        SearchEmptyState = React.createElement(SearchEmptyState),
                    }
                )
            else
                if not AXRecentlyViewedSearchItemsIXPTest.isEnabled() then
                    nil
                else
                    React.createElement(
                        SearchLandingPageWidgets,
                        {
                            hasQuery = a1.hasQuery,
                            suggestedSearchTerms = a1.suggestedSearchTerms,
                            recentlyViewedItems = a1.recentlyViewedItems,
                            searchBarRef = a1.searchBarRef,
                            firstSuggestedItemRef = a1.firstSuggestedItemRef,
                        }
                    )

    return createElement(FlexLayout, v5)
end