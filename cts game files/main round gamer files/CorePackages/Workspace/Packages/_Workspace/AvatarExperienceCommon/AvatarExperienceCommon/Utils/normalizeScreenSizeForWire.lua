-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.normalizeScreenSizeForWire
-- Decompile time: 0.46 ms

return function(a1) -- Line: 26; types: a1: string
    if #a1 == 0 then
        return a1
    end

    return (string.lower((string.sub(a1, 1, 1)))) .. string.sub(a1, 2)
end