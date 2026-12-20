-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXBackgroundsOutfitPersistence
-- Decompile time: 0.78 ms

local FFlagAXBackgroundsRoot = require(script.Parent.FFlagAXBackgroundsRoot)
local FFlagAXOutfitDetailsV4 = require(script.Parent.FFlagAXOutfitDetailsV4)
local v1 = game:DefineFastFlag("AXBackgroundsOutfitPersistence", false)
local success = pcall(function() -- Line: 10
    return Enum.AvatarAssetType.AvatarBackground
end)

return FFlagAXBackgroundsRoot and FFlagAXOutfitDetailsV4 and v1 and success