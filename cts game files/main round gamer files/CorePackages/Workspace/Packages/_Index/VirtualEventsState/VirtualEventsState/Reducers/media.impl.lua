-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VirtualEventsState.VirtualEventsState.Reducers["media.impl"]
-- Decompile time: 2.11 ms

local VirtualEventsState = script:FindFirstAncestor("VirtualEventsState")
local Cryo = require(VirtualEventsState.Parent.Cryo)
local Rodux = require(VirtualEventsState.Parent.Rodux)

require(VirtualEventsState.Models.ExperienceMediaModel)

return function(a1) -- Line: 11; upvalues: Rodux (val), Cryo (val)
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[a1.GetExperienceMedia.Succeeded.name] = function(a1, a2)
        -- Line: 13
        -- upvalues: Cryo (upval)
        -- types: a1: table
        local v1 = a2.ids[1]
        local join = Cryo.Dictionary.join
        local v2 = {}
        v2[v1] = a2.responseBody.data

        return join(a1, v2)
    end

    v1[a1.GetExperienceMedia.Failed.name] = function(a1, a2) -- Line: 21; types: a1: table
        return a1
    end

    return (createReducer(
        {},
        v1
    ))
end