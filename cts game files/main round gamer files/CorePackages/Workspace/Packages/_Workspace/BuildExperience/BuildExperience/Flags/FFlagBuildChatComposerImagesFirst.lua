-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Flags.FFlagBuildChatComposerImagesFirst
-- Decompile time: 1.21 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
return game:DefineFastFlag("BuildChatComposerImagesFirst", false)
    and require(BuildExperience.Flags.FFlagBuildChatCompactMessageAttachments)