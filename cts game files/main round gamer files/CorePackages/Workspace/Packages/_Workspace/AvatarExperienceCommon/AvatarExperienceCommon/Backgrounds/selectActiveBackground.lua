-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Backgrounds.selectActiveBackground
-- Decompile time: 5.51 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local Parent = AvatarExperienceCommon.Parent
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local FFlagAXOutfitSaveSkipUnownedTryOnBackground = AvatarExperienceFlags.FFlagAXOutfitSaveSkipUnownedTryOnBackground
local FFlagAXTryOnBackgroundRespectsSelection = AvatarExperienceFlags.FFlagAXTryOnBackgroundRespectsSelection
local AvatarBackground = require(AvatarExperienceCommon.Constants).ASSET_TYPE_NAME_TO_ID_STRING.AvatarBackground
local NO_BACKGROUND_ASSET_ID = require(script.Parent.constants).NO_BACKGROUND_ASSET_ID
local selectTryOnBackgroundId = require(script.Parent.selectTryOnBackgroundId)

local function scanTryOnForBackground(a1) -- Line: 35; upvalues: AvatarBackground (val); types: a1: table?
    local v1

    if not a1 then
        return nil
    end

    for i, j in a1 do
        if not j.isUnequipped
            and j.itemType == "Asset"
            and j.itemSubType == AvatarBackground then
            v1 = tonumber(j.itemId)

            if v1 then
                return v1
            end
        end
    end

    return nil
end

local function firstEquippedBackgroundId(a1) -- Line: 53; upvalues: AvatarBackground (val); types: a1: table?
    local v1

    if not a1 then
        return nil
    end

    local v2 = a1[AvatarBackground]

    if not v2 then
        return nil
    end

    for i in v2 do
        v1 = tonumber(i)

        if v1 then
            return v1
        end
    end

    return nil
end

return function(a1, a2)
    -- Line: 75
    -- upvalues: AvatarBackground (val), FFlagAXOutfitSaveSkipUnownedTryOnBackground (val), AvatarExperienceFlags (val)
    -- upvalues: FFlagAXTryOnBackgroundRespectsSelection (val), selectTryOnBackgroundId (val)
    -- upvalues: scanTryOnForBackground (val), NO_BACKGROUND_ASSET_ID (val)
    -- types: a2: table?
    local v1

    if not AvatarBackground then
        return nil
    end

    local AvatarExperience = a1 and a1.AvatarExperience or a1
    local v2 = FFlagAXOutfitSaveSkipUnownedTryOnBackground

    if v2 then
        v2 = false

        if a2 ~= nil then
            v2 = a2.ignoreTryOn == true
        end
    end

    if AvatarExperienceFlags.FFlagAXBackgroundsCustomizeHydration and not v2 then
        local v3

        if not FFlagAXTryOnBackgroundRespectsSelection then
            local AvatarScene = AvatarExperience
                and AvatarExperience.AvatarScene and AvatarExperience.AvatarScene.OutfitTryOn
            v3 = scanTryOnForBackground(AvatarScene and AvatarScene.TryOnItems)
        else
            v3 = selectTryOnBackgroundId(AvatarExperience)
        end

        if v3 then
            return v3
        end
    end

    local AvatarScene_2 = AvatarExperience
        and AvatarExperience.AvatarScene and AvatarExperience.AvatarScene.ProfileConfiguration

    if AvatarScene_2 and AvatarScene_2.BackgroundAssetId ~= nil then
        local BackgroundAssetId = AvatarScene_2.BackgroundAssetId

        if BackgroundAssetId ~= NO_BACKGROUND_ASSET_ID then
            return BackgroundAssetId
        end

        return nil
    end

    local AvatarEditor = AvatarExperience
        and AvatarExperience.AvatarEditor and AvatarExperience.AvatarEditor.Character
    local EquippedAssets = AvatarEditor and AvatarEditor.EquippedAssets

    if not EquippedAssets then
        return nil
    end

    local v4 = EquippedAssets[AvatarBackground]

    if not v4 then
        return nil
    end

    for i in v4 do
        v1 = tonumber(i)

        if v1 then
            return v1
        end
    end

    return nil
end