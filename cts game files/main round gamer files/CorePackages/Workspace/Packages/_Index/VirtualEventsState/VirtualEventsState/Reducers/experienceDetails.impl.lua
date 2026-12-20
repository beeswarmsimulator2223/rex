-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VirtualEventsState.VirtualEventsState.Reducers["experienceDetails.impl"]
-- Decompile time: 2.37 ms

local VirtualEventsState = script:FindFirstAncestor("VirtualEventsState")
local Cryo = require(VirtualEventsState.Parent.Cryo)
local Rodux = require(VirtualEventsState.Parent.Rodux)

require(VirtualEventsState.Models.ExperienceDetailsModel)

return function(a1) -- Line: 11; upvalues: Rodux (val), Cryo (val)
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[a1.GetExperiencesDetails.Succeeded.name] = function(a1, a2)
        -- Line: 13
        -- upvalues: Cryo (upval)
        -- types: a1: table
        return Cryo.Dictionary.join(
            a1,
            {[a2.ids[1]] = a2.responseBody.data[1]}
        )
    end

    v1[a1.GetExperiencesDetails.Failed.name] = function(a1, a2) -- Line: 24; types: a1: table
        return a1
    end

    return (createReducer(
        {},
        v1
    ))
end