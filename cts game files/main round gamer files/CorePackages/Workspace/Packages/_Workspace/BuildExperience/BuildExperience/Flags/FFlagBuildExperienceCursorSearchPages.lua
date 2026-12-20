-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Flags.FFlagBuildExperienceCursorSearchPages
-- Decompile time: 1.45 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FFlagBuildWithGroups_2 = require(BuildExperience.Flags.FFlagBuildWithGroups)

return game:DefineFastFlag("BuildExperienceCursorSearchPages", false) and FFlagBuildWithGroups_2