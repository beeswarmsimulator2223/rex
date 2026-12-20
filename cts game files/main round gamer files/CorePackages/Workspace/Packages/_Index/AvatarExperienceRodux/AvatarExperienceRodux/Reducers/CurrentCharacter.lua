-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Reducers.CurrentCharacter
-- Decompile time: 0.46 ms

local AvatarExperienceRodux = script:FindFirstAncestor("AvatarExperienceRodux")
local Parent = AvatarExperienceRodux.Parent
local Rodux = require(Parent.Rodux)
local SetCurrentCharacter = require(AvatarExperienceRodux.Actions.SetCurrentCharacter)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetCurrentCharacter.name] = function(a1, a2) -- Line: 12
    return a2.currentCharacter
end

return createReducer(nil, v1)