-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Utils.ExperienceAvatarSettings.AvatarSettingsEngineFeatures
-- Decompile time: 1.79 ms

return {
    isPlaceAvatarRulesSupported = function() -- Line: 6
        return game:GetEngineFeature("AvatarSettingsPlaceAvatarRules")
    end,
    isOverridesSchemaSupported = function() -- Line: 10
        return game:GetEngineFeature("AvatarSettingsApiCleanup")
    end,
    isClothingOverrideRenamesSupported = function() -- Line: 14
        return game:GetEngineFeature("AvatarSettingsClothingOverrideRenames")
    end,
}