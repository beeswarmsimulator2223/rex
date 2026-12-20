-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Realtime.FriendsChatEventReceiver
-- Decompile time: 2.93 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local SharedFlags = require(Parent.SharedFlags)
local FriendsSurfaceVisibility = require(Parent.ExpChatShared).FriendsSurfaceVisibility
local GetFriendsChatNavigationStore = require(script.Parent.Parent.Stores.GetFriendsChatNavigationStore)
local GetFriendsChatRealtimeStore = require(script.Parent.Parent.Stores.GetFriendsChatRealtimeStore)
local FriendsChatRealtimeSubscriber = require(script.Parent.FriendsChatRealtimeSubscriber)
local FriendsCountRefetchBridge = require(script.Parent.FriendsCountRefetchBridge)
local FriendsTabUnreadBridge = require(script.Parent.FriendsTabUnreadBridge)
local FriendsChatTabName = require(script.Parent.Parent.FriendsChatTabName)
local FFlagFriendsChatHasFriendsGate = SharedFlags.FFlagFriendsChatHasFriendsGate
local FFlagExpChatCanShowFriendsTab = SharedFlags.FFlagExpChatCanShowFriendsTab

return function(a1)
    -- Line: 44
    -- upvalues: GetFriendsChatRealtimeStore (val), SignalsReact (val), GetFriendsChatNavigationStore (val), React (val)
    -- upvalues: FriendsChatTabName (val), FriendsSurfaceVisibility (val), FriendsTabUnreadBridge (val)
    -- upvalues: FFlagFriendsChatHasFriendsGate (val), FFlagExpChatCanShowFriendsTab (val)
    -- upvalues: FriendsCountRefetchBridge (val), FriendsChatRealtimeSubscriber (val)
    -- types: a1: table
    local v1 = SignalsReact.useSignalState((GetFriendsChatRealtimeStore(false)).getHasEnteredFriendsTab)
    local u14 = SignalsReact.useSignalState(GetFriendsChatNavigationStore(false).getSelectedConversationId)
    local useEffect = React.useEffect
    local v2 = {a1.isChatWindowVisible, a1.selectedTabName, u14}

    useEffect(
        function()
            -- Line: 50
            -- upvalues: a1 (val), FriendsChatTabName (upval), u14 (val), FriendsSurfaceVisibility (upval)
            local u6 = if not a1.isChatWindowVisible then
                nil
            else
                if a1.selectedTabName ~= FriendsChatTabName then nil else u14
            FriendsSurfaceVisibility.setVisibleConversationId(u6)

            return function() -- Line: 57; upvalues: FriendsSurfaceVisibility (upval), u6 (val)
                if (FriendsSurfaceVisibility.getVisibleConversationId(false)) == u6 then
                    FriendsSurfaceVisibility.setVisibleConversationId(nil)
                end
            end
        end,
        v2
    )

    local createElement = React.createElement
    local Fragment = React.Fragment
    local v3 = {
        unreadBridge = React.createElement(
            FriendsTabUnreadBridge,
            {
                setTabUnread = a1.setTabUnread,
                selectedTabName = a1.selectedTabName,
                isChatWindowVisible = a1.isChatWindowVisible,
            }
        ),
    }
    v3.countRefetchBridge = if not FFlagFriendsChatHasFriendsGate then
        nil
    else
        if not FFlagExpChatCanShowFriendsTab then
            nil
        else
            React.createElement(FriendsCountRefetchBridge)
    v3.subscriber = if not v1 then
        nil
    else
        React.createElement(
            FriendsChatRealtimeSubscriber,
            {onActiveConversationMessageReceived = a1.onActiveConversationMessageReceived}
        )

    return createElement(Fragment, nil, v3)
end