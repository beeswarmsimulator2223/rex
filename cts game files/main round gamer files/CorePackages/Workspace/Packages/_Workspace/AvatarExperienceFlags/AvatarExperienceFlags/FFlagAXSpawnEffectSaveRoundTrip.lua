-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXSpawnEffectSaveRoundTrip
-- Decompile time: 1.63 ms

local v1 = game:DefineFastFlag("AXSpawnEffectSaveRoundTrip", false)
local v2 = Enum.AvatarAssetType:FromValue(97) ~= nil

return v1 and v2