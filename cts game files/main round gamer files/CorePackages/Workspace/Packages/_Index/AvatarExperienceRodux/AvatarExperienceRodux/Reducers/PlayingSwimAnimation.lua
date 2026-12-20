-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Reducers.PlayingSwimAnimation
-- Decompile time: 0.55 ms

local AvatarExperienceRodux = script:FindFirstAncestor("AvatarExperienceRodux")
local Parent = AvatarExperienceRodux.Parent
local Rodux = require(Parent.Rodux)
local PlayingSwimAnimation = require(AvatarExperienceRodux.Actions.PlayingSwimAnimation)
local createReducer = Rodux.createReducer
local v1 = {}

v1[PlayingSwimAnimation.name] = function(a1, a2) -- Line: 10; types: a1: boolean
    return a2.playingSwimAnimation
end

return createReducer(false, v1)