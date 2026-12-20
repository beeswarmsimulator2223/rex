-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Models.MockUser
-- Decompile time: 8.90 ms

local User = require(script.Parent.User)
local u5 = 0

local function v1() -- Line: 7; upvalues: u5 (ref)
    u5 = u5 + 1
    return (tostring(u5))
end

local v2 = {}
v2.__index = v2

function v2.new() -- Line: 15; upvalues: User (val), u5 (ref)
    local v1 = User.new()
    u5 = u5 + 1
    v1.id = tostring(u5)
    v1.isFetching = false
    v1.isFriend = false
    v1.friendRank = 0
    v1.lastLocation = nil
    v1.name = "USER NAME"
    v1.universeId = nil
    v1.placeId = nil
    v1.rootPlaceId = nil
    v1.gameInstanceId = nil
    v1.presence = User.PresenceType.OFFLINE
    v1.membership = nil
    v1.thumbnails = nil
    v1.lastOnline = nil
    v1.displayName = "DN+" .. v1.name
    v1.externalAppDisplayName = "EXTERNAL APP DISPLAY NAME"
    v1.hasVerifiedBadge = false
    v1.hasRobloxSubscription = false
    local v2 = {__index = User}

    setmetatable(v1, v2)

    return v1
end

function v2.mockEndpointResponse() -- Line: 45
    return {
        created = "0001-01-01T06:00:00Z",
        displayName = "DN+12345",
        friendFrequentRank = 1,
        friendFrequentScore = 2,
        id = 12345,
        isBanned = false,
        isDeleted = false,
        isOnline = false,
        name = "USER NAME",
        presenceType = 0,
        hasVerifiedBadge = false,
    }
end

return v2