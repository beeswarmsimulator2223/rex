-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Flags.FFlagBuildChatAttachPhotos
-- Decompile time: 0.50 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
return game:DefineFastFlag("BuildChatAttachPhotos", false)
    and require(BuildExperience.Flags.FFlagBuildChatAttachmentMenu)
        and require(BuildExperience.Flags.FFlagBuildChatAttachmentsInComposer)