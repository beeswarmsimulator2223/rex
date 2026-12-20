-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Utils.getLocalUserId
-- Decompile time: 0.38 ms

return function(a1) -- Line: 2; types: a1: userdata
    local LocalPlayer = a1.LocalPlayer

    if LocalPlayer then
        return (tostring(LocalPlayer.UserId))
    end

    return nil
end