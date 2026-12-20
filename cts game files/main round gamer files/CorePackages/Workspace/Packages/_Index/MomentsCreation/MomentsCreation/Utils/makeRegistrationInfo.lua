-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.makeRegistrationInfo
-- Decompile time: 1.41 ms

local Parent = script:FindFirstAncestor("MomentsCreation").Parent
require(Parent.MomentsTypes)

local GetFFlagMomentsStickerButton = require(Parent.MomentsCommon).Flags.GetFFlagMomentsStickerButton

return function(a1, a2, a3) -- Line: 38; upvalues: GetFFlagMomentsStickerButton (val); types: a3: table?
    local assetTotalDuration
    local edits = a2.edits
    local v1 = {}

    if not edits or not edits.trim then
        table.insert(
            v1,
            {AssetId = 0, Description = "PrimaryAsset", TrimStartTime = 0}
        )

        assetTotalDuration = a2.assetTotalDuration
    else
        table.insert(
            v1,
            {
                AssetId = 0,
                Description = "PrimaryAsset",
                TrimStartTime = edits.trim.startTime,
            }
        )

        assetTotalDuration = edits.trim.endTime - edits.trim.startTime
    end

    if edits and edits.music then
        table.insert(
            v1,
            {
                Description = "Music",
                AssetId = edits.music.assetId,
                TrimStartTime = edits.music.startTime,
            }
        )
    end

    if GetFFlagMomentsStickerButton() and edits and edits.stickerOverlays then
        for i, j in edits.stickerOverlays do
            if j.stickerURI then
                table.insert(
                    v1,
                    {AssetId = 0, Description = "Sticker", Text = j.stickerURI}
                )
            end
        end
    end

    return {
        attributes = v1,
        contentType = if a1.CaptureType ~= Enum.CaptureType.Screenshot then
            Enum.RecommendationItemContentType.Dynamic
        else
            Enum.RecommendationItemContentType.Static,
        customTags = a3 or {},
        duration = assetTotalDuration,
    }
end