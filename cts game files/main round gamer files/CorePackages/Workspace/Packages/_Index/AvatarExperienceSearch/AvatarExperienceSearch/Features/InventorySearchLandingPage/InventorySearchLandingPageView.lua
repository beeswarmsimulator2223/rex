-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Features.InventorySearchLandingPage.InventorySearchLandingPageView
-- Decompile time: 4.37 ms

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View
local useDesignTokens = (require(Parent.Style)).useDesignTokens
local WidgetHeader = require(Parent.AvatarExperienceUIKit).WidgetComponents.WidgetHeader
local FlexLayout = require(AvatarExperienceSearch.Components.FlexLayout)
local SearchBar = require(AvatarExperienceSearch.Components.SearchBar)
local SearchEmptyState = require(AvatarExperienceSearch.Components.SearchEmptyState)
local SuggestedItemList = require(AvatarExperienceSearch.Components.SuggestedItemList)

local function mapTokens(a1) -- Line: 17
    return {
        backgroundColor = a1.Color.Surface.Surface_0.Color3,
        backgroundTransparency = a1.Color.Surface.Surface_0.Transparency,
        recentTermsPadding = a1.Size.Size_400,
        recentTermsHeaderMargin = a1.Size.Size_300,
        emptyStatePadding = a1.Size.Size_1000,
    }
end

return function(a1)
    -- Line: 48
    -- upvalues: useDesignTokens (val), mapTokens (val), React (val), FlexLayout (val), View (val), SearchBar (val)
    -- upvalues: WidgetHeader (val), SuggestedItemList (val), SearchEmptyState (val)
    -- types: a1: table
    local v1
    local v2 = useDesignTokens(mapTokens)
    local createElement = React.createElement
    local v3 = {
        BorderSizePixel = 0,
        margin = 0,
        reverse = true,
        BackgroundColor3 = v2.backgroundColor,
        BackgroundTransparency = v2.backgroundTransparency,
        Size = UDim2.fromScale(1, 1),
        AutomaticSize = Enum.AutomaticSize.XY,
        padding = a1.padding,
        flexDirection = Enum.FillDirection.Vertical,
    }
    v3.rigidSlot = React.createElement(
        View,
        {tag = "size-full-0 auto-xy padding-medium", LayoutOrder = 0},
        {
            SearchBar = React.createElement(
                SearchBar,
                {
                    showCancelButton = true,
                    useTopBarInputBackground = true,
                    autofocus = true,
                    text = a1.initialQuery,
                    placeholder = a1.placeholder,
                    onCancel = a1.onCancel,
                    onClear = a1.onClearQuery,
                    onChange = a1.onChangeQuery,
                    onSubmit = a1.onSubmitQuery,
                    ref = a1.searchBarRef,
                    nextSelectionDown = a1.firstRecentTermRef,
                }
            ),
        }
    )

    if #a1.recentTerms > 0 then
        v1 = React.createElement(
            FlexLayout,
            {
                reverse = true,
                Size = UDim2.fromScale(1, 1),
                AutomaticSize = Enum.AutomaticSize.None,
                margin = if not a1.hasQuery then v2.recentTermsHeaderMargin else 0,
                padding = {left = v2.recentTermsPadding, right = v2.recentTermsPadding},
                flexDirection = Enum.FillDirection.Vertical,
                rigidSlot = React.createElement(
                    View,
                    {tag = "size-full-0 auto-y"},
                    {
                        RecentSearchesHeader = if not a1.hasQuery then
                            React.createElement(
                                WidgetHeader,
                                {titleText = a1.recentSearchesTitle}
                            )
                        else
                            nil,
                    }
                ),
                flexSlot = React.createElement(
                    SuggestedItemList,
                    {
                        items = a1.recentTerms,
                        firstSuggestedItemRef = a1.firstRecentTermRef,
                        nextSelectionUp = a1.searchBarRef,
                    }
                ),
            }
        )
    else
        v1 = if not a1.shouldShowEmptyState then
            nil
        else
            React.createElement(
                View,
                {
                    tag = "size-full-0 auto-xy",
                    padding = {
                        top = UDim.new(0, v2.emptyStatePadding),
                        left = UDim.new(0, v2.emptyStatePadding),
                        right = UDim.new(0, v2.emptyStatePadding),
                    },
                },
                {SearchEmptyState = React.createElement(SearchEmptyState)}
            )
    end

    v3.flexSlot = v1

    return createElement(FlexLayout, v3)
end