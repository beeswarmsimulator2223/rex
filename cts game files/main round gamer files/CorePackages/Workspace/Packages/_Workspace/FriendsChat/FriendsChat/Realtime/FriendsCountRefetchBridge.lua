-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Realtime.FriendsCountRefetchBridge
-- Decompile time: 1.33 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local DataHydration = require(Parent.DataHydration)
local getLocalUserId = require(script.Parent.Parent.Utils.getLocalUserId)
local FriendshipNotifications = require(script.Parent.FriendshipNotifications)

return function()
    -- Line: 17
    -- upvalues: RealtimeDelivery (val), FriendshipNotifications (val), getLocalUserId (val), DataHydration (val)
    RealtimeDelivery.useRealtimeNamespace(
        FriendshipNotifications.Namespace,
        function(a1)
            -- Line: 18
            -- upvalues: FriendshipNotifications (upval), getLocalUserId (upval), DataHydration (upval)
            if a1 == nil then
                return
            end

            if a1.Type ~= FriendshipNotifications.EventType.Created
                and a1.Type ~= FriendshipNotifications.EventType.Destroyed then
                return
            end

            local v1 = getLocalUserId()

            if v1 == nil then
                return
            end

            DataHydration.Friends.FriendsStore.get().RefreshFriendsCountByUserId((tostring(v1)))
        end,
        {}
    )
    return nil
end