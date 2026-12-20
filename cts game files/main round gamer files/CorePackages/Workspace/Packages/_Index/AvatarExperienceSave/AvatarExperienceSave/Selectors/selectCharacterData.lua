-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSave.AvatarExperienceSave.Selectors.selectCharacterData
-- Decompile time: 1.30 ms

local AvatarExperienceSave = script:FindFirstAncestor("AvatarExperienceSave")
local Parent = AvatarExperienceSave.Parent

require(AvatarExperienceSave.Context.AvatarSaveContext)

local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local FFlagSplitPaneAvatarInitialSnapshot = require(Parent.SharedFlags).FFlagSplitPaneAvatarInitialSnapshot
local FFlagAXBackgroundsPersistence = require(Parent.AvatarExperienceFlags).FFlagAXBackgroundsPersistence

return function(a1)
    -- Line: 11
    -- upvalues: FFlagAXBackgroundsPersistence (val), FFlagSplitPaneAvatarInitialSnapshot (val)
    -- upvalues: AvatarExperienceCommon (val)
    return {
        tryOn = {
            TryOn = a1.AvatarExperience.AvatarScene.TryOn,
            OutfitTryOn = a1.AvatarExperience.AvatarScene.OutfitTryOn,
            LastSavedTriedOnOutfit = a1.AvatarExperience.AvatarScene.LastSavedTriedOnOutfit,
        },
        equipped = {
            AvatarType = a1.AvatarExperience.AvatarEditor.Character.AvatarType,
            AvatarScales = a1.AvatarExperience.AvatarEditor.Character.AvatarScales,
            BodyColor3s = a1.AvatarExperience.AvatarEditor.Character.BodyColor3s,
            BodyPartRangeIds = a1.AvatarExperience.AvatarEditor.Character.BodyPartRangeIds,
            EquippedAssets = a1.AvatarExperience.AvatarEditor.Character.EquippedAssets,
            EquippedEmotes = a1.AvatarExperience.AvatarEditor.EquippedEmotes,
            BackgroundAssetId = if not FFlagAXBackgroundsPersistence then
                nil
            else
                a1.AvatarExperience.AvatarScene.ProfileConfiguration.BackgroundAssetId,
        },
        lastEquippedOutfitId = if not FFlagSplitPaneAvatarInitialSnapshot then
            nil
        else
            AvatarExperienceCommon.Stores.getEquippedAvatarOutfitIdStore(false).getLastEquippedAvatarOutfitId(false),
    }
end