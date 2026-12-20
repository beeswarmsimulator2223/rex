-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VirtualEventsState.VirtualEventsState.Reducers["events.impl"]
-- Decompile time: 7.80 ms

local VirtualEventsState = script:FindFirstAncestor("VirtualEventsState")
local Rodux = require(VirtualEventsState.Parent.Rodux)
local Cryo = require(VirtualEventsState.Parent.Cryo)

require(VirtualEventsState.types)

local VirtualEventModel = require(VirtualEventsState.network).NetworkingVirtualEvents.VirtualEventModel
local logger = require(VirtualEventsState.logger)

return function(a1) -- Line: 14; upvalues: Rodux (val), VirtualEventModel (val), logger (val), Cryo (val)
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[a1.GetActiveVirtualEvents.Succeeded.name] = function(a1, a2)
        -- Line: 16
        -- upvalues: VirtualEventModel (upval), logger (upval)
        -- types: a1: table
        local v1
        local v2 = {}
        local v3 = nil
        local v4 = nil

        for i, j in a2.responseBody.data, v3, v4 do
            v1 = VirtualEventModel.fromResponse(j)

            if v1 then
                if not v1.eventTime.startTime or not v1.eventTime.endTime then
                    logger:debug("Discarding VirtualEvent with ID {} (malformed start or end time)", j.id)
                else
                    v2[j.id] = v1
                end
            end
        end

        return v2
    end

    v1[a1.GetActiveVirtualEvents.Failed.name] = function(a1, a2) -- Line: 34; types: a1: table
        return {}
    end

    v1[a1.GetVirtualEvent.Succeeded.name] = function(a1, a2)
        -- Line: 38
        -- upvalues: VirtualEventModel (upval), Cryo (upval)
        -- types: a1: table
        local v1 = {}
        local v2 = VirtualEventModel.fromResponse(a2.responseBody)

        if v2 then
            v1[v2.id] = v2
        end

        return Cryo.Dictionary.join(a1, v1)
    end

    v1[a1.GetVirtualEvent.Failed.name] = function(a1, a2) -- Line: 49; types: a1: table
        return a1
    end

    v1[a1.UpdateMyRsvpStatus.Succeeded.name] = function(a1, a2)
        -- Line: 53
        -- upvalues: Cryo (upval)
        -- types: a1: table
        local v1 = a2.ids[1]
        local v2 = a1[v1]

        if not v2 then
            return a1
        end

        local join = Cryo.Dictionary.join
        local v3 = {}
        v3[v1] = (Cryo.Dictionary.join(
            v2,
            {userRsvpStatus = a2.postBody.rsvpStatus}
        ))

        return join(a1, v3)
    end

    return (createReducer(
        {},
        v1
    ))
end