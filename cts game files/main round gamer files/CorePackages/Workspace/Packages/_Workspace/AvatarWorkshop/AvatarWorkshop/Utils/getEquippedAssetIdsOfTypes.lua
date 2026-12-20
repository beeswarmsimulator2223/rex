-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.getEquippedAssetIdsOfTypes
-- Decompile time: 9.12 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local AvatarAssetTypeMappings = require(AvatarWorkshop.Constants.AvatarAssetTypeMappings)

require(AvatarWorkshop.Stores.AvatarStateTypes)

local HumanoidDescriptionAssets = require(script.Parent.HumanoidDescriptionAssets)
local assetTypeToAccessoryType = AvatarAssetTypeMappings.assetTypeToAccessoryType
local assetTypeToMakeupType = AvatarAssetTypeMappings.assetTypeToMakeupType
local getPropertyAsset = HumanoidDescriptionAssets.getPropertyAsset

local function getEquippedEmoteIds(a1) -- Line: 18; types: a1: userdata
    local v1
    local Emotes = a1:GetEmotes()
    local EquippedEmotes = a1:GetEquippedEmotes()

    table.sort(
        EquippedEmotes,
        function(a1, a2) -- Line: 21
            return a1.Slot < a2.Slot
        end
    )

    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in EquippedEmotes, v3, v4 do
        v1 = Emotes[j.Name]

        if v1 then
            for k, n in v1 do
                table.insert(v2, n)
            end
        end
    end

    return v2
end

local function getEquippedMakeupIds(a1, a2, a3) -- Line: 39; types: a1: userdata, a2: table, a3: table
    local v1 = {}

    for i, j in a1:GetChildren() do
        if j:IsA("MakeupDescription") and a2[j.MakeupType] then
            table.insert(v1, j)
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 50
            if a1.Order ~= a2.Order then
                return a1.Order < a2.Order
            end

            return a1.AssetId < a2.AssetId
        end
    )

    for k, n in v1 do
        table.insert(a3, (tostring(n.AssetId)))
    end

    return a3
end

return function(a1, a2)
    -- Line: 63
    -- upvalues: assetTypeToAccessoryType (val), assetTypeToMakeupType (val), getEquippedMakeupIds (val)
    -- upvalues: getEquippedEmoteIds (val), getPropertyAsset (val)
    -- types: a2: table
    local v1, v2
    local humanoidDescription = a1.humanoidDescription
    local v3 = {}
    local v4 = {}
    local v5 = {}
    local v6 = nil
    local v7 = nil
    local v8, v9 = a2, a1

    for i, j in a2, v6, v7 do
        v1 = assetTypeToAccessoryType[j]

        if v1 then
            v4[v1] = true
        end

        v2 = assetTypeToMakeupType[j]

        if v2 then
            v5[v2] = true
        end
    end

    if next(v4) ~= nil then
        for k, n in humanoidDescription:GetAccessories(true) do
            if v4[n.AccessoryType] then
                table.insert(v3, (tostring(n.AssetId)))
            end
        end
    end

    if next(v5) ~= nil then
        v3 = getEquippedMakeupIds(humanoidDescription, v5, v3)
    end

    v6 = nil
    v7 = nil

    for m, i5 in v8, v6, v7 do
        if i5 ~= Enum.AvatarAssetType.Gear then
            if i5 ~= Enum.AvatarAssetType.EmoteAnimation then
                v1 = getPropertyAsset(humanoidDescription, i5)

                if v1 and v1 ~= 0 and not table.find(v3, (tostring(v1))) then
                    table.insert(v3, (tostring(v1)))
                end
            else
                for i6, i7 in getEquippedEmoteIds(humanoidDescription) do
                    table.insert(v3, (tostring(i7)))
                end
            end
        elseif v9.gearId then
            table.insert(v3, (tostring(v9.gearId)))
        end
    end

    return v3
end