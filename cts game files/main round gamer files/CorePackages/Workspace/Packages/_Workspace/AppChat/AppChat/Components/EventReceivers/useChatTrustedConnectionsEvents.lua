-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EventReceivers.useChatTrustedConnectionsEvents
-- Decompile time: 6.46 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local React = require(Parent.React)
local useGetConversationFromId = require(AppChat.Hooks.useGetConversationFromId)
local ConversationChannels = require(AppChat.Models.ConversationChannels)
local refreshConversationUnfilteredThreadsDetails = require(AppChat.Conversations.Thunks.refreshConversationUnfilteredThreadsDetails)
local reloadMessagesForConversations = require(AppChat.Conversations.Thunks.reloadMessagesForConversations)
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local TrustedConnections = require(script.Parent.Constants).TrustedConnections

require(script.Parent.TrustedConnectionsNotificationTypes)

local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local ConversationModerationTypeChanged = require(AppChat.Conversations.Actions.ConversationModerationTypeChanged)
local Cryo = require(Parent.Cryo)
local u76 = (require(AppChat.Logger)):new(script.Name)

return function(a1)
    -- Line: 25
    -- upvalues: useDispatch (val), useSelector (val), useGetConversationFromId (val), useIsInExperience (val)
    -- upvalues: useLocalUserId (val), React (val), ConversationChannels (val)
    -- upvalues: refreshConversationUnfilteredThreadsDetails (val), Cryo (val), ConversationModerationTypeChanged (val)
    -- upvalues: reloadMessagesForConversations (val), RealtimeDelivery (val), TrustedConnections (val), u76 (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u5 = useSelector(function(a1) -- Line: 27
        return a1.ChatAppReducer.Conversations
    end)
    local u8 = useGetConversationFromId(a1.activeConversationId)
    local u10 = useIsInExperience()
    local u12 = useLocalUserId()
    local v1 = {u2, u8, u10}
    local u20 = React.useCallback(
        function(a1)
            -- Line: 35
            -- upvalues: u8 (val), ConversationChannels (upval), u2 (val)
            -- upvalues: refreshConversationUnfilteredThreadsDetails (upval), u10 (val)
            -- types: a1: string
            if u8
                and u8.participants
                and u8.type == ConversationChannels.Type.OneToOne
                and a1 then
                for i, j in u8.participants do
                    if j == a1 then
                        u2(refreshConversationUnfilteredThreadsDetails(u8.id, u10))
                        return
                    end
                end
            end
        end,
        v1
    )
    local v2 = {u2, u5}
    local u27 = React.useCallback(
        function(a1, a2)
            -- Line: 53
            -- upvalues: u5 (val), ConversationChannels (upval), Cryo (upval), u2 (val)
            -- upvalues: ConversationModerationTypeChanged (upval)
            -- types: a1: string, a2: string
            for i, j in u5 do
                if j.type == ConversationChannels.Type.OneToOne
                    and j.participants
                    and j.source == ConversationChannels.Source.Friends
                    and Cryo.List.find(j.participants, a1) then
                    u2(ConversationModerationTypeChanged(j.id, a2))
                    return
                end
            end
        end,
        v2
    )
    local v3 = {u2, u5}
    local u34 = React.useCallback(
        function(a1)
            -- Line: 68
            -- upvalues: u5 (val), Cryo (upval), u2 (val), reloadMessagesForConversations (upval)
            -- types: a1: string
            local v1 = {}

            for i, j in u5 do
                if j.participants and Cryo.List.find(j.participants, a1) then
                    table.insert(v1, j.id)
                end
            end

            if #v1 == 0 then
                return
            end

            u2(reloadMessagesForConversations(v1))
        end,
        v3
    )
    local v4 = {u12, u20, u27, u34}

    RealtimeDelivery.useRealtimeNamespace(
        TrustedConnections.Namespace,
        function(a1)
            -- Line: 84
            -- upvalues: u76 (upval), TrustedConnections (upval), u12 (val), u20 (val), u27 (val)
            -- upvalues: ConversationChannels (upval), u34 (val)
            u76:debug("Received Realtime Event " .. TrustedConnections.Namespace .. " -> Actor: " .. (tostring(a1.Actor)) .. ", Target: " .. (tostring(a1.Target)) .. ", EventType: " .. (tostring(a1.EventType)))

            local v1 = tostring(a1.Actor)
            local v2 = tostring(a1.Target)
            local EventType_2 = a1.EventType

            if EventType_2 ~= TrustedConnections.EventTypes.TrustedConnectionCreated
                and EventType_2 ~= TrustedConnections.EventTypes.TrustedConnectionDeleted then
                if EventType_2 ~= TrustedConnections.EventTypes.TrustedConnectionRequestSent then
                    u76:debug("EventType: " .. (tostring(EventType_2)) .. " is not suppoprted.")
                    return
                end

                if v1 ~= u12 then
                    u20(v1)
                    return
                end

                u20(v2)

                return
            end

            local v3 = if v1 ~= u12 then v1 else v2

            if EventType_2 ~= TrustedConnections.EventTypes.TrustedConnectionCreated then
                u27(v3, ConversationChannels.ModerationType.Moderated)
            else
                u20(v3)
                u27(v3, ConversationChannels.ModerationType.TrustedComms)
            end

            u34(v3)
        end,
        v4
    )
end