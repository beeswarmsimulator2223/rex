-- Script path: game:GetService("CorePackages").Packages._Index.RoduxPresence.RoduxPresence.Reducer.Presence.createReducerSlice
-- Decompile time: 3.01 ms

local RoduxPresence = script:FindFirstAncestor("RoduxPresence")
local Parent = RoduxPresence.Parent
local Cryo = require(Parent.Cryo)
local getDeepValue = require(RoduxPresence.getDeepValue)
local Actions = RoduxPresence.Actions
local ReceivedUserPresence = require(Actions.ReceivedUserPresence)

return function(a1, a2, a3) -- Line: 10; upvalues: getDeepValue (val), Cryo (val), ReceivedUserPresence (val)
    local presenceNetworking = a3.presenceNetworking

    local function handlePresenceModel(a1_2, a2_2)
        -- Line: 13
        -- upvalues: a1 (val), getDeepValue (upval), a2 (val), Cryo (upval)
        local v1 = a1_2[a1]
        local v2 = tostring(a2_2.userId)
        local v3 = getDeepValue(a1_2, string.format("byUserId.%s.%s", v2, a2))

        if v3 and v1[v3] then
            v3 = tostring(v3)
            local join = Cryo.Dictionary.join
            local v4 = {}
            v4[v3] = (Cryo.List.removeValue(v1[v3], v2))
            v1 = join(v1, v4)
        end

        local v5 = v1[a2_2[a2]]

        if v5 and table.find(v5, v2) then
            return v1
        end

        local join_2 = Cryo.Dictionary.join
        local v6 = {}
        local v7 = tostring(a2_2[a2])
        v6[v7] = (Cryo.List.join(
            v5 or {},
            {v2}
        ))

        return join_2(v1, v6)
    end

    return function(a1_2, a2)
        -- Line: 36
        -- upvalues: ReceivedUserPresence (upval), handlePresenceModel (val), presenceNetworking (val), a1 (val)
        assert(a1_2, "state should not be nil")

        if a2.type == ReceivedUserPresence.name then
            return handlePresenceModel(a1_2, a2.payload)
        end

        if a2.type ~= presenceNetworking.GetPresencesFromUserIds.Succeeded.name then
            return a1_2[a1]
        end

        local userPresences = a2.responseBody.userPresences
        local v1 = a1_2[a1]

        for i, v in ipairs(userPresences) do
            v1 = handlePresenceModel(a1_2, v)
        end

        return v1
    end
end