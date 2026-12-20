-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Utils.toJoinCardPresence
-- Decompile time: 1.57 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local PresenceTypes = require(Parent.SocialCommon).Enums.PresenceTypes

require(UserSearch.Common.LocalTypes)

local function toIdString(a1) -- Line: 21
    if a1 ~= nil then
        return (tostring(a1))
    end

    return ""
end

return function(a1, a2) -- Line: 27; upvalues: PresenceTypes (val); types: a2: string
    local v1 = {}
    local gameId = a1.gameId
    v1.gameId = if gameId == nil then "" else tostring(gameId)
    v1.id = a2
    v1.lastLocation = a1.lastLocation or ""
    v1.lastOnline = a1.lastOnline or ""
    local placeId = a1.placeId
    v1.placeId = if placeId == nil then "" else tostring(placeId)
    local rootPlaceId = a1.rootPlaceId
    v1.rootPlaceId = if rootPlaceId == nil then "" else tostring(rootPlaceId)
    local universeId = a1.universeId
    v1.universeId = if universeId == nil then "" else tostring(universeId)
    v1.userPresenceType = PresenceTypes.InGame

    return v1
end