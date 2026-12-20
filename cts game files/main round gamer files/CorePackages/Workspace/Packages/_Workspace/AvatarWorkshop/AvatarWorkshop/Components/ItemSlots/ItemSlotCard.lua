-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.ItemSlots.ItemSlotCard
-- Decompile time: 2.03 ms

local Parent = (script:FindFirstAncestor("AvatarWorkshop")).Parent
local React = require(Parent.React)
local ItemSlotCardBase = require(script.Parent.ItemSlotCardBase)
local AssetSlot = require(script.Parent.AssetSlot)
local BodySlot = require(script.Parent.BodySlot)
local SkinColorSlot = require(script.Parent.SkinColorSlot)

return function(a1)
    -- Line: 45
    -- upvalues: React (val), AssetSlot (val), BodySlot (val), SkinColorSlot (val), ItemSlotCardBase (val)
    -- types: a1: table
    local v1 = nil
    local v2 = false

    if a1.slotType == "Asset" then
        local slotContent = a1.slotContent
        v1 = React.createElement(
            AssetSlot,
            {assetId = slotContent.assetId, placeholderIcon = slotContent.placeholderIcon}
        )
        v2 = slotContent.assetId == nil
    elseif a1.slotType == "Body" then
        local slotContent_2 = a1.slotContent
        v1 = React.createElement(
            BodySlot,
            {
                head = slotContent_2.head,
                torso = slotContent_2.torso,
                rightArm = slotContent_2.rightArm,
                leftArm = slotContent_2.leftArm,
                rightLeg = slotContent_2.rightLeg,
                leftLeg = slotContent_2.leftLeg,
            }
        )
    elseif a1.slotType == "SkinColor" then
        v1 = React.createElement(
            SkinColorSlot,
            {skinColors = a1.slotContent.skinColors}
        )
    end

    return React.createElement(
        ItemSlotCardBase,
        {
            title = a1.text,
            selected = a1.selected,
            transparent = v2,
            onActivated = function() -- Line: 76; upvalues: a1 (val)
                a1.onActivated(a1.id)
            end,
            LayoutOrder = a1.LayoutOrder,
        },
        {SlotContent = v1}
    )
end