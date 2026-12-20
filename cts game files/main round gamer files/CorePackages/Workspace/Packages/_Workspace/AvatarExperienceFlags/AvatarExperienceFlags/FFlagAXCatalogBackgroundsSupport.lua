-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXCatalogBackgroundsSupport
-- Decompile time: 0.54 ms

local FFlagAXBackgroundsRoot = require(script.Parent.FFlagAXBackgroundsRoot)
local success = pcall(function() -- Line: 3
    return Enum.AvatarAssetType.AvatarBackground
end)

return game:DefineFastFlag("AXCatalogBackgroundsSupport", false) and FFlagAXBackgroundsRoot and success