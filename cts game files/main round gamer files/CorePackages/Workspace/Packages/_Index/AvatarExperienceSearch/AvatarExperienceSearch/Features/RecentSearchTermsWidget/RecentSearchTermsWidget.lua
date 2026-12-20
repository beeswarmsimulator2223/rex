-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Features.RecentSearchTermsWidget.RecentSearchTermsWidget
-- Decompile time: 1.78 ms

local AvatarExperienceSearch = script:FindFirstAncestor("AvatarExperienceSearch")
local Parent = AvatarExperienceSearch.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useTokens = require(Parent.Foundation).Hooks.useTokens
local AvatarExperienceUIKit = require(Parent.AvatarExperienceUIKit)
local WidgetHeader = AvatarExperienceUIKit.WidgetComponents.WidgetHeader
local WidgetLayout = AvatarExperienceUIKit.WidgetComponents.WidgetLayout
local SuggestedItemList = require(AvatarExperienceSearch.Components.SuggestedItemList)
local u30 = {widgetTitle = "Feature.Avatar.Label.SearchLandingPage.Title.RecentSearches"}

return function(a1)
    -- Line: 26
    -- upvalues: useTokens (val), useLocalization (val), u30 (val), React (val), WidgetLayout (val), WidgetHeader (val)
    -- upvalues: SuggestedItemList (val)
    -- types: a1: table
    local v1 = useTokens()
    return React.createElement(
        WidgetLayout,
        {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
            Size = UDim2.fromScale(1, 1),
            LayoutOrder = a1.LayoutOrder,
            padding = {
                left = UDim.new(0, v1.Size.Size_400),
                right = UDim.new(0, v1.Size.Size_400),
            },
            headerSlot = if not a1.hasQuery then
                React.createElement(
                    WidgetHeader,
                    {titleText = (useLocalization(u30)).widgetTitle}
                )
            else
                nil,
            contentSlot = React.createElement(
                SuggestedItemList,
                {
                    disableScroll = true,
                    items = a1.items,
                    firstSuggestedItemRef = a1.firstSuggestedItemRef,
                }
            ),
        }
    )
end