-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Flags.FFlagBuildChatPromptAttachmentTelemetry
-- Decompile time: 0.78 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
return game:DefineFastFlag("BuildChatPromptAttachmentTelemetry", false)
    and require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)