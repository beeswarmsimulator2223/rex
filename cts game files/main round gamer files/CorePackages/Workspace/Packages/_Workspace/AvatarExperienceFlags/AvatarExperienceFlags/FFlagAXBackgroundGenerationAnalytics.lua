-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXBackgroundGenerationAnalytics
-- Decompile time: 0.89 ms

local FFlagAXBackgroundGeneration = require(script.Parent.FFlagAXBackgroundGeneration)
local FFlagAXItemDetailsIxpExposure = require(script.Parent.FFlagAXItemDetailsIxpExposure)
local FFlagAXSkipTapDetection = require(script.Parent.FFlagAXSkipTapDetection)

return game:DefineFastFlag("AXBackgroundGenerationAnalytics", false)
    and FFlagAXBackgroundGeneration and FFlagAXItemDetailsIxpExposure and FFlagAXSkipTapDetection