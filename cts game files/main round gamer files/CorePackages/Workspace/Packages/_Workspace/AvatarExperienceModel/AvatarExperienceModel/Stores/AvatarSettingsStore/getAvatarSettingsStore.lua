-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceModel.AvatarExperienceModel.Stores.AvatarSettingsStore.getAvatarSettingsStore
-- Decompile time: 0.53 ms

local AvatarExperienceModel = script:FindFirstAncestor("AvatarExperienceModel")
return (require(AvatarExperienceModel.Parent.Signals)).createComputed((require(AvatarExperienceModel.Stores.AvatarSettingsStore.createAvatarSettingsStore)))