-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.CreatorCreditSheet.CreatorCreditPageContainer
-- Decompile time: 1.91 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local CreatorCreditPageView = require(script.Parent.CreatorCreditPageView)
local DailyLimitBottomSheet = require(script.Parent.DailyLimitBottomSheet)
local useCreatorCreditPageViewModel = require(script.Parent.useCreatorCreditPageViewModel)

return function(a1)
    -- Line: 12
    -- upvalues: useCreatorCreditPageViewModel (val), React (val), CreatorCreditPageView (val)
    -- upvalues: DailyLimitBottomSheet (val)
    -- types: a1: table
    local v1 = useCreatorCreditPageViewModel()
    return React.createElement(
        React.Fragment,
        nil,
        {
            Page = React.createElement(CreatorCreditPageView, v1.pageProps),
            LimitSheet = React.createElement(DailyLimitBottomSheet, v1.limitSheetProps),
        }
    )
end