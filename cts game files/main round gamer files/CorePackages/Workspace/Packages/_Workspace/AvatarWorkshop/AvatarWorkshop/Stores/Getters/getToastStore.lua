-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Stores.Getters.getToastStore
-- Decompile time: 0.75 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
return (require(AvatarWorkshop.Parent.Signals)).createComputed((require(AvatarWorkshop.Stores.Creators.createToastStore)))