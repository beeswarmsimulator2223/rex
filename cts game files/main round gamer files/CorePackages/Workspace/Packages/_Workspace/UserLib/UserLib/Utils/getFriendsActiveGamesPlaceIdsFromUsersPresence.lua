-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Utils.getFriendsActiveGamesPlaceIdsFromUsersPresence
-- Decompile time: 3.55 ms

local UserLib = script:FindFirstAncestor("UserLib")
local Parent = UserLib.Parent
local User = require(UserLib.Models.User)
local WebPresenceMap = require(UserLib.Enum.WebPresenceMap)
local ConvertUniverseIdToString = require(Parent.SharedFlags).ConvertUniverseIdToString

game:DefineFastFlag("LuaAppFixActiveGameLoadingCheck", false)

return function(a1, a2) -- Line: 10; upvalues: ConvertUniverseIdToString (val), WebPresenceMap (val), User (val)
    local v1
    local v2 = {}

    if game:GetFastFlag("LuaAppFixActiveGameLoadingCheck") and not a2:getState().UniversePlaceInfos then
        return v2
    end

    for k, v in pairs(a1) do
        v1 = ConvertUniverseIdToString(v.universeId)

        if WebPresenceMap[v.userPresenceType] == User.PresenceType.IN_GAME
            and not a2:getState().UniversePlaceInfos[v1] then
            table.insert(v2, v.placeId)
        end
    end

    return v2
end