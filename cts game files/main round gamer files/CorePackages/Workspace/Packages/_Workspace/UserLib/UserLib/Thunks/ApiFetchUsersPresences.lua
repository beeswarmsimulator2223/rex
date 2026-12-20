-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Thunks.ApiFetchUsersPresences
-- Decompile time: 2.06 ms

local UserLib = script:FindFirstAncestor("UserLib")
local Parent = UserLib.Parent
local getFriendsActiveGamesPlaceIdsFromUsersPresence = require(UserLib.Utils.getFriendsActiveGamesPlaceIdsFromUsersPresence)
local receiveUsersPresence = require(UserLib.Utils.receiveUsersPresence)
local ApiFetchGamesDataByPlaceIds = require(Parent.GameDetailRodux).GamesByPlaceId.ApiFetchGamesDataByPlaceIds
local UsersGetPresence = require(UserLib.Requests.UsersGetPresence)

return function(a1, a2)
    -- Line: 12
    -- upvalues: UsersGetPresence (val), receiveUsersPresence (val)
    -- upvalues: getFriendsActiveGamesPlaceIdsFromUsersPresence (val), ApiFetchGamesDataByPlaceIds (val)
    return function(a1_2)
        -- Line: 13
        -- upvalues: UsersGetPresence (upval), a1 (val), a2 (val), receiveUsersPresence (upval)
        -- upvalues: getFriendsActiveGamesPlaceIdsFromUsersPresence (upval), ApiFetchGamesDataByPlaceIds (upval)
        return (UsersGetPresence(a1, a2)):andThen(function(a1_3)
            -- Line: 14
            -- upvalues: receiveUsersPresence (upval), a1_2 (val)
            -- upvalues: getFriendsActiveGamesPlaceIdsFromUsersPresence (upval), ApiFetchGamesDataByPlaceIds (upval)
            -- upvalues: a1 (upval)
            local userPresences = a1_3.responseBody.userPresences
            receiveUsersPresence(userPresences, a1_2)

            local v1 = getFriendsActiveGamesPlaceIdsFromUsersPresence(userPresences, a1_2)
            a1_2:dispatch((ApiFetchGamesDataByPlaceIds(a1, v1)))
        end)
    end
end