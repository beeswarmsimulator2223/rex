-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Shared.parseProfileFrameAssetId
-- Decompile time: 0.31 ms

return function(a1) -- Line: 5
    if typeof(a1) ~= "table" then
        return nil
    end

    local FrameAssetId = a1.FrameAssetId

    if typeof(FrameAssetId) == "number" and FrameAssetId ~= 0 then
        return (tostring(FrameAssetId))
    end

    return nil
end