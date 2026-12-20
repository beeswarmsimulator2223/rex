-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.CreatorCreditSheet.CreatorCreditBalanceChip.CreatorCreditBalanceChipContainer
-- Decompile time: 0.80 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local CreatorCreditBalanceChipView = require(script.Parent.CreatorCreditBalanceChipView)
local useCreatorCreditBalanceChipViewModel = require(script.Parent.useCreatorCreditBalanceChipViewModel)

return function()
    -- Line: 9
    -- upvalues: useCreatorCreditBalanceChipViewModel (val), React (val), CreatorCreditBalanceChipView (val)
    return React.createElement(CreatorCreditBalanceChipView, (useCreatorCreditBalanceChipViewModel()))
end