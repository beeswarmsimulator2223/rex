-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Flags.FFlagBuildExperienceStepList
-- Decompile time: 0.84 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent

return require(BuildExperience.Flags.FFlagBuildExperienceChainOfThought)
    and require(Parent.DataHydration.CreatorAgentChat).FFlagBuildExperienceThoughtStatus
        and require(BuildExperience.Flags.FFlagBuildExperienceToolDisplaySummary)