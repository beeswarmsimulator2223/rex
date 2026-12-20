-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Hooks.useNetworking
-- Decompile time: 0.48 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCommon").Parent
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactNetworking = (require(Parent.RoactServiceTags)).RoactNetworking

return function() -- Line: 8; upvalues: useRoactService (val), RoactNetworking (val)
    return useRoactService(RoactNetworking)
end