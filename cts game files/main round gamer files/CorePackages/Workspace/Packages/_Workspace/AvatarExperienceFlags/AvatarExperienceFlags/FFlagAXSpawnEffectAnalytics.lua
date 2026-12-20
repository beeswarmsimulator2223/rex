-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXSpawnEffectAnalytics
-- Decompile time: 1.14 ms

local FFlagAXBackgroundGenerationAnalytics = require(script.Parent.FFlagAXBackgroundGenerationAnalytics)
local FFlagAXSpawnEffects = require(script.Parent.FFlagAXSpawnEffects)
local FFlagAXUnifiedImpressionsOnThumbnail = require(script.Parent.FFlagAXUnifiedImpressionsOnThumbnail)

return game:DefineFastFlag("AXSpawnEffectAnalytics", false)
    and FFlagAXSpawnEffects and FFlagAXBackgroundGenerationAnalytics and FFlagAXUnifiedImpressionsOnThumbnail