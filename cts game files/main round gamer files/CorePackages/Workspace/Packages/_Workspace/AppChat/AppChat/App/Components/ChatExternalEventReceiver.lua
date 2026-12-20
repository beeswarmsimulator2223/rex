-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.Components.ChatExternalEventReceiver
-- Decompile time: 19.92 ms

local AppChat = script:FindFirstAncestor("AppChat")

if require(AppChat.Flags.FFlagAppChatMigrateChatExternalEventReceiver) then
    return (require(script.Parent.ChatExternalEventReceiver2))
end

local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local DataHydration = require(Parent.DataHydration)
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useEffect = React.useEffect
local ChatFriendshipDestroyed = require(AppChat.App.Thunks.ChatFriendshipDestroyed)
local ChatFriendshipCreated = require(AppChat.App.Thunks.ChatFriendshipCreated)
local u44 = DataHydration.Presence.PresenceStore.get()
local u45 = {localUserId = 0}

function ChatExternalEventReceiver(a1)
    -- Line: 35
    -- upvalues: Cryo (val), u45 (val), useDispatch (val), useEffect (val), u44 (val), ChatFriendshipDestroyed (val)
    -- upvalues: ChatFriendshipCreated (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.join(u45, a1)
    local u8 = useDispatch()
    local v1 = {u8, u6.robloxEventReceiver}

    useEffect(
        function() -- Line: 40; upvalues: u6 (val), Cryo (upval), u44 (upval)
            local u6_2 = u6.robloxEventReceiver:observeEvent(
                "PresenceBulkNotifications",
                function(a1) -- Line: 41; upvalues: Cryo (upval), u44 (upval)
                    for i, j in (Cryo.List.map(
                        a1,
                        function(a1) -- Line: 42
                            return (tostring(a1.UserId))
                        end
                    )) do
                        u44.RefreshPresenceByUserId(j)
                    end
                end
            )
            return function() -- Line: 50; upvalues: u6_2 (val)
                if u6_2 and u6_2.disconnect then
                    u6_2:disconnect()
                end
            end
        end,
        v1
    )

    v1 = {u8, u6.robloxEventReceiver, u6.localUserId}
    useEffect(
        function()
            -- Line: 58
            -- upvalues: u6 (val), u8 (val), ChatFriendshipDestroyed (upval), ChatFriendshipCreated (upval)
            local u6_2 = u6.robloxEventReceiver:observeEvent(
                "FriendshipNotifications",
                function(a1)
                    -- Line: 59
                    -- upvalues: u6 (upval), u8 (upval), ChatFriendshipDestroyed (upval), ChatFriendshipCreated (upval)
                    local v1 = not ((tostring(u6.localUserId))
                        ~= tostring(a1.EventArgs.UserId1))
                        and tostring(a1.EventArgs.UserId2)
                        or tostring(a1.EventArgs.UserId1)

                    if a1.Type == "FriendshipDestroyed" then
                        u8(ChatFriendshipDestroyed(v1))
                        return
                    end

                    if a1.Type == "FriendshipCreated" then
                        u8(ChatFriendshipCreated(v1))
                    end
                end
            )
            return function() -- Line: 71; upvalues: u6_2 (val)
                if u6_2 and u6_2.disconnect then
                    u6_2:disconnect()
                end
            end
        end,
        v1
    )

    return nil
end

return ChatExternalEventReceiver