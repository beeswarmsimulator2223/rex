-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Features.TrendingSearchTermsWidget.TrendingSearchTermsWidgetContainer
-- Decompile time: 0.54 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceSearch")).Parent
local React = require(Parent.React)
local TrendingSearchTermsWidget = require(script.Parent.TrendingSearchTermsWidget)
local useTrendingSearchTermsWidgetProps = require(script.Parent.useTrendingSearchTermsWidgetProps)

return function(a1)
    -- Line: 14
    -- upvalues: useTrendingSearchTermsWidgetProps (val), React (val), TrendingSearchTermsWidget (val)
    -- types: a1: table
    return React.createElement(
        TrendingSearchTermsWidget,
        {
            chips = (useTrendingSearchTermsWidgetProps({onSubmitSearch = a1.onSubmitSearch})).chips,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end