-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.TrustedConnections.createFriendshipEventListener
-- Decompile time: 3.38 ms

local NotificationService = game:GetService("NotificationService")
local Players = game:GetService("Players")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local u22 = require(Parent.RealtimeDelivery).RobloxEventReceiver.new(NotificationService)
local getLocalPlayerUserId = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local TrustedConnectionStatus = require(DataHydration.TrustedConnections.Enums.TrustedConnectionStatus)
local u32 = {
    Namespace = "FriendshipNotifications",
    EventTypes = {
        FriendshipCreated = "FriendshipCreated",
        FriendshipDestroyed = "FriendshipDestroyed",
        FriendshipRequested = "FriendshipRequested",
        FriendshipDeclined = "FriendshipDeclined",
    },
}

return function(a1)
    -- Line: 27
    -- upvalues: getLocalPlayerUserId (val), Players (val), u22 (val), u32 (val), TrustedConnectionStatus (val)
    -- types: a1: function
    local u2 = getLocalPlayerUserId()
    local u11 = (Players:GetPropertyChangedSignal("LocalPlayer")):Connect(function()
        -- Line: 32
        -- upvalues: getLocalPlayerUserId (upval), u2 (ref)
        local v1 = getLocalPlayerUserId()

        if v1 ~= u2 then
            u2 = v1
        end
    end)
    local u18 = u22:observeEvent(
        u32.Namespace,
        function(a1_2) -- Line: 41; upvalues: u2 (ref), u32 (upval), a1 (val), TrustedConnectionStatus (upval)
            if a1_2.EventArgs
                and a1_2.EventArgs.UserId1
                and a1_2.EventArgs.UserId2
                and u2 then
                local v1 = not ((tostring(u2)) ~= tostring(a1_2.EventArgs.UserId1))
                    and tostring(a1_2.EventArgs.UserId2)
                    or tostring(a1_2.EventArgs.UserId1)

                if a1_2.Type == u32.EventTypes.FriendshipDestroyed
                    or a1_2.Type == u32.EventTypes.FriendshipDeclined then
                    a1(v1, TrustedConnectionStatus.NotFriends)
                end
            end
        end
    )

    return function() -- Line: 66; upvalues: u11 (ref), u18 (ref)
        if u11 then
            u11:Disconnect()

            u11 = nil
        end

        if u18 then
            u18:disconnect()

            u18 = nil
        end
    end
end