-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Flags.FFlagBuildChatPasteDetectedTelemetry
-- Decompile time: 0.55 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
return game:DefineFastFlag("BuildChatPasteDetectedTelemetry", false)
    and require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)