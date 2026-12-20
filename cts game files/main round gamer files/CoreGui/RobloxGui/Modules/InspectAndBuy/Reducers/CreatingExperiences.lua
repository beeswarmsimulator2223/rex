-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Reducers.CreatingExperiences
-- Decompile time: 1.49 ms

local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local Rodux = require(CorePackages.Packages.Rodux)
local Parent_2 = script.Parent.Parent
local SetExperienceInfo = require(Parent_2.Actions.SetExperienceInfo)
local createReducer = Rodux.createReducer
local v1 = {}

v1[SetExperienceInfo.name] = function(a1, a2) -- Line: 12; upvalues: Cryo (val)
    local experienceInfo = a2.experienceInfo
    local universeId = experienceInfo.universeId

    assert(universeId ~= nil, "Expected a universe id when setting an experiences's information.")

    return Cryo.Dictionary.join(
        a1,
        {
            [universeId] = Cryo.Dictionary.join(
                a1[universeId] or {},
                experienceInfo
            ),
        }
    )
end

return createReducer(
    {},
    v1
)