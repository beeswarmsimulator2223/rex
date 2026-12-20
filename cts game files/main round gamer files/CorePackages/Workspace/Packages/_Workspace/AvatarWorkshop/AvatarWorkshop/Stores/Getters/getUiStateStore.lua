-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Stores.Getters.getUiStateStore
-- Decompile time: 0.83 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
return (require(AvatarWorkshop.Parent.Signals)).createComputed((require(AvatarWorkshop.Stores.Creators.createUiStateStore)))