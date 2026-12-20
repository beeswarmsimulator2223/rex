-- Script path: game:GetService("CorePackages").Packages._Index.RoduxPresence.RoduxPresence.Reducer.Presence.byUserId
-- Decompile time: 1.84 ms

local RoduxPresence = script:FindFirstAncestor("RoduxPresence")
local Parent = RoduxPresence.Parent
local Rodux = require(Parent.Rodux)
local Cryo = require(Parent.Cryo)
local Actions = RoduxPresence.Actions
local ReceivedUserPresence = require(Actions.ReceivedUserPresence)
local PresenceModel = require(RoduxPresence.Models.PresenceModel)
local u20 = {}

return function(a1)
    -- Line: 12
    -- upvalues: Rodux (val), u20 (val), ReceivedUserPresence (val), PresenceModel (val), Cryo (val)
    local presenceNetworking = a1.presenceNetworking
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[ReceivedUserPresence.name] = function(a1, a2) -- Line: 16; upvalues: PresenceModel (upval), Cryo (upval)
        local userId = a2.payload.userId
        local payload = a2.payload

        assert((PresenceModel.isValid(payload)))

        local join = Cryo.Dictionary.join
        local v1 = {}
        v1[userId] = (PresenceModel.format(payload))

        return join(a1, v1)
    end

    v1[presenceNetworking.GetPresencesFromUserIds.Succeeded.name] = function(a1, a2)
        -- Line: 27
        -- upvalues: PresenceModel (upval), Cryo (upval)
        local v1
        local v2 = {}

        for i, v in ipairs(a2.responseBody.userPresences) do
            v1 = tostring(v.userId)
            v2[v1] = (PresenceModel.format(v))
        end

        return Cryo.Dictionary.join(a1, v2)
    end

    return createReducer(u20, v1)
end