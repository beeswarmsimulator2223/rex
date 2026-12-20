-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.State.Selectors.selectTotalLayeredMakeupAssets
-- Decompile time: 1.34 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
local isMakeupAssetType = require(AvatarExperienceCommon.Utils.isMakeupAssetType)
local selectTryOnItems = require(script.Parent.selectTryOnItems)
local selectEquippedLayeredMakeupAssets = require(script.Parent.selectEquippedLayeredMakeupAssets)

return function(a1)
    -- Line: 10
    -- upvalues: selectEquippedLayeredMakeupAssets (val), selectTryOnItems (val), isMakeupAssetType (val)
    local v1 = #selectEquippedLayeredMakeupAssets(a1)
    local v2 = 0

    for i, j in selectTryOnItems(a1) do
        if j.selectedInTryOnManager and j.itemType and isMakeupAssetType(j.itemSubType) then
            v2 = v2 + 1
        end
    end

    return v1 + v2
end