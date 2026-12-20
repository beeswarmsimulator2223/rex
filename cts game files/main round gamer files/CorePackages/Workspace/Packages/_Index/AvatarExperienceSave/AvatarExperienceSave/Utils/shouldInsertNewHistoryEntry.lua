-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSave.AvatarExperienceSave.Utils.shouldInsertNewHistoryEntry
-- Decompile time: 1.80 ms

local AvatarExperienceSave = script:FindFirstAncestor("AvatarExperienceSave")
local Parent = AvatarExperienceSave.Parent
local FFlagSplitPaneAvatarInitialSnapshot = require(Parent.SharedFlags).FFlagSplitPaneAvatarInitialSnapshot
local tutils = require(Parent.tutils)
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local AvatarExperienceModel = require(Parent.AvatarExperienceModel)

require(AvatarExperienceSave.Context.AvatarSaveContext)

local ItemTypeEnum = AvatarExperienceModel.Enums.ItemTypeEnum
local getSubstateToTrackForChanges = require(AvatarExperienceSave.Utils.getSubstateToTrackForChanges)
local assetOrderRelativelyEqual = require(AvatarExperienceSave.Utils.assetOrderRelativelyEqual)
local Constants = AvatarExperienceCommon.Constants

require(Parent.AvatarExperienceRodux)

return function(a1, a2)
    -- Line: 20
    -- upvalues: FFlagSplitPaneAvatarInitialSnapshot (val), getSubstateToTrackForChanges (val), tutils (val)
    -- upvalues: assetOrderRelativelyEqual (val), Constants (val), ItemTypeEnum (val)
    local bundleInfo, fieldCount

    if FFlagSplitPaneAvatarInitialSnapshot
        and a1.lastEquippedOutfitId ~= nil
        and a2.lastEquippedOutfitId ~= nil
        and a1.lastEquippedOutfitId ~= a2.lastEquippedOutfitId then
        return true
    end

    local v1 = getSubstateToTrackForChanges(a1, true)
    local v2 = getSubstateToTrackForChanges(a2, true)

    if tutils.deepEqual(v1, v2)
        and assetOrderRelativelyEqual(a1, a2, Constants.LAYERED_ASSET_TYPES)
        and assetOrderRelativelyEqual(a1, a2, Constants.ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE) then
        return false
    end

    local v3 = true
    local TryOnItems = v2.OutfitTryOn.TryOnItems or {}
    local v4 = nil
    local v5 = nil

    for i, j in TryOnItems, v4, v5 do
        if j.itemType == ItemTypeEnum.Bundle then
            fieldCount = tutils.fieldCount
            bundleInfo = j.bundleInfo or {}

            if fieldCount(bundleInfo) == 0 then
                return false
            end
        end
    end

    return v3
end