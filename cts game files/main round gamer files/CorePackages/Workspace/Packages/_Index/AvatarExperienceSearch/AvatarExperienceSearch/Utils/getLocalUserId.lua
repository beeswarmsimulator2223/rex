-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Utils.getLocalUserId
-- Decompile time: 0.24 ms

return function(a1) -- Line: 1; types: a1: userdata
    if a1.LocalPlayer then
        return (tostring(a1.LocalPlayer.UserId))
    end

    return nil
end