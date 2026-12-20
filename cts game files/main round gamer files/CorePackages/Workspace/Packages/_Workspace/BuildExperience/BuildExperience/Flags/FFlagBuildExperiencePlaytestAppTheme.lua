-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Flags.FFlagBuildExperiencePlaytestAppTheme
-- Decompile time: 1.13 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local SharedFlags = require(BuildExperience.Parent.SharedFlags)

return game:DefineFastFlag("BuildExperiencePlaytestAppTheme", false)
    and SharedFlags.FFlagBuildExperienceLibraryAppTheme and SharedFlags.FFlagBuildExperienceLibrary