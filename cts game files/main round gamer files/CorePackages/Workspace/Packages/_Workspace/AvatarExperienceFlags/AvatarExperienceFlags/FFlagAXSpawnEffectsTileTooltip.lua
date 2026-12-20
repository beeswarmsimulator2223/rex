-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXSpawnEffectsTileTooltip
-- Decompile time: 0.91 ms

local FFlagAXSpawnEffects = require(script.Parent.FFlagAXSpawnEffects)
local FFlagAXTooltipAlignAndMaxWidth = require(script.Parent.FFlagAXTooltipAlignAndMaxWidth)

return game:DefineFastFlag("AXSpawnEffectsTileTooltip", false)
    and FFlagAXSpawnEffects and FFlagAXTooltipAlignAndMaxWidth