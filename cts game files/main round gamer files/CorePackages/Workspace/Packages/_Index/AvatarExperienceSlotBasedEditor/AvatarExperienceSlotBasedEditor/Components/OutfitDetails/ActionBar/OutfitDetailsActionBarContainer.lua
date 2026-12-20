-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Components.OutfitDetails.ActionBar.OutfitDetailsActionBarContainer
-- Decompile time: 0.50 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")).Parent
local React = require(Parent.React)
local OutfitDetailsActionBar = require(script.Parent.OutfitDetailsActionBar)
local useOutfitDetailsActionBarProps = require(script.Parent.useOutfitDetailsActionBarProps)

return function(a1)
    -- Line: 9
    -- upvalues: useOutfitDetailsActionBarProps (val), React (val), OutfitDetailsActionBar (val)
    return React.createElement(OutfitDetailsActionBar, (useOutfitDetailsActionBarProps(a1)))
end