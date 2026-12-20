-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Flags.FFlagSquadsUseProfileFrameThumbnail
-- Decompile time: 0.64 ms

local Parent = (script:FindFirstAncestor("Squads")).Parent
local GetFFlagProfileFrameThumbnailEnabled = (require(Parent.SharedFlags)).GetFFlagProfileFrameThumbnailEnabled

return game:DefineFastFlag("SquadsUseProfileFrameThumbnail", false) and GetFFlagProfileFrameThumbnailEnabled()