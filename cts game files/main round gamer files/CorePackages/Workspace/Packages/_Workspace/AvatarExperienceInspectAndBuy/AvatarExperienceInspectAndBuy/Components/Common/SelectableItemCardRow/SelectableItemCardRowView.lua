-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Components.Common.SelectableItemCardRow.SelectableItemCardRowView
-- Decompile time: 2.28 ms

local Parent = script:FindFirstAncestor("AvatarExperienceInspectAndBuy").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local CatalogRowItemCard = (require(Parent.AXCommon)).Components.CatalogItemCard.CatalogRowItemCard

return function(a1) -- Line: 49; upvalues: React (val), Foundation (val), CatalogRowItemCard (val); types: a1: table
    local v1
    local createElement = React.createElement
    local View = Foundation.View
    local v2 = {
        tag = "row align-y-top gap-medium auto-xy",
        testId = "SelectableItemCardRowView",
        LayoutOrder = a1.LayoutOrder,
    }
    local v3 = {}

    if not a1.isSelectionEnabled then
        v1 = nil
    else
        local createElement_2 = React.createElement
        local Checkbox = Foundation.Checkbox
        local v4 = {
            label = "",
            LayoutOrder = 1,
            isChecked = a1.isSelected,
            isDisabled = a1.isSelectionDisabled,
            onActivated = a1.onSelectionToggled,
        }
        local checkboxSize = a1.checkboxSize or Foundation.Enums.InputSize.Small
        v4.size = checkboxSize
        v1 = createElement_2(Checkbox, v4)
    end

    v3.SelectionCheckbox = v1
    v3.ItemCard = React.createElement(CatalogRowItemCard, a1.cardProps)

    return createElement(View, v2, v3)
end