-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Utils.receiveUsersPresence
-- Decompile time: 4.18 ms

local UserLib = script:FindFirstAncestor("UserLib")
local Parent = UserLib.Parent
local ReceivedUserPresence = require(UserLib.Actions.ReceivedUserPresence)
local UpdateFriendPresenceCounts = require(Parent.LegacyFriendsRodux).Actions.UpdateFriendPresenceCounts
local WebPresenceMap = require(UserLib.Enum.WebPresenceMap)

return function(a1, a2)
    -- Line: 8
    -- upvalues: ReceivedUserPresence (val), WebPresenceMap (val), UpdateFriendPresenceCounts (val)
    local universeId, universeId_2, v1, v2
    local v3 = a2

    for k, v in pairs(a1) do
        v1 = (v3:getState()).Users[tostring(v.userId)]
        universeId = v1 and v1.universeId or nil
        universeId_2 = v.universeId

        v3:dispatch((ReceivedUserPresence(tostring(v.userId), WebPresenceMap[v.userPresenceType], v.lastLocation, v.placeId and tostring(v.placeId) or nil, v.rootPlaceId and tostring(v.rootPlaceId) or nil, v.gameId and tostring(v.gameId) or nil, v.lastOnline and tostring(v.lastOnline) or nil, universeId_2, universeId)))
    end

    local v4 = {}

    for k2, i in pairs(v3:getState().Users) do
        if i.isFriend and i.presence then
            v2 = v4[i.presence] or 0
            v4[i.presence] = v2 + 1
        end
    end

    v3:dispatch((UpdateFriendPresenceCounts(v4)))
end