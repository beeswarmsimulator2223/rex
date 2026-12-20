-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXBackgroundsCycloramaVR
-- Decompile time: 1.04 ms

local FFlagAXBackgroundsRoot = require(script.Parent.FFlagAXBackgroundsRoot)
local FFlagAXBackgroundCycloramaRendering = require(script.Parent.FFlagAXBackgroundCycloramaRendering)

return game:DefineFastFlag("AXBackgroundsCycloramaVR", false)
    and FFlagAXBackgroundsRoot and FFlagAXBackgroundCycloramaRendering