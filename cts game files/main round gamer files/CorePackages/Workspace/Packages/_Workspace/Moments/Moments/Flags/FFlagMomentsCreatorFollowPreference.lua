-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Flags.FFlagMomentsCreatorFollowPreference
-- Decompile time: 0.81 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local FFlagMomentsCreatorFollow = (require(Parent.SharedFlags)).FFlagMomentsCreatorFollow

return game:DefineFastFlag("MomentsCreatorFollowPreference", false) and FFlagMomentsCreatorFollow