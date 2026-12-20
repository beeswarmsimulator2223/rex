-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VirtualEventsState.VirtualEventsState.Reducers["rsvps.impl"]
-- Decompile time: 8.85 ms

local VirtualEventsState = script:FindFirstAncestor("VirtualEventsState")
local Rodux = require(VirtualEventsState.Parent.Rodux)
local Cryo = require(VirtualEventsState.Parent.Cryo)

require(VirtualEventsState.Parent.NetworkingVirtualEvents)

return function(a1, a2) -- Line: 31; upvalues: Rodux (val), Cryo (val); types: a2: userdata
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[a1.GetVirtualEventRsvps.Succeeded.name] = function(a1, a2) -- Line: 36; types: a1: table
        return {
            nextPageCursor = a2.responseBody.nextPageCursor,
            prevPageCursor = a2.responseBody.prevPageCursor,
        }
    end

    local v2 = createReducer(
        {},
        v1
    )
    local createReducer_2 = Rodux.createReducer
    local v3 = {}

    v3[a1.GetVirtualEventRsvpCounts.Succeeded.name] = function(a1, a2)
        -- Line: 45
        -- upvalues: Cryo (upval)
        -- types: a1: table
        local v1 = a2.ids[1]
        local join = Cryo.Dictionary.join
        local v2 = {}
        v2[v1] = a2.responseBody.counters

        return join(a1, v2)
    end

    v3[a1.GetVirtualEventRsvpCounts.Failed.name] = function(a1, a2) -- Line: 53; types: a1: table
        return a1
    end

    v3[a1.UpdateMyRsvpStatus.Succeeded.name] = function(a1, a2)
        -- Line: 57
        -- upvalues: Cryo (upval)
        -- types: a1: table
        local v1 = a2.ids[1]
        local v2 = a1[v1]

        if not v2 then
            return a1
        end

        local rsvpStatus = a2.postBody.rsvpStatus
        local v3 = 0

        if rsvpStatus == "going" then
            v3 = 1
        elseif rsvpStatus == "notGoing" then
            v3 = -1
        end

        local join = Cryo.Dictionary.join
        local v4 = {}
        v4[v1] = (Cryo.Dictionary.join(
            v2,
            {going = math.clamp(v2.going + v3, 0, (1 / 0))}
        ))

        return join(a1, v4)
    end

    v3[a1.UpdateMyRsvpStatus.Failed.name] = function(a1, a2) -- Line: 88; types: a1: table
        return a1
    end

    local v4 = createReducer_2(
        {},
        v3
    )
    local createReducer_3 = Rodux.createReducer
    local v5 = {}

    v5[a1.GetVirtualEventRsvps.Succeeded.name] = function(a1, a2)
        -- Line: 94
        -- upvalues: Cryo (upval)
        -- types: a1: table
        local userId
        local v1 = a2.ids[1]
        local v2 = {}

        for i, j in a2.responseBody.data do
            userId = j.userId
            v2[tostring(userId)] = j
        end

        local join = Cryo.Dictionary.join
        local v3 = {}
        v3[v1] = (Cryo.Dictionary.join(
            a1[v1] or {},
            v2
        ))

        return join(a1, v3)
    end

    v5[a1.GetVirtualEventRsvps.Failed.name] = function(a1, a2) -- Line: 107; types: a1: table
        return a1
    end

    v5[a1.UpdateMyRsvpStatus.Succeeded.name] = function(a1, a2_2)
        -- Line: 111
        -- upvalues: a2 (val), Cryo (upval)
        -- types: a1: table
        local UserId
        local v1 = a2_2.ids[1]
        local v2 = {}
        local v3 = tostring(if not a2.LocalPlayer then -1 else a2.LocalPlayer.UserId)
        v2[v3] = {userId = UserId, rsvpStatus = a2_2.postBody.rsvpStatus}
        local join = Cryo.Dictionary.join
        local v4 = {}
        v4[v1] = (Cryo.Dictionary.join(
            a1[v1] or {},
            v2
        ))

        return join(a1, v4)
    end

    v5[a1.UpdateMyRsvpStatus.Failed.name] = function(a1, a2) -- Line: 127; types: a1: table
        return a1
    end

    return (Rodux.combineReducers({
        page = v2,
        counters = v4,
        byVirtualEventId = createReducer_3(
            {},
            v5
        ),
    }))
end