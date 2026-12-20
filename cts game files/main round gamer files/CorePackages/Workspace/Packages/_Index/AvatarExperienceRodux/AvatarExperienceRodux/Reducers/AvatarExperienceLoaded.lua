-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Reducers.AvatarExperienceLoaded
-- Decompile time: 0.50 ms

local AvatarExperienceRodux = script:FindFirstAncestor("AvatarExperienceRodux")
local Parent = AvatarExperienceRodux.Parent
local Rodux = require(Parent.Rodux)
local AvatarExperienceLoaded = require(AvatarExperienceRodux.Actions.AvatarExperienceLoaded)
local createReducer = Rodux.createReducer
local v1 = {}

v1[AvatarExperienceLoaded.name] = function(a1, a2) -- Line: 10; types: a1: boolean
    return true
end

return createReducer(false, v1)