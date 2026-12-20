-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Flags.FFlagProfileInspectAvatarCWEntry
-- Decompile time: 2.10 ms

local Parent = (script:FindFirstAncestor("ProfilePlatform")).Parent
local FFlagSocialEnableProfileInspectAndBuy = (require(Parent.SharedFlags)).FFlagSocialEnableProfileInspectAndBuy

return game:DefineFastFlag("ProfileInspectAvatarCWEntry_v2", false) and FFlagSocialEnableProfileInspectAndBuy