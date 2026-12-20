-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.installReducer.MomentsEligibility
-- Decompile time: 1.34 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Cryo = require(Parent.Cryo)
local Rodux = require(Parent.Rodux)
local MomentsEligibilityReceived = require(Parent_2.Actions.MomentsEligibilityReceived)
local createReducer = Rodux.createReducer
local v1 = {}

v1[MomentsEligibilityReceived.name] = function(a1, a2) -- Line: 18; upvalues: Cryo (val); types: a1: table
    local v1 = {}
    local join = Cryo.Dictionary.join
    local byUniverseId = a1.byUniverseId
    local v2 = {}
    v2[a2.universeId] = a2.isEligible
    v1.byUniverseId = join(byUniverseId, v2)

    return v1
end

return createReducer(
    {byUniverseId = {}},
    v1
)