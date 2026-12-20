-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Flags.FFlagBuildExperiencePaywallBlockTelemetry
-- Decompile time: 1.06 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
return game:DefineFastFlag("BuildExperiencePaywallBlockTelemetry", false)
    and require(BuildExperience.Parent.SharedFlags).FFlagBuildExperiencePromptFailureTelemetry