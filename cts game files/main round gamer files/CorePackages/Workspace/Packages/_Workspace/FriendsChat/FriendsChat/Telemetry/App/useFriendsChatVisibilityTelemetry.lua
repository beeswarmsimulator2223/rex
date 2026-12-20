-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Telemetry.App.useFriendsChatVisibilityTelemetry
-- Decompile time: 4.06 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local React = require(Parent.React)
local AppTelemetryLayer = require(Parent.AppChat.AppTelemetryLayer)
local GetConversationListStore = require(Parent.AppChat.GetConversationListStore)
local GetFriendsChatSettingsStore = require(Parent.AppChat.GetFriendsChatSettingsStore)
local useTelemetry = require(Parent.AppChat.useTelemetry)
local FFlagAppChatVisibleIsInConversation = require(Parent.AppChat.FFlagAppChatVisibleIsInConversation)
local FFlagFriendsChatLandingTelemetryFields = require(FriendsChat.Flags.FFlagFriendsChatLandingTelemetryFields)
local GetFriendsChatNavigationStore = require(FriendsChat.Stores.GetFriendsChatNavigationStore)
local isInboxInitialLoading = require(FriendsChat.ConversationList.isInboxInitialLoading)
local AppLevelTelemetryEvents = require(script.Parent.AppLevelTelemetryEvents)

local function getIsChatEnabled() -- Line: 27; upvalues: GetFriendsChatSettingsStore (val)
    return GetFriendsChatSettingsStore(false).getChatEnabled(false)
end

local function getEmittedInfo()
    -- Line: 33
    -- upvalues: GetFriendsChatSettingsStore (val), FFlagFriendsChatLandingTelemetryFields (val)
    -- upvalues: GetFriendsChatNavigationStore (val), GetConversationListStore (val), isInboxInitialLoading (val)
    -- upvalues: FFlagAppChatVisibleIsInConversation (val)
    local v1 = {isChatEnabled = GetFriendsChatSettingsStore(false).getChatEnabled(false)}

    if FFlagFriendsChatLandingTelemetryFields then
        local v2 = GetFriendsChatNavigationStore(false).getEffectiveConversationId(false) == nil
        local v3 = GetConversationListStore(false)
        local v4 = v3.getListStatus(false)
        local v5 = #v3.getConversations(false)
        v1.isChatLoading = v2 and isInboxInitialLoading(v4.isFetchingConversations == true, v5)
    end

    if FFlagAppChatVisibleIsInConversation then
        v1.isInConversation = GetFriendsChatNavigationStore(false).getEffectiveConversationId(false) ~= nil
    end

    return v1
end

return function()
    -- Line: 51
    -- upvalues: useTelemetry (val), AppTelemetryLayer (val), React (val), AppLevelTelemetryEvents (val)
    -- upvalues: getEmittedInfo (val)
    local emit = (useTelemetry(AppTelemetryLayer.Context)).emit
    React.useEffect(
        function() -- Line: 59; upvalues: emit (val), AppLevelTelemetryEvents (upval), getEmittedInfo (upval)
            emit(AppLevelTelemetryEvents.AppChatVisible, (getEmittedInfo()))
            return function()
                -- Line: 61
                -- upvalues: emit (upval), AppLevelTelemetryEvents (upval), getEmittedInfo (upval)
                emit(AppLevelTelemetryEvents.AppChatClosed, (getEmittedInfo()))
            end
        end,
        {}
    )
end