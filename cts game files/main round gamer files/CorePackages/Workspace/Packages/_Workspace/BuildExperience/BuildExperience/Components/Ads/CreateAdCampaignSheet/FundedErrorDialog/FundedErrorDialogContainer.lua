-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.CreateAdCampaignSheet.FundedErrorDialog.FundedErrorDialogContainer
-- Decompile time: 0.74 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local FundedErrorDialogView = require(script.Parent.FundedErrorDialogView)
local useFundedErrorDialogViewModel = require(script.Parent.useFundedErrorDialogViewModel)

return function(a1)
    -- Line: 10
    -- upvalues: useFundedErrorDialogViewModel (val), React (val), FundedErrorDialogView (val)
    return React.createElement(FundedErrorDialogView, (useFundedErrorDialogViewModel(a1)))
end