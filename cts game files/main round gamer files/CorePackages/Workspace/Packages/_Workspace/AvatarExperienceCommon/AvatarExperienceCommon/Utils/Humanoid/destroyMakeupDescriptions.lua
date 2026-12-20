-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.Humanoid.destroyMakeupDescriptions
-- Decompile time: 0.51 ms

return function(a1) -- Line: 5; types: a1: userdata
    for i, j in a1:GetChildren() do
        if j:IsA("MakeupDescription") then
            j:Destroy()
        end
    end
end