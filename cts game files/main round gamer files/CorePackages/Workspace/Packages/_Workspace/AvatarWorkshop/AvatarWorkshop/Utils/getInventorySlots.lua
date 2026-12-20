-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.getInventorySlots
-- Decompile time: 3.18 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Foundation = require(Parent.Foundation)

require(AvatarWorkshop.Stores.AvatarStateTypes)

local InventoryPagesData = require(AvatarWorkshop.Constants.InventoryPagesData)
local InventorySlotsData = require(AvatarWorkshop.Constants.InventorySlotsData)

require(AvatarWorkshop.Components.ItemSlots.ItemSlotCard)

local BodyPartColors = require(script.Parent.BodyPartColors)
local getEquippedAssetIdsOfTypes = require(script.Parent.getEquippedAssetIdsOfTypes)
local CirclePlus = Foundation.Enums.IconName.CirclePlus

local function getSlotAssetIds(a1, a2)
    -- Line: 30
    -- upvalues: InventorySlotsData (val), InventoryPagesData (val), getEquippedAssetIdsOfTypes (val)
    -- types: a1: string
    local v1
    local v2 = InventorySlotsData[a1]
    local v3 = InventoryPagesData[a1]
    local equippedAssetTypes = v2 and v2.equippedAssetTypes or v3 and v3.assetTypes

    if equippedAssetTypes == nil then
        return {}
    end

    local v4 = {}

    for i, j in getEquippedAssetIdsOfTypes(a2, equippedAssetTypes) do
        v1 = tonumber(j)

        if v1 then
            table.insert(v4, v1)
        end
    end

    return v4
end

return function(a1, a2)
    -- Line: 49
    -- upvalues: InventorySlotsData (val), CirclePlus (val), BodyPartColors (val), getSlotAssetIds (val)
    -- types: a1: string
    local v1 = InventorySlotsData[a1]
    local placeholderIcon = if not v1 then CirclePlus else v1.placeholderIcon
    local v2 = {slotType = "Asset", content = {placeholderIcon = placeholderIcon}}

    if a2 == nil then
        return {v2}
    end

    if v1 and v1.showsBody then
        local humanoidDescription = a2.humanoidDescription
        return {
            {
                slotType = "Body",
                content = {
                    head = humanoidDescription.Head,
                    torso = humanoidDescription.Torso,
                    rightArm = humanoidDescription.RightArm,
                    leftArm = humanoidDescription.LeftArm,
                    rightLeg = humanoidDescription.RightLeg,
                    leftLeg = humanoidDescription.LeftLeg,
                },
            },
        }
    end

    if v1 and v1.showsSkinColors then
        return {
            {
                slotType = "SkinColor",
                content = {skinColors = BodyPartColors.getColors(a2.humanoidDescription)},
            },
        }
    end

    local v3 = getSlotAssetIds(a1, a2)

    if #v3 == 0 then
        return {v2}
    end

    local v4 = {}

    for i, j in v3 do
        table.insert(
            v4,
            {slotType = "Asset", content = {assetId = j, placeholderIcon = placeholderIcon}}
        )
    end

    return v4
end