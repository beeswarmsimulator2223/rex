-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXEnableBatchItemDetailsFetchV2
-- Decompile time: 0.67 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceFlags")).Parent
return require(Parent.SharedFlags).FFlagEnableInspectAndBuyV2RootFlag
    and game:DefineFastFlag("AXEnableBatchItemDetailsFetchV2", false)