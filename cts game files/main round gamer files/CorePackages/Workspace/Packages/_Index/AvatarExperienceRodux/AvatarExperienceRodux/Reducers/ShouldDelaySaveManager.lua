-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Reducers.ShouldDelaySaveManager
-- Decompile time: 0.86 ms

local AvatarExperienceRodux = script:FindFirstAncestor("AvatarExperienceRodux")
local Parent = AvatarExperienceRodux.Parent
local Rodux = require(Parent.Rodux)
local AddSaveDelay = require(AvatarExperienceRodux.Actions.AddSaveDelay)
local RemoveSaveDelay = require(AvatarExperienceRodux.Actions.RemoveSaveDelay)
local createReducer = Rodux.createReducer
local v1 = {}

v1[AddSaveDelay.name] = function(a1, a2) -- Line: 21
    return true
end

v1[RemoveSaveDelay.name] = function(a1, a2) -- Line: 25
    return false
end

return createReducer(false, v1)