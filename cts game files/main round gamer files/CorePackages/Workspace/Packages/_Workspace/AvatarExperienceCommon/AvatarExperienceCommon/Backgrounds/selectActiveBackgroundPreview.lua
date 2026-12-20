-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Backgrounds.selectActiveBackgroundPreview
-- Decompile time: 0.43 ms

return function(a1) -- Line: 3
    local AvatarExperience = a1 and a1.AvatarExperience or a1
    local AvatarScene = AvatarExperience
        and AvatarExperience.AvatarScene and AvatarExperience.AvatarScene.OutfitTryOn

    if not AvatarScene then
        return nil
    end

    return AvatarScene.BackgroundPreview
end