-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Flags.FFlagBuildChatPreviewImages
-- Decompile time: 0.49 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
return game:DefineFastFlag("BuildChatPreviewImages", false)
    and require(BuildExperience.Flags.FFlagBuildChatAttachmentsInComposer)