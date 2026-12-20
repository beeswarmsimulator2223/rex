-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.State.Selectors.selectHasBodyTryOn
-- Decompile time: 1.23 ms

local selectTryOnBodyIds = require(script.Parent.selectTryOnBodyIds)
return function(a1) -- Line: 3; upvalues: selectTryOnBodyIds (val)
    local v1 = true

    if not (#selectTryOnBodyIds(a1) > 0) then
        v1 = false

        if a1.AvatarExperience.AvatarScene.OutfitTryOn ~= nil then
            v1 = a1.AvatarExperience.AvatarScene.OutfitTryOn.LookId ~= nil
        end
    end

    return v1
end