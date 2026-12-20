-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Flags.FFlagFriendsCallingBugBashReportInChat
-- Decompile time: 1.01 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local FFlagFriendsCallingBugBashReport = require(FriendsCalling.Flags.FFlagFriendsCallingBugBashReport)
local FFlagFriendsCallingCallPip = require(FriendsCalling.Flags.FFlagFriendsCallingCallPip)
local FFlagFriendsCallingClientGate_DEV = (require(Parent.SharedFlags)).FFlagFriendsCallingClientGate_DEV

return game:DefineFastFlag("FriendsCallingBugBashReportInChat", false)
    and FFlagFriendsCallingBugBashReport and FFlagFriendsCallingCallPip and FFlagFriendsCallingClientGate_DEV