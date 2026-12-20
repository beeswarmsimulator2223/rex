-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Presence.normalizePresenceRawData
-- Decompile time: 3.13 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local FFlagPresenceLocationType = require(DataHydration.Parent.SharedFlags).FFlagPresenceLocationType
local PresenceType = require(script.Parent.Enums.PresenceType)
local u16 = {
    [0] = PresenceType.Offline,
    PresenceType.Online,
    PresenceType.InGame,
    PresenceType.InStudio,
}

local function coerceStringField(a1) -- Line: 38
    if a1 == nil then
        return ""
    end

    return (tostring(a1))
end

local function mapRawPresenceTypeToEnum(a1) -- Line: 45; upvalues: u16 (val), PresenceType (val)
    if type(a1) == "number" then
        return u16[a1] or PresenceType.Offline
    end

    if type(a1) ~= "string" then
        if a1 ~= PresenceType.Offline
            and a1 ~= PresenceType.Online
            and a1 ~= PresenceType.InGame
            and a1 ~= PresenceType.InStudio then
            return PresenceType.Offline
        end

        return a1
    end

    if a1 ~= "Offline" and a1 ~= "Online" and a1 ~= "InGame" and a1 ~= "InStudio" then
        if a1 ~= PresenceType.Offline
            and a1 ~= PresenceType.Online
            and a1 ~= PresenceType.InGame
            and a1 ~= PresenceType.InStudio then
            return PresenceType.Offline
        end

        return a1
    end

    return a1
end

return function(a1, a2)
    -- Line: 65
    -- upvalues: mapRawPresenceTypeToEnum (val), FFlagPresenceLocationType (val)
    -- types: a1: table?
    local userId = a1 and a1.userId or a2

    if a1 and type(a1) == "table" and userId then
        local v1 = {
            id = tostring(userId),
            userPresenceType = mapRawPresenceTypeToEnum(a1.userPresenceType),
        }
        local lastLocation = a1.lastLocation
        v1.lastLocation = if lastLocation ~= nil then tostring(lastLocation) else ""
        v1.lastOnline = a1.lastOnline
        local gameId = a1.gameId
        v1.gameId = if gameId ~= nil then tostring(gameId) else ""
        local placeId = a1.placeId
        v1.placeId = if placeId ~= nil then tostring(placeId) else ""
        local rootPlaceId = a1.rootPlaceId
        v1.rootPlaceId = if rootPlaceId ~= nil then tostring(rootPlaceId) else ""
        local universeId = a1.universeId
        v1.universeId = if universeId ~= nil then tostring(universeId) else ""
        v1.locationType = if not FFlagPresenceLocationType then nil else a1.locationType

        return v1
    end

    return nil
end