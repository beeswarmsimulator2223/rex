-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleReactView.PeopleReactView.Flags.FFlagPeopleTabUseProfileFrameThumbnail
-- Decompile time: 0.65 ms

local Parent = (script:FindFirstAncestor("PeopleReactView")).Parent
local GetFFlagProfileFrameThumbnailEnabled = (require(Parent.SharedFlags)).GetFFlagProfileFrameThumbnailEnabled

return game:DefineFastFlag("PeopleTabUseProfileFrameThumbnail", false)
    and GetFFlagProfileFrameThumbnailEnabled()