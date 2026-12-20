-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Flags.FFlagBuildChatPickMacPhotosFromFiles
-- Decompile time: 0.60 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
return game:DefineFastFlag("BuildChatPickMacPhotosFromFiles", false)
    and require(BuildExperience.Flags.FFlagBuildChatAttachPhotos)