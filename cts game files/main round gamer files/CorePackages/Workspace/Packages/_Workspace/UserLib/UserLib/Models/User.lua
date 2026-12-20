-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Models.User
-- Decompile time: 17.31 ms

local Players = game:GetService("Players")
local Parent = (script:FindFirstAncestor("UserLib")).Parent
local GetFFlagInviteListRerank = (require(Parent.SharedFlags)).GetFFlagInviteListRerank
local u15 = {PresenceType = {OFFLINE = "OFFLINE", ONLINE = "ONLINE", IN_GAME = "IN_GAME", IN_STUDIO = "IN_STUDIO"}}

function u15.new() -- Line: 17
    return {}
end

function u15.fromData(a1, a2, a3, a4) -- Line: 25; upvalues: u15 (val), Players (val)
    local v1 = u15.new()
    v1.id = tostring(a1)
    v1.isFetching = false
    v1.isFriend = a3
    v1.friendRank = a4 or 0
    v1.lastLocation = nil
    v1.name = a2
    v1.displayName = a2
    v1.externalAppDisplayName = a2
    v1.universeId = nil
    v1.placeId = nil
    v1.rootPlaceId = nil
    v1.gameInstanceId = nil
    v1.presence = Players.LocalPlayer
        and not (v1.id ~= tostring(Players.LocalPlayer.UserId))
            and u15.PresenceType.ONLINE
        or nil
    v1.DEPRECATED_thumbnails = nil
    v1.lastOnline = nil

    return v1
end

function u15.fromDataTable(a1) -- Line: 51; upvalues: u15 (val), Players (val), GetFFlagInviteListRerank (val)
    local v1 = u15.new()
    v1.id = tostring(a1.id)
    v1.isFriend = a1.isFriend
    v1.friendRank = a1.friendRank
    v1.presence = Players.LocalPlayer
        and not (v1.id ~= tostring(Players.LocalPlayer.UserId))
            and u15.PresenceType.ONLINE
        or nil
    v1.isFetching = false
    v1.lastLocation = nil
    v1.name = a1.name
    local displayName = a1.displayName or a1.name
    v1.displayName = displayName
    v1.externalAppDisplayName = a1.externalAppDisplayName
    v1.universeId = nil
    v1.placeId = nil
    v1.rootPlaceId = nil
    v1.gameInstanceId = nil
    v1.DEPRECATED_thumbnails = nil
    v1.lastOnline = nil
    v1.hasVerifiedBadge = a1.hasVerifiedBadge

    if GetFFlagInviteListRerank() then
        v1.friendFrequentRank = a1.friendFrequentRank
    end

    return v1
end

function u15.compare(a1, a2) -- Line: 80
    local v1 = false

    if a1 == nil then
        v1 = a2 == nil
    end

    assert(not v1, "user1 and user2 cannot both be nil")

    local v2 = true

    if a1 ~= nil then
        v2 = typeof(a1) == "table"
    end

    assert(v2, "user1 must be a table or nil")

    v2 = true

    if a2 ~= nil then
        v2 = typeof(a2) == "table"
    end

    assert(v2, "user2 must be a table or nil")

    if a1 and a2 then
        for k, v in pairs(a2) do
            if a1[k] ~= v then
                return false
            end
        end

        for k2, i in pairs(a1) do
            if a2[k2] ~= i then
                return false
            end
        end

        return true
    end

    return false
end

function u15.userPresenceToText(a1, a2) -- Line: 105; upvalues: u15 (val)
    local presence = a2.presence
    local lastLocation = a2.lastLocation

    if not presence then
        return ""
    end

    if presence == u15.PresenceType.OFFLINE then
        return a1:Format("Common.Presence.Label.Offline")
    end

    if presence == u15.PresenceType.ONLINE then
        return a1:Format("Common.Presence.Label.Online")
    end

    if presence ~= u15.PresenceType.IN_GAME and presence ~= u15.PresenceType.IN_STUDIO then
        return
    end

    if lastLocation ~= nil then
        return lastLocation
    end

    return a1:Format("Common.Presence.Label.Online")
end

return u15