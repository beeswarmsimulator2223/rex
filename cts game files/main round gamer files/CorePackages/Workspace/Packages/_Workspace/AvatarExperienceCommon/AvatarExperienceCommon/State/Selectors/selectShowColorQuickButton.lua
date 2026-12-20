-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.State.Selectors.selectShowColorQuickButton
-- Decompile time: 1.06 ms

local selectTryOnBodyIds = require(script.Parent.selectTryOnBodyIds)
return function(a1) -- Line: 3; upvalues: selectTryOnBodyIds (val)
    local v1
    local v2 = selectTryOnBodyIds(a1)
    local LastToggledItem = a1.AvatarExperience.AvatarScene.OutfitTryOn.LastToggledItem

    for i, j in v2 do
        v1 = a1.AvatarExperience.Common.BundleInfos[j]

        if v1 and v1.isRecolorable and LastToggledItem and LastToggledItem.itemId == j then
            return true
        end
    end

    return false
end