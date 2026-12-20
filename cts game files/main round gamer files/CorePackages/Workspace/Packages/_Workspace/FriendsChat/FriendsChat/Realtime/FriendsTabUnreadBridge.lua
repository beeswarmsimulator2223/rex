-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Realtime.FriendsTabUnreadBridge
-- Decompile time: 5.18 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local ExpChatShared = require(Parent.ExpChatShared)
local InExperienceAppChatModal = require(Parent.AppChat.InExperienceAppChatModal)
local AppChatNetworking = require(Parent.AppChatNetworking)
local GetFriendsChatRealtimeStore = require(script.Parent.Parent.Stores.GetFriendsChatRealtimeStore)
local GetFriendsChatNavigationStore = require(script.Parent.Parent.Stores.GetFriendsChatNavigationStore)
local FriendsChatTabName = require(script.Parent.Parent.FriendsChatTabName)
local u50 = ExpChatShared.Logger:new(script.Name)

return function(a1)
    -- Line: 57
    -- upvalues: GetFriendsChatRealtimeStore (val), GetFriendsChatNavigationStore (val), SignalsReact (val)
    -- upvalues: FriendsChatTabName (val), React (val), InExperienceAppChatModal (val), AppChatNetworking (val)
    -- upvalues: u50 (val), Signals (val)
    -- types: a1: table
    local setTabUnread = a1.setTabUnread
    local selectedTabName = a1.selectedTabName
    local isChatWindowVisible = a1.isChatWindowVisible
    local u6 = GetFriendsChatRealtimeStore(false)
    local u13 = SignalsReact.useSignalState((GetFriendsChatNavigationStore(false)).getEffectiveConversationId)

    local function readHasLocalUnread() -- Line: 65; upvalues: u6 (val)
        return next(u6.getLocalUnreadConversationIds(false)) ~= nil
    end

    local u18 = false

    if isChatWindowVisible == true then
        u18 = selectedTabName == FriendsChatTabName
    end

    local u23 = u18

    if u23 then
        u23 = u13 == nil
    end

    local v1 = {u18, setTabUnread}
    React.useEffect(
        function()
            -- Line: 88
            -- upvalues: u18 (val), InExperienceAppChatModal (upval), AppChatNetworking (upval), u50 (upval)
            -- upvalues: setTabUnread (val), u6 (val)
            local function onGlobalCount()
                -- Line: 89
                -- upvalues: u18 (upval), InExperienceAppChatModal (upval), AppChatNetworking (upval), u50 (upval)
                -- upvalues: setTabUnread (upval), u6 (upval)
                if u18 and 0 < (InExperienceAppChatModal.default.unreadCount or 0) then
                    InExperienceAppChatModal:setUnreadCount(0)

                    ;(AppChatNetworking.http.ClearGlobalUnreadCount()):catch(function(a1)
                        -- Line: 96
                        -- upvalues: u50 (upval)
                        u50:warning((("Failed to clear global unread count: %*"):format((tostring(a1)))))
                    end)
                end

                local v1 = setTabUnread
                local v2 = true

                if not (0 < (InExperienceAppChatModal.default.unreadCount or 0)) then
                    v2 = next(u6.getLocalUnreadConversationIds(false)) ~= nil
                end

                v1(v2)
            end

            onGlobalCount()

            local u10 = InExperienceAppChatModal.default.unreadCountSignal.Event:Connect(onGlobalCount)

            return function() -- Line: 106; upvalues: u10 (val)
                u10:Disconnect()
            end
        end,
        v1
    )

    v1 = {u23, u18, u13, setTabUnread}
    React.useEffect(
        function()
            -- Line: 120
            -- upvalues: Signals (upval), u6 (val), u18 (val), u13 (val), u23 (val), setTabUnread (val)
            -- upvalues: InExperienceAppChatModal (upval)
            local u3 = Signals.createEffect(function(a1)
                -- Line: 121
                -- upvalues: u6 (upval), u18 (upval), u13 (upval), u23 (upval), setTabUnread (upval)
                -- upvalues: InExperienceAppChatModal (upval)
                local v1 = u6.getLocalUnreadConversationIds(a1)
                local v2 = u18

                if v2 then
                    v2 = false

                    if u13 ~= nil then
                        v2 = v1[u13] == true
                    end
                end

                if v2 or u23 and next(v1) ~= nil then
                    u6.clearLocalUnread()
                end

                local v3 = setTabUnread
                local v4 = true

                if not (0 < (InExperienceAppChatModal.default.unreadCount or 0)) then
                    v4 = next(u6.getLocalUnreadConversationIds(false)) ~= nil
                end

                v3(v4)
            end)
            return function() -- Line: 137; upvalues: u3 (val)
                u3()
            end
        end,
        v1
    )

    return nil
end