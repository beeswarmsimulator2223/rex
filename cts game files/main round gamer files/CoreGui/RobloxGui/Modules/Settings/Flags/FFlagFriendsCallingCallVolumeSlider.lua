-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Flags.FFlagFriendsCallingCallVolumeSlider
-- Decompile time: 0.71 ms

local CorePackages = game:GetService("CorePackages")
local FFlagFriendsCallingClientGate_DEV = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagFriendsCallingClientGate_DEV

return game:DefineFastFlag("FriendsCallingCallVolumeSlider", false) and FFlagFriendsCallingClientGate_DEV