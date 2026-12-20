-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCreationFlow.MomentsCreationFlow.Utils.makeRegistrationInfo
-- Decompile time: 1.12 ms

local Parent = (script:FindFirstAncestor("MomentsCreationFlow")).Parent
local MomentsCommon = require(Parent.MomentsCommon)
local AttributeType = MomentsCommon.Enums.AttributeType
local getTagsForMoment = MomentsCommon.Utils.getTagsForMoment

return function(a1, a2) -- Line: 12; upvalues: AttributeType (val), getTagsForMoment (val); types: a1: userdata
    local assetTotalDuration
    local edits = a2.edits
    local v1 = {}

    if not edits or not edits.trim then
        table.insert(
            v1,
            {AssetId = 0, TrimStartTime = 0, Description = AttributeType.PrimaryAsset}
        )

        assetTotalDuration = a2.assetTotalDuration
    else
        table.insert(
            v1,
            {
                AssetId = 0,
                Description = AttributeType.PrimaryAsset,
                TrimStartTime = edits.trim.startTime,
            }
        )

        assetTotalDuration = edits.trim.endTime - edits.trim.startTime
    end

    if edits and edits.music then
        table.insert(
            v1,
            {
                AssetId = edits.music.assetId,
                Description = AttributeType.Music,
                TrimStartTime = edits.music.startTime,
            }
        )
    end

    return {
        attributes = v1,
        contentType = if a1.CaptureType ~= Enum.CaptureType.Screenshot then
            Enum.RecommendationItemContentType.Dynamic
        else
            Enum.RecommendationItemContentType.Static,
        customTags = getTagsForMoment(a2),
        duration = assetTotalDuration,
    }
end