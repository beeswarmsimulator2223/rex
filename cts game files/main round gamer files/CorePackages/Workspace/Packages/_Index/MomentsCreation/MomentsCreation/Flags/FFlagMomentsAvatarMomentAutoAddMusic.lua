-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Flags.FFlagMomentsAvatarMomentAutoAddMusic
-- Decompile time: 1.16 ms

local Parent = (script:FindFirstAncestor("MomentsCreation")).Parent
local SharedFlags = require(Parent.SharedFlags)
local FFlagMomentsCreationAudioSearchV2SortType = require(script.Parent.FFlagMomentsCreationAudioSearchV2SortType)

return game:DefineFastFlag("MomentsAvatarMomentAutoAddMusic", false)
    and SharedFlags.FFlagMomentsCreateAvatarPosts and FFlagMomentsCreationAudioSearchV2SortType