-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Conversations.Thunks.getAllFriendsAsync
-- Decompile time: 3.21 ms

local Players = game:GetService("Players")
local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local NetworkingFriends = require(AppChat.Http.NetworkingFriends)
local Promise = require(Parent.Promise)
local RoduxNetworking = require(AppChat.Http.RoduxNetworking)
local AddUsers = require(Parent.UserLib).Actions.AddUsers
local SetUserIsFriend = require(Parent.UserLib).Actions.SetUserIsFriend
local UserModel = (require(Parent.UserLib)).Models.UserModel

return function()
    -- Line: 12
    -- upvalues: Players (val), NetworkingFriends (val), RoduxNetworking (val), Promise (val), UserModel (val)
    -- upvalues: SetUserIsFriend (val), AddUsers (val)
    return function(a1)
        -- Line: 13
        -- upvalues: Players (upval), NetworkingFriends (upval), RoduxNetworking (upval), Promise (upval)
        -- upvalues: UserModel (upval), SetUserIsFriend (upval), AddUsers (upval)
        local LocalPlayer = Players.LocalPlayer
        assert(LocalPlayer, "Local Player not found")

        local UserId = LocalPlayer.UserId

        if (NetworkingFriends.GetFriendsFromUserId.getStatus(a1:getState(), UserId))
            == RoduxNetworking.Enum.NetworkStatus.Fetching then
            return Promise.resolve({})
        end

        return ((a1:dispatch((NetworkingFriends.GetFriendsFromUserId.API(UserId)))):andThen(function(a1_2)
            -- Line: 26
            -- upvalues: a1 (val), UserModel (upval), SetUserIsFriend (upval), AddUsers (upval)
            local v1
            local data = a1_2.responseBody.data
            local Users = a1:getState().Users or {}
            local v2 = {}

            for i, v in ipairs(data) do
                v1 = tostring(v.id)

                if Users[v1] ~= nil then
                    a1:dispatch((SetUserIsFriend(v1, true)))
                else
                    v2[v1] = (UserModel.fromDataTable({
                        isFriend = true,
                        id = v.id,
                        name = v.name,
                        displayName = v.displayName,
                    }))
                end
            end

            a1:dispatch((AddUsers(v2)))

            return a1_2
        end)):catch(function(a1) -- Line: 52
            warn("NetworkingFriends failure in getAllFriendsAsync, Status: " .. tostring(a1))
        end)
    end
end