-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Telemetry.ChatConversation.FriendsChatConversationTelemetryProviders
-- Decompile time: 1.65 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local ChatConversationTelemetryLayer = require(Parent.AppChat.ChatConversationTelemetryLayer)
local ExpChatConversationListAdapter = require(script.Parent.Parent.Parent.ConversationList.ExpChatConversationListAdapter)

return function(a1)
    -- Line: 24
    -- upvalues: React (val), ExpChatConversationListAdapter (val), ChatConversationTelemetryLayer (val)
    -- types: a1: table
    local conversationId = a1.conversationId
    return React.createElement(
        ChatConversationTelemetryLayer.Provider,
        {
            value = React.useCallback(
                function() -- Line: 30; upvalues: conversationId (val), ExpChatConversationListAdapter (upval)
                    local moderationType = nil
                    local userPendingStatus = nil

                    if conversationId ~= nil and conversationId ~= "" then
                        local v1 = ExpChatConversationListAdapter.getConversationStore().getConversation(conversationId, false)

                        if v1 ~= nil then
                            moderationType = v1.moderationType
                            userPendingStatus = v1.userPendingStatus
                        end
                    end

                    return {
                        conversationId = conversationId,
                        moderationType = moderationType,
                        userPendingStatus = userPendingStatus,
                    }
                end,
                {conversationId}
            ),
        },
        a1.children
    )
end