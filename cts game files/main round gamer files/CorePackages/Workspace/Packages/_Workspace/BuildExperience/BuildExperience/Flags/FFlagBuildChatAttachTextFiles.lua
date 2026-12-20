-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Flags.FFlagBuildChatAttachTextFiles
-- Decompile time: 0.32 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
return game:DefineFastFlag("BuildChatAttachTextFiles2", false)
    and require(BuildExperience.Flags.FFlagBuildChatAttachmentMenu)
        and require(BuildExperience.Flags.FFlagBuildChatPasteAsAttachment)