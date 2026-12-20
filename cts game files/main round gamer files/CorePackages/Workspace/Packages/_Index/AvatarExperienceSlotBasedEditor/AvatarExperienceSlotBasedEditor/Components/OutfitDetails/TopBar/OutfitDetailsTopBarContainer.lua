-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSlotBasedEditor.AvatarExperienceSlotBasedEditor.Components.OutfitDetails.TopBar.OutfitDetailsTopBarContainer
-- Decompile time: 0.50 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceSlotBasedEditor")).Parent
local React = require(Parent.React)
local OutfitDetailsTopBar = require(script.Parent.OutfitDetailsTopBar)
local useOutfitDetailsTopBarProps = require(script.Parent.useOutfitDetailsTopBarProps)

return function(a1) -- Line: 9; upvalues: useOutfitDetailsTopBarProps (val), React (val), OutfitDetailsTopBar (val)
    return React.createElement(OutfitDetailsTopBar, (useOutfitDetailsTopBarProps(a1)))
end