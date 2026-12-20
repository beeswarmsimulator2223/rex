-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceRodux.AvatarExperienceRodux.Reducers.AnalyticsMetadata
-- Decompile time: 0.80 ms

local AvatarExperienceRodux = script:FindFirstAncestor("AvatarExperienceRodux")
local Parent = AvatarExperienceRodux.Parent
local Cryo = require(Parent.Cryo)
local Rodux = require(Parent.Rodux)
local AddAnalyticsMetadata = require(AvatarExperienceRodux.Actions.AddAnalyticsMetadata)
local createReducer = Rodux.createReducer
local v1 = {}

v1[AddAnalyticsMetadata.name] = function(a1, a2) -- Line: 11; upvalues: Cryo (val)
    return Cryo.Dictionary.join(a1, a2.metadata)
end

return createReducer(
    {},
    v1
)