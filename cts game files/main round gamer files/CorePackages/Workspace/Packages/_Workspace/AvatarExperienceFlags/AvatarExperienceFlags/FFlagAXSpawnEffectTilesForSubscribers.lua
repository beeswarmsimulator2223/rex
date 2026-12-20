-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXSpawnEffectTilesForSubscribers
-- Decompile time: 0.84 ms

local FFlagAXRefetchInventoryOnUpdate = require(script.Parent.FFlagAXRefetchInventoryOnUpdate)
local FFlagAXSkipTapDetection = require(script.Parent.FFlagAXSkipTapDetection)
local FFlagAXSpawnEffects = require(script.Parent.FFlagAXSpawnEffects)

return game:DefineFastFlag("AXSpawnEffectTilesForSubscribers", false)
    and FFlagAXSpawnEffects and FFlagAXRefetchInventoryOnUpdate and FFlagAXSkipTapDetection