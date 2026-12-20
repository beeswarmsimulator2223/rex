-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.State.Selectors.selectTryOnsLookId
-- Decompile time: 0.74 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local LOOK_TYPE = require(AvatarExperienceCommon.Constants).LOOK_TYPE

return function(a1) -- Line: 10; upvalues: LOOK_TYPE (val)
    if a1.AvatarExperience.AvatarScene.OutfitTryOn.LastToggledLookType == LOOK_TYPE.Makeup then
        return a1.AvatarExperience.AvatarScene.OutfitTryOn.MakeupLookId
    end

    return a1.AvatarExperience.AvatarScene.OutfitTryOn.LookId
end