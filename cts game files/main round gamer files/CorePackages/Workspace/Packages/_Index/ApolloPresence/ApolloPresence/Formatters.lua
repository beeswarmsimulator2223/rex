-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ApolloPresence.ApolloPresence.Formatters
-- Decompile time: 2.36 ms

local Parent = script:FindFirstAncestor("ApolloPresence").Parent
local Cryo = require(Parent.Cryo)
local PresenceType = require(Parent.GraphQLServer).types.PresenceType
local u14 = {
    [PresenceType.Offline] = 0,
    [PresenceType.Online] = 1,
    [PresenceType.InGame] = 2,
    [PresenceType.InStudio] = 3,
}
local u31 = Cryo.List.foldLeft(
    Cryo.Dictionary.keys(u14),
    function(a1, a2) -- Line: 18; upvalues: u14 (val)
        local v1 = u14[a2]
        a1[tostring(v1)] = a2

        return a1
    end,
    {}
)

local function convertToStringWithDefault(a1) -- Line: 23
    if a1 then
        return (tostring(a1))
    end

    return ""
end

return {
    formatNumberToPresenceType = function(a1) -- Line: 27; upvalues: u31 (val), PresenceType (val)
        return a1 and u31[tostring(a1)] or PresenceType.Offline
    end,
    formatPresenceTypeToNumber = function(a1) -- Line: 31; upvalues: u14 (val), PresenceType (val)
        return a1 and u14[a1] or u14[PresenceType.Offline]
    end,
    formatUserPresence = function(a1) -- Line: 58; upvalues: u31 (val), PresenceType (val); types: a1: table
        local userPresenceType
        local v1 = {id = a1.id}

        if not a1.userPresenceType then
            local userPresenceNumber = a1.userPresenceNumber
            userPresenceType = userPresenceNumber and u31[tostring(userPresenceNumber)]
                or PresenceType.Offline
        else
            userPresenceType = a1.userPresenceType
        end

        v1.userPresenceType = userPresenceType
        v1.lastLocation = a1.lastLocation or ""
        v1.lastOnline = a1.lastOnline or ""
        local gameId = a1.gameId
        v1.gameId = if not gameId then "" else tostring(gameId)
        local placeId = a1.placeId
        v1.placeId = if not placeId then "" else tostring(placeId)
        local rootPlaceId = a1.rootPlaceId
        v1.rootPlaceId = if not rootPlaceId then "" else tostring(rootPlaceId)
        local universeId = a1.universeId
        v1.universeId = if not universeId then "" else tostring(universeId)

        return v1
    end,
}