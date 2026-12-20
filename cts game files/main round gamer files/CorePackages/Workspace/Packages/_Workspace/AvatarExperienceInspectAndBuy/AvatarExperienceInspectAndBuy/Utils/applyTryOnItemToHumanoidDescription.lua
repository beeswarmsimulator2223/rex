-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceInspectAndBuy.AvatarExperienceInspectAndBuy.Utils.applyTryOnItemToHumanoidDescription
-- Decompile time: 10.77 ms

local AvatarExperienceInspectAndBuy = script:FindFirstAncestor("AvatarExperienceInspectAndBuy")
local Parent = AvatarExperienceInspectAndBuy.Parent
local AXCommon = require(Parent.AXCommon)
local AvatarExperienceModel = require(Parent.AvatarExperienceModel)
local Cryo = require(Parent.Cryo)
local Constants = AXCommon.Constants
local ItemTypeEnum = AvatarExperienceModel.Enums.ItemTypeEnum
local ASSET_TYPE_TO_ACCESSORY_TYPE = Constants.ASSET_TYPE_TO_ACCESSORY_TYPE
local ASSET_TYPE_NAME_TO_ID_STRING = Constants.ASSET_TYPE_NAME_TO_ID_STRING
local ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP = Constants.ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP
local LAYERED_CLOTHING_ORDER = Constants.LAYERED_CLOTHING_ORDER
local LAYERED_ASSET_TYPES = Constants.LAYERED_ASSET_TYPES
local BODY_BUNDLE_TYPE_ID = Constants.BODY_BUNDLE_TYPE_ID
local SHOES_BUNDLE_TYPE_ID = Constants.SHOES_BUNDLE_TYPE_ID
local DYNAMIC_HEAD_BUNDLE_TYPE_ID = Constants.DYNAMIC_HEAD_BUNDLE_TYPE_ID

require(AvatarExperienceInspectAndBuy.Types)

local function v1(a1, a2)
    -- Line: 25
    -- upvalues: LAYERED_CLOTHING_ORDER (val), ASSET_TYPE_TO_ACCESSORY_TYPE (val), LAYERED_ASSET_TYPES (val)
    -- types: a1: string, a2: string
    local v1 = tonumber(a2) or 0
    return {
        AssetId = v1,
        Order = LAYERED_CLOTHING_ORDER[a1],
        AccessoryType = ASSET_TYPE_TO_ACCESSORY_TYPE[a1],
        IsLayered = LAYERED_ASSET_TYPES[a1] ~= nil,
    }
end

local function v2(a1, a2) -- Line: 44; upvalues: Cryo (val); types: a1: table, a2: table
    return Cryo.List.filter(
        a1,
        function(a1) -- Line: 48; upvalues: a2 (val)
            for i, j in a2 do
                if a1.AccessoryType == j then
                    return false
                end
            end

            return true
        end
    )
end

local function u31(a1, a2)
    -- Line: 61
    -- upvalues: ASSET_TYPE_TO_ACCESSORY_TYPE (val), LAYERED_CLOTHING_ORDER (val), LAYERED_ASSET_TYPES (val)
    -- types: a1: table, a2: table?
    local assetType, id, v1, v2
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6 = a2

    for i, j in a1, v4, v5 do
        assetType = j.assetType
        id = j.id

        if assetType and id then
            v1 = ASSET_TYPE_TO_ACCESSORY_TYPE[assetType]
            v2 = true

            if v6 then
                v2 = false

                for k, n in v6 do
                    if v1 == n then
                        v2 = true
                        break
                    end
                end
            end

            if v2 and v1 then
                table.insert(
                    v3,
                    {
                        AssetId = tonumber(id) or 0,
                        Order = LAYERED_CLOTHING_ORDER[assetType],
                        AccessoryType = ASSET_TYPE_TO_ACCESSORY_TYPE[assetType],
                        IsLayered = LAYERED_ASSET_TYPES[assetType] ~= nil,
                    }
                )
            end
        end
    end

    return v3
end

local function u32(a1, a2) -- Line: 98; upvalues: Cryo (val); types: a1: userdata, a2: table
    local Accessories = a1:GetAccessories(true)
    local u6 = {}

    for i, j in a2 do
        table.insert(u6, j.AccessoryType)
    end

    a1:SetAccessories(
        Cryo.List.join(
            Cryo.List.filter(
                Accessories,
                function(a1) -- Line: 48; upvalues: u6 (val)
                    for i, j in u6 do
                        if a1.AccessoryType == j then
                            return false
                        end
                    end

                    return true
                end
            ),
            a2
        ),
        true
    )
end

return function(a1, a2)
    -- Line: 117
    -- upvalues: ItemTypeEnum (val), ASSET_TYPE_TO_ACCESSORY_TYPE (val)
    -- upvalues: ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP (val), ASSET_TYPE_NAME_TO_ID_STRING (val)
    -- upvalues: LAYERED_CLOTHING_ORDER (val), LAYERED_ASSET_TYPES (val), u32 (val), BODY_BUNDLE_TYPE_ID (val)
    -- upvalues: u31 (val), SHOES_BUNDLE_TYPE_ID (val), DYNAMIC_HEAD_BUNDLE_TYPE_ID (val)
    -- types: a2: userdata
    local v1, v2

    if a1.itemType == ItemTypeEnum.Asset then
        if ASSET_TYPE_TO_ACCESSORY_TYPE[a1.itemSubType]
            or ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP[a1.itemSubType] then
            local itemSubType = a1.itemSubType
            local itemId = a1.itemId
            local v3 = ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP[itemSubType]

            if not itemId or itemSubType == ASSET_TYPE_NAME_TO_ID_STRING.Gear then
                if v3 and itemId then
                    a2[v3] = itemId
                end
            elseif ASSET_TYPE_TO_ACCESSORY_TYPE[itemSubType] then
                u32(
                    a2,
                    {
                        {
                            AssetId = tonumber(itemId) or 0,
                            Order = LAYERED_CLOTHING_ORDER[itemSubType],
                            AccessoryType = ASSET_TYPE_TO_ACCESSORY_TYPE[itemSubType],
                            IsLayered = LAYERED_ASSET_TYPES[itemSubType] ~= nil,
                        },
                    }
                )
            elseif v3 and itemId then
                a2[v3] = itemId
            end
        end
    end

    if a1.itemType == ItemTypeEnum.Bundle
        and a1.assetsInBundle
        and a1.itemSubType == BODY_BUNDLE_TYPE_ID then
        local assetType
        v1 = u31(
            a1.assetsInBundle,
            {Enum.AccessoryType.Hair}
        )

        if #v1 > 0 then
            u32(a2, v1)
        end

        for i, j in a1.assetsInBundle do
            assetType = j.assetType

            if assetType then
                v2 = ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP[assetType]

                if ASSET_TYPE_TO_ACCESSORY_TYPE[assetType] ~= Enum.AccessoryType.Hair
                    and v2
                    and j.id then
                    a2[v2] = j.id
                end
            end
        end
    end

    if a1.itemSubType == SHOES_BUNDLE_TYPE_ID and a1.assetsInBundle then
        v1 = u31(
            a1.assetsInBundle,
            {Enum.AccessoryType.LeftShoe, Enum.AccessoryType.RightShoe}
        )

        if #v1 > 0 then
            u32(a2, v1)
        end
    end

    if a1.itemSubType == DYNAMIC_HEAD_BUNDLE_TYPE_ID and a1.assetsInBundle then
        local assetType_2, id

        for k, n in a1.assetsInBundle do
            assetType_2 = n.assetType
            id = n.id

            if assetType_2 then
                v2 = ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP[assetType_2]

                if v2 and id then
                    a2[v2] = id
                end
            end
        end
    end
end