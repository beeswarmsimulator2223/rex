-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Utils.getAssetPickerStatus
-- Decompile time: 0.35 ms

return function(a1, a2) -- Line: 3; types: a1: boolean, a2: boolean
    if a1 then
        return "loading"
    end

    if a2 then
        return "error"
    end

    return "ready"
end