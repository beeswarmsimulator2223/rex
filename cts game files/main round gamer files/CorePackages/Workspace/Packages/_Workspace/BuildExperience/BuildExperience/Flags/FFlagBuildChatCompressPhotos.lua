-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Flags.FFlagBuildChatCompressPhotos
-- Decompile time: 0.46 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
return game:DefineFastFlag("BuildChatCompressPhotos", false)
    and require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)