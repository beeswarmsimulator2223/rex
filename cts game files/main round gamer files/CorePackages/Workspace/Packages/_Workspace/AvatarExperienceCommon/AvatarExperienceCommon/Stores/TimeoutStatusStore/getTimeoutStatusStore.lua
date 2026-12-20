-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Stores.TimeoutStatusStore.getTimeoutStatusStore
-- Decompile time: 0.66 ms

local AvatarExperienceCommon = script:FindFirstAncestor("AvatarExperienceCommon")
return (require(AvatarExperienceCommon.Parent.Signals)).createComputed((require(AvatarExperienceCommon.Stores.TimeoutStatusStore.createTimeoutStatusStore)))