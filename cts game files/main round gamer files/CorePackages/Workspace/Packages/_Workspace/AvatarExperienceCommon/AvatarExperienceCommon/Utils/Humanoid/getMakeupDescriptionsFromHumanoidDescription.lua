-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.Humanoid.getMakeupDescriptionsFromHumanoidDescription
-- Decompile time: 0.65 ms

return function(a1) -- Line: 5; types: a1: userdata
    local v1 = {}

    for i, j in a1:GetChildren() do
        if j:IsA("MakeupDescription") then
            table.insert(v1, j)
        end
    end

    return v1
end