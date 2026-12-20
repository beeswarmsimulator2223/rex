-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Flags.FFlagBuildExperienceModelPicker
-- Decompile time: 0.75 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

return require(Parent.SharedFlags).FFlagDataHydrationAccountReset
    and require(BuildExperience.Flags.FFlagBuildExperienceUseCommonTextArea)