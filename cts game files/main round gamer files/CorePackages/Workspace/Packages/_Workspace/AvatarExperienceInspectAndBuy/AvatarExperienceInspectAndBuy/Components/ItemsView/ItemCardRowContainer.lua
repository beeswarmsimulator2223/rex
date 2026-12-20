-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.ItemsView.ItemCardRowContainer
-- Decompile time: 2.23 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local React = require(Parent.React)
local AXCommon = require(Parent.AXCommon)

require(AvatarExperienceInspectAndBuy.Types)

local useItemCardRowProps = require(AvatarExperienceInspectAndBuy.Components.useItemCardRowProps)
require(AvatarExperienceInspectAndBuy.Enums.ViewType)

local CatalogRowItemCard = AXCommon.Components.CatalogItemCard.CatalogRowItemCard

return function(a1)
    -- Line: 19
    -- upvalues: useItemCardRowProps (val), React (val), CatalogRowItemCard (val)
    -- types: a1: table
    return React.createElement(CatalogRowItemCard, (useItemCardRowProps(a1.item, a1.LayoutOrder, a1.view, a1.onItemCardActivated, a1.itemCardWidth)))
end