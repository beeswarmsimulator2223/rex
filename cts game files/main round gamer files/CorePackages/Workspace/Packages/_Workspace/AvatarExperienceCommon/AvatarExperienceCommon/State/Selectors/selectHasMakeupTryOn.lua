-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.State.Selectors.selectHasMakeupTryOn
-- Decompile time: 0.88 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local isMakeupAssetType = require(AvatarExperienceCommon.Utils.isMakeupAssetType)
local selectTryOnItems = require(script.Parent.selectTryOnItems)

return function(a1) -- Line: 9; upvalues: selectTryOnItems (val), isMakeupAssetType (val)
    for i, j in selectTryOnItems(a1) do
        if j.selectedInTryOnManager and j.itemType and isMakeupAssetType(j.itemSubType) then
            return true
        end
    end

    return false
end