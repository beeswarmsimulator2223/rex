-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Reducers.AvatarRoute
-- Decompile time: 0.81 ms

local AvatarExperienceRodux = script:FindFirstAncestor("AvatarExperienceRodux")
local Parent = AvatarExperienceRodux.Parent
local Rodux = require(Parent.Rodux)
local SetAvatarSceneRoute = require(AvatarExperienceRodux.Actions.SetAvatarSceneRoute)
local v1 = require(Parent.AvatarExperienceNavigation).AvatarRoute.AvatarRoute.new({})
local createReducer = Rodux.createReducer
local v2 = {}

v2[SetAvatarSceneRoute.name] = function(a1, a2) -- Line: 16
    return a2.avatarRoute
end

return createReducer(v1, v2)