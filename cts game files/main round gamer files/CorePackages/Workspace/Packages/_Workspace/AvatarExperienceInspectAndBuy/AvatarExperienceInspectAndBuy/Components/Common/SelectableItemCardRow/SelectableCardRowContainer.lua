-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.Common.SelectableItemCardRow.SelectableCardRowContainer
-- Decompile time: 1.34 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceInspectAndBuy")).Parent
local React = require(Parent.React)
local SelectableItemCardRowView = require(script.Parent.SelectableItemCardRowView)
local useSelectableRowViewModel = require(script.Parent.useSelectableRowViewModel)

return function(a1)
    -- Line: 10
    -- upvalues: useSelectableRowViewModel (val), React (val), SelectableItemCardRowView (val)
    return React.createElement(SelectableItemCardRowView, (useSelectableRowViewModel(a1)))
end