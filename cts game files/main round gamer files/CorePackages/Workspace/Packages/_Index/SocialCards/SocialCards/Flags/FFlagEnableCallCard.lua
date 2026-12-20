-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Flags.FFlagEnableCallCard
-- Decompile time: 0.58 ms

local Parent = (script:FindFirstAncestor("SocialCards")).Parent
local FFlagFriendsCallingClientGate_DEV = (require(Parent.SharedFlags)).FFlagFriendsCallingClientGate_DEV

return game:DefineFastFlag("EnableCallCard2", false) and FFlagFriendsCallingClientGate_DEV