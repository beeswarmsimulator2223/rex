-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.Components.ChatExternalEventReceiver2
-- Decompile time: 5.64 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local DataHydration = require(Parent.DataHydration)
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local RoactUtils = require(Parent.RoactUtils)
local dependencyArray = RoactUtils.Hooks.dependencyArray
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local u29 = require(AppChat.Logger):new("AppChat.Realtime.ChatExternalEventReceiver2")
local ChatFriendshipDestroyed = require(AppChat.App.Thunks.ChatFriendshipDestroyed)
local ChatFriendshipCreated = require(AppChat.App.Thunks.ChatFriendshipCreated)
local u43 = DataHydration.Presence.PresenceStore.get()
local u44 = {localUserId = 0}

function ChatExternalEventReceiver2(a1)
    -- Line: 36
    -- upvalues: Cryo (val), u44 (val), useDispatch (val), RealtimeDelivery (val), u29 (val), u43 (val)
    -- upvalues: dependencyArray (val), ChatFriendshipDestroyed (val), ChatFriendshipCreated (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u44, a1)
    local u8 = useDispatch()

    RealtimeDelivery.useRealtimeNamespace(
        "PresenceBulkNotifications",
        function(a1) -- Line: 41; upvalues: Cryo (upval), u29 (upval), u43 (upval)
            local v1 = Cryo.List.map(
                a1,
                function(a1) -- Line: 42
                    return (tostring(a1.UserId))
                end
            )
            u29:info("Received PresenceBulkNotifications, user count: {}.", #v1)

            if v1 ~= nil and #v1 ~= 0 then
                for i, j in v1 do
                    u43.RefreshPresenceByUserId(j)
                end
            end
        end,
        dependencyArray(u8)
    )

    RealtimeDelivery.useRealtimeNamespace(
        "FriendshipNotifications",
        function(a1)
            -- Line: 55
            -- upvalues: u6 (val), u29 (upval), u8 (val), ChatFriendshipDestroyed (upval), ChatFriendshipCreated (upval)
            local v1 = if (tostring(u6.localUserId)) ~= tostring(a1.EventArgs.UserId1) then
                tostring(a1.EventArgs.UserId1)
            else
                tostring(a1.EventArgs.UserId2)
            u29:info("Received FriendshipNotifications: {}, otherUserId: {}.", a1.Type, v1)

            if a1.Type == "FriendshipDestroyed" then
                u8(ChatFriendshipDestroyed(v1))
                return
            end

            if a1.Type == "FriendshipCreated" then
                u8(ChatFriendshipCreated(v1))
            end
        end,
        dependencyArray(u8, u6.localUserId)
    )

    return nil
end

return ChatExternalEventReceiver2