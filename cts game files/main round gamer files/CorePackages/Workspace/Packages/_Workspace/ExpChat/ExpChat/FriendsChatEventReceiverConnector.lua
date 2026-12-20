-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.FriendsChatEventReceiverConnector
-- Decompile time: 2.66 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local SharedFlags = require(Parent.SharedFlags)
local SignalsReact = require(Parent.SignalsReact)
local FriendsChatEventReceiver = require(Parent.FriendsChat.FriendsChatEventReceiver)
local FriendsChatTabName = require(Parent.FriendsChat.FriendsChatTabName)
local GetTransparencyStore = require(ExpChat.Stores.GetTransparencyStore)
local GetChannelTabsStore = require(ExpChat.Stores.GetChannelTabsStore)
local selectSelectedTabName = require(ExpChat.selectSelectedTabName)
local useChannelTabUnreadWriter = require(ExpChat.useChannelTabUnreadWriter)
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local FFlagExpChatUseChannelTabsStore = SharedFlags.FFlagExpChatUseChannelTabsStore

local function selectIsChatWindowVisible(a1) -- Line: 39
    return a1.ChatVisibility.isChatWindowEnabled.value
end

local function onActiveConversationMessageReceived() -- Line: 45; upvalues: GetTransparencyStore (val)
    GetTransparencyStore(false).resetAllTransparency()
end

local u49 = if not FFlagExpChatUseChannelTabsStore then
    function() -- Line: 53; upvalues: useSelector (val), selectSelectedTabName (val)
        return useSelector(selectSelectedTabName)
    end
else
    function() -- Line: 49; upvalues: SignalsReact (val), GetChannelTabsStore (val)
        return SignalsReact.useSignalState(GetChannelTabsStore(false).getSelectedTabName)
    end

return function()
    -- Line: 61
    -- upvalues: u49 (val), useSelector (val), selectIsChatWindowVisible (val), useChannelTabUnreadWriter (val)
    -- upvalues: FriendsChatTabName (val), React (val), FriendsChatEventReceiver (val)
    -- upvalues: onActiveConversationMessageReceived (val)
    return React.createElement(
        FriendsChatEventReceiver,
        {
            setTabUnread = useChannelTabUnreadWriter(FriendsChatTabName),
            selectedTabName = u49(),
            isChatWindowVisible = useSelector(selectIsChatWindowVisible),
            onActiveConversationMessageReceived = onActiveConversationMessageReceived,
        }
    )
end