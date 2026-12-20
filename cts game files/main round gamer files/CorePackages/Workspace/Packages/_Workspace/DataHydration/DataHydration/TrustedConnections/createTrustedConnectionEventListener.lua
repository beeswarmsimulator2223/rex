-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.TrustedConnections.createTrustedConnectionEventListener
-- Decompile time: 4.34 ms

local NotificationService = game:GetService("NotificationService")
local Players = game:GetService("Players")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local u22 = require(Parent.RealtimeDelivery).RobloxEventReceiver.new(NotificationService)
local getLocalPlayerUserId = require(DataHydration.DataHydrationUtils).getLocalPlayerUserId
local TrustedConnectionStatus = require(DataHydration.TrustedConnections.Enums.TrustedConnectionStatus)
local FFlagAddFriendsPageTrustedFriendRequestSection = (require(Parent.SharedFlags)).FFlagAddFriendsPageTrustedFriendRequestSection
local u36 = {
    Namespace = "TrustedConnectionNotifications",
    EventTypes = {
        TrustedConnectionCreated = 1,
        TrustedConnectionDeleted = 2,
        TrustedConnectionRequestSent = 3,
        TrustedConnectionRequestAccepted = 4,
        TrustedConnectionRequestIgnored = 5,
    },
}

return function(a1)
    -- Line: 40
    -- upvalues: getLocalPlayerUserId (val), Players (val), u22 (val), u36 (val), TrustedConnectionStatus (val)
    -- upvalues: FFlagAddFriendsPageTrustedFriendRequestSection (val)
    -- types: a1: function
    local u2 = getLocalPlayerUserId()
    local u11 = (Players:GetPropertyChangedSignal("LocalPlayer")):Connect(function()
        -- Line: 48
        -- upvalues: getLocalPlayerUserId (upval), u2 (ref)
        local v1 = getLocalPlayerUserId()

        if v1 ~= u2 then
            u2 = v1
        end
    end)
    local u18 = u22:observeEvent(
        u36.Namespace,
        function(a1_2)
            -- Line: 57
            -- upvalues: u2 (ref), u36 (upval), a1 (val), TrustedConnectionStatus (upval)
            -- upvalues: FFlagAddFriendsPageTrustedFriendRequestSection (upval)
            -- types: a1_2: table
            if a1_2.Actor and a1_2.Target and u2 then
                local v1 = tostring(a1_2.Actor)
                local v2 = tostring(a1_2.Target)
                local v3 = tostring(u2)

                if a1_2.EventType == u36.EventTypes.TrustedConnectionCreated then
                    a1(if v1 ~= v3 then v1 else v2, TrustedConnectionStatus.TrustedFriends)
                end

                if a1_2.EventType == u36.EventTypes.TrustedConnectionDeleted then
                    if v3 ~= v1 then
                        a1(v1, TrustedConnectionStatus.RequestSent)
                    elseif not FFlagAddFriendsPageTrustedFriendRequestSection then
                        a1(v2, TrustedConnectionStatus.RequestReceived)
                    else
                        a1(v2, TrustedConnectionStatus.RequestIgnored)
                    end
                end

                if a1_2.EventType == u36.EventTypes.TrustedConnectionRequestSent then
                    if v3 == v1 then
                        a1(v2, TrustedConnectionStatus.RequestSent)
                        return
                    end

                    a1(v1, TrustedConnectionStatus.RequestReceived)
                end
            end
        end
    )

    return function() -- Line: 93; upvalues: u11 (ref), u18 (val)
        if u11 then
            u11:Disconnect()

            u11 = nil
        end

        if u18 then
            u18:disconnect()

            u11 = nil
        end
    end
end