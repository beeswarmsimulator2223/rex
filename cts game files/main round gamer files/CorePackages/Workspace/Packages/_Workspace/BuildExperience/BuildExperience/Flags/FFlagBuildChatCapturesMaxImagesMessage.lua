-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Flags.FFlagBuildChatCapturesMaxImagesMessage
-- Decompile time: 0.48 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
return game:DefineFastFlag("BuildChatCapturesMaxImagesMessage", false)
    and require(BuildExperience.Flags.FFlagBuildChatAttachmentMenu)