-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.getTagsForMoment
-- Decompile time: 1.27 ms

local Parent = (script:FindFirstAncestor("MomentsCreation")).Parent
require(Parent.MomentsTypes)

return function(a1) -- Line: 12
    local v1 = {}

    if a1.captureType == Enum.CaptureType.Screenshot then
        table.insert(v1, "screenshot")
    elseif a1.captureType == Enum.CaptureType.Video then
        table.insert(v1, "video")
    end

    if a1.universeId then
        table.insert(v1, "universe:" .. (tostring(a1.universeId)))
    end

    if a1.edits then
        if a1.edits.trim then
            table.insert(v1, "trim")
        end

        if a1.edits.music then
            table.insert(v1, "music")

            if a1.edits.music.assetId then
                table.insert(v1, "music:" .. (tostring(a1.edits.music.assetId)))
            end
        end

        if a1.edits.textOverlays then
            table.insert(v1, "text_overlay")
        end
    end

    return v1
end