-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Flags.FFlagMomentsHideFollowSuccessToast
-- Decompile time: 0.69 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local FFlagMomentsCreatorFollow = (require(Parent.SharedFlags)).FFlagMomentsCreatorFollow

return game:DefineFastFlag("MomentsHideFollowSuccessToast", false) and FFlagMomentsCreatorFollow