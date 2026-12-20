-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.Humanoid.getHumanoidDescriptionFromState
-- Decompile time: 7.33 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local mutedError = require(Parent.Loggers).mutedError
local ASSET_TYPE_NAME_TO_ID_STRING = require(AvatarExperienceCommon.Constants).ASSET_TYPE_NAME_TO_ID_STRING
local ASSET_TYPE_TO_ACCESSORY_TYPE = require(AvatarExperienceCommon.Constants).ASSET_TYPE_TO_ACCESSORY_TYPE
local ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP = require(AvatarExperienceCommon.Constants).ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP
local HUMANOID_DESCRIPTION_SCALE_TO_NAME = require(AvatarExperienceCommon.Constants).HUMANOID_DESCRIPTION_SCALE_TO_NAME
local setHumanoidDescriptionColorsFromBodyColor3s = require(script.Parent.setHumanoidDescriptionColorsFromBodyColor3s)
local createHumanoidDescriptionAccessoryInfo = require(script.Parent.createHumanoidDescriptionAccessoryInfo)
local setMakeupDescriptions = require(script.Parent.setMakeupDescriptions)
local isMakeupAssetType = require(AvatarExperienceCommon.Utils.isMakeupAssetType)
local isSpawnEffectAssetType = require(AvatarExperienceCommon.Utils.isSpawnEffectAssetType)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXOutfitPageRevamp = AvatarExperienceFlags.FFlagAXOutfitPageRevamp
local FFlagAXSpawnEffectSaveRoundTrip = AvatarExperienceFlags.FFlagAXSpawnEffectSaveRoundTrip
local getHumanoidDescriptionFromStateForOutfitType = require(AvatarExperienceCommon.Utils.Humanoid.getHumanoidDescriptionFromStateForOutfitType)

return function(a1)
    -- Line: 23
    -- upvalues: FFlagAXOutfitPageRevamp (val), getHumanoidDescriptionFromStateForOutfitType (val)
    -- upvalues: ASSET_TYPE_TO_ACCESSORY_TYPE (val), createHumanoidDescriptionAccessoryInfo (val)
    -- upvalues: ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP (val), ASSET_TYPE_NAME_TO_ID_STRING (val)
    -- upvalues: isMakeupAssetType (val), FFlagAXSpawnEffectSaveRoundTrip (val), isSpawnEffectAssetType (val)
    -- upvalues: mutedError (val), setMakeupDescriptions (val), HUMANOID_DESCRIPTION_SCALE_TO_NAME (val)
    -- upvalues: setHumanoidDescriptionColorsFromBodyColor3s (val)
    local v1, v2

    if not FFlagAXOutfitPageRevamp then
        v1 = Instance.new("HumanoidDescription")
        local EquippedAssets = a1.AvatarEditor.Character.EquippedAssets
        local AvatarScales = a1.AvatarEditor.Character.AvatarScales

        if EquippedAssets then
            local v3, v4, v5, v6
            local v7 = {}
            local v8 = nil
            local v9 = nil

            for i, j in EquippedAssets, v8, v9 do
                v3 = {}
                v4 = ASSET_TYPE_TO_ACCESSORY_TYPE[i]
                v5 = j
                v6 = nil

                for k, n in v5, v6 do
                    if not v4 then
                        table.insert(v3, k)
                    else
                        table.insert(v7, (createHumanoidDescriptionAccessoryInfo(i, k, n)))
                    end
                end

                if v4 == nil and #v3 > 0 then
                    v5 = ASSET_TYPE_ID_STRING_TO_HUMANOID_DESCRIPTION_PROP[i]
                    v6 = table.concat(v3, ",")

                    if v5 then
                        v1[v5] = v6
                    elseif i ~= ASSET_TYPE_NAME_TO_ID_STRING.Gear and not isMakeupAssetType(i) then
                        if not FFlagAXSpawnEffectSaveRoundTrip or not isSpawnEffectAssetType(i) then
                            mutedError(string.format("assetTypeId: %s not recognized as member of humanoidDescription", (tostring(i))))
                        end
                    end
                end
            end

            v1:SetAccessories(v7, true)
            setMakeupDescriptions(v1, EquippedAssets)
        end

        if AvatarScales then
            for m, i5 in AvatarScales do
                v1[HUMANOID_DESCRIPTION_SCALE_TO_NAME[m]] = i5
            end
        end

        setHumanoidDescriptionColorsFromBodyColor3s(v1, a1.AvatarEditor.Character.BodyColor3s)
    else
        v1 = getHumanoidDescriptionFromStateForOutfitType(a1, nil)
    end

    local v10 = {}
    local v11 = {}

    for i6, i7 in a1.AvatarEditor.EquippedEmotes.slotInfo do
        v2 = tostring(i7.assetId)
        v10[v2] = {(tonumber(i7.assetId))}

        table.insert(
            v11,
            {Slot = i7.position, Name = tostring(i7.assetId)}
        )
    end

    v1:SetEmotes(v10)
    v1:SetEquippedEmotes(v11)

    return v1
end