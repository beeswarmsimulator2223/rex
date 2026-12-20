-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXCatalogMakeupSupport
-- Decompile time: 0.52 ms

local v1 = pcall(function() -- Line: 1
    return Enum.AvatarAssetType.EyeMakeup
end)

if v1 then
    v1 = game:DefineFastFlag("AXCatalogMakeupSupport10", false)
end

return v1