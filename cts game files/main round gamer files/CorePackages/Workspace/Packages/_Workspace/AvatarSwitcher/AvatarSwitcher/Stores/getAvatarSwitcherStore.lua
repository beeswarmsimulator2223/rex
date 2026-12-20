-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarSwitcher.AvatarSwitcher.Stores.getAvatarSwitcherStore
-- Decompile time: 0.65 ms

local AvatarSwitcher = script:FindFirstAncestor("AvatarSwitcher")
return (require(AvatarSwitcher.Parent.Signals)).createComputed((require(AvatarSwitcher.Stores.createAvatarSwitcherStore)))