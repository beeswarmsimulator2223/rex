-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Flags.FFlagBuildChatCaptureUploadConsistency
-- Decompile time: 0.40 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
return game:DefineFastFlag("BuildChatCaptureUploadConsistency", false)
    and require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)