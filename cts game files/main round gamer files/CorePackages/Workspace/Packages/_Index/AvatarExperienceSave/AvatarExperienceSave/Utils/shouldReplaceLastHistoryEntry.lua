-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSave.AvatarExperienceSave.Utils.shouldReplaceLastHistoryEntry
-- Decompile time: 1.86 ms

local AvatarExperienceSave = script:FindFirstAncestor("AvatarExperienceSave")
local Parent = AvatarExperienceSave.Parent
local FFlagSplitPaneAvatarInitialSnapshot = require(Parent.SharedFlags).FFlagSplitPaneAvatarInitialSnapshot
local AvatarExperienceCommon = require(Parent.AvatarExperienceCommon)
local getSubstateToTrackForChanges = require(script.Parent.getSubstateToTrackForChanges)
local assetOrderRelativelyEqual = require(script.Parent.assetOrderRelativelyEqual)
local tutils = require(Parent.tutils)

require(AvatarExperienceSave.Context.AvatarSaveContext)

local Constants = AvatarExperienceCommon.Constants

return function(a1, a2)
    -- Line: 16
    -- upvalues: FFlagSplitPaneAvatarInitialSnapshot (val), tutils (val), getSubstateToTrackForChanges (val)
    -- upvalues: assetOrderRelativelyEqual (val), Constants (val)
    if FFlagSplitPaneAvatarInitialSnapshot
        and a1.lastEquippedOutfitId == nil
        and a2.lastEquippedOutfitId ~= nil then
        return true
    end

    return not tutils.deepEqual(getSubstateToTrackForChanges(a1, false), getSubstateToTrackForChanges(a2, false))
        and tutils.deepEqual(getSubstateToTrackForChanges(a1, true), getSubstateToTrackForChanges(a2, true))
            and assetOrderRelativelyEqual(a1, a2, Constants.LAYERED_ASSET_TYPES)
                and assetOrderRelativelyEqual(a1, a2, Constants.ASSET_TYPE_ID_STRING_TO_MAKEUP_TYPE)
end