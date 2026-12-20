-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Components.OutfitsGrid.OutfitsGridContainer
-- Decompile time: 1.11 ms

local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
local Parent = AvatarSwitcher.Parent
local React = require(Parent.React)
local OutfitsGrid = require(AvatarSwitcher.Components.OutfitsGrid.OutfitsGrid)
local useOutfitsGridProps = require(AvatarSwitcher.Components.OutfitsGrid.useOutfitsGridProps)

return function() -- Line: 14; upvalues: useOutfitsGridProps (val), React (val), OutfitsGrid (val)
    return React.createElement(OutfitsGrid, (useOutfitsGridProps()))
end