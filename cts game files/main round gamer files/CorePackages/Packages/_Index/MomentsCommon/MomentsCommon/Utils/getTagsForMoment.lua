-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Utils.getTagsForMoment
-- Decompile time: 1.70 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
require(MomentsCommon.Types)

local Constants = require(MomentsCommon.Constants)

return function(a1) -- Line: 8; upvalues: Constants (val)
    local v1 = {}

    if a1.captureType == Enum.CaptureType.Screenshot then
        table.insert(v1, "screenshot")
    elseif a1.captureType == Enum.CaptureType.Video then
        table.insert(v1, "video")
    end

    if a1.universeId then
        table.insert(v1, Constants.TagPrefix.Universe .. (tostring(a1.universeId)))
    end

    if a1.edits then
        if a1.edits.trim then
            table.insert(v1, "trim")
        end

        if a1.edits.music then
            table.insert(v1, "music")

            if a1.edits.music.assetId then
                table.insert(v1, Constants.TagPrefix.Music .. (tostring(a1.edits.music.assetId)))
            end
        end

        if a1.edits.textOverlays then
            table.insert(v1, "text_overlay")
        end
    end

    return v1
end