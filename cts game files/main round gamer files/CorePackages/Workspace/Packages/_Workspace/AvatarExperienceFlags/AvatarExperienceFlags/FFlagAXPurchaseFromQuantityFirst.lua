-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXPurchaseFromQuantityFirst
-- Decompile time: 1.17 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceFlags")).Parent
return require(Parent.SharedFlags).FFlagEnableInspectAndBuyV2RootFlag
    and game:DefineFastFlag("AXPurchaseFromQuantityFirst", false)