-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EventReceivers.AppChatNotificationEventReceiver
-- Decompile time: 6.42 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local RealtimeDelivery = require(Parent.RealtimeDelivery)
local AppChatNetworking = require(Parent.AppChatNetworking)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSignalState = require(Parent.SignalsReact).useSignalState
local EventNames = require(AppChat.Analytics.EventNames)
local useAnalytics = require(AppChat.Analytics.useAnalytics)
local useRealtimePlatformChat = require(script.Parent.useRealtimePlatformChat)
local useUnreadMessagesDispatch = require(AppChat.Contexts.UnreadMessages.useUnreadMessagesDispatch)
local useChatIsVisible = require(AppChat.Hooks.useChatIsVisible)
local InExperienceAppChatModal = require(AppChat.App.InExperienceAppChatModal)
local GetUnreadMessageCountStore = require(AppChat.Stores.GetUnreadMessageCountStore)
local u62 = (require(AppChat.Logger)):new(script.Name)

return React.memo(function(a1)
    -- Line: 24
    -- upvalues: useAnalytics (val), useUnreadMessagesDispatch (val), useDispatch (val), useSignalState (val)
    -- upvalues: GetUnreadMessageCountStore (val), useChatIsVisible (val), React (val), InExperienceAppChatModal (val)
    -- upvalues: u62 (val), AppChatNetworking (val), EventNames (val), useRealtimePlatformChat (val)
    -- upvalues: RealtimeDelivery (val)
    -- types: a1: table
    local u2 = useAnalytics()
    local u4 = useUnreadMessagesDispatch()
    local u6 = useDispatch()
    local u12 = useSignalState(GetUnreadMessageCountStore(false).getUnreadMessageCount)
    local v1 = useChatIsVisible()
    local v2, u19 = React.useState(function() -- Line: 32; upvalues: InExperienceAppChatModal (upval)
        return InExperienceAppChatModal:getVisible()
    end)

    React.useEffect(
        function() -- Line: 36; upvalues: InExperienceAppChatModal (upval), u19 (val)
            local u7 = InExperienceAppChatModal.default.visibilitySignal.Event:Connect(u19)
            u19(InExperienceAppChatModal:getVisible())

            return function() -- Line: 39; upvalues: u7 (val)
                u7:Disconnect()
            end
        end,
        {}
    )

    local u27 = if not a1.isInExperience then v1 else v2
    local v3 = {u6, u2}

    React.useEffect(
        function()
            -- Line: 52
            -- upvalues: u62 (upval), u6 (val), AppChatNetworking (upval), a1 (val), InExperienceAppChatModal (upval)
            -- upvalues: u2 (val), EventNames (upval)
            u62:debug("Fetching conversation metadata to get unread count")

            ;((u6((AppChatNetworking.rodux.GetConversationMetadata.API()))):andThen(function(a1_2)
                -- Line: 56
                -- upvalues: u62 (upval), a1 (upval), InExperienceAppChatModal (upval), u2 (upval), EventNames (upval)
                local global_unread_message_count = a1_2.responseBody.global_unread_message_count
                u62:info("Initial unread message count: {}", global_unread_message_count)

                if a1.isInExperience then
                    InExperienceAppChatModal:markInitialUnreadCountReceived(global_unread_message_count or 0)
                end

                u2.fireAnalyticsEvent(
                    EventNames.preloadSocialTabDataEvent,
                    {unreadConversationCount = global_unread_message_count}
                )
            end)):catch(function(a1) -- Line: 70; upvalues: u62 (upval), u2 (upval), EventNames (upval)
                u62:error("Failure in GetConversationMetadata. Error: {}", (tostring(a1)))

                u2.fireAnalyticsEvent(
                    EventNames.preloadSocialTabDataFailedEvent,
                    {}
                )
            end)
        end,
        v3
    )

    v3 = {u4, u12}
    React.useEffect(
        function() -- Line: 76; upvalues: u62 (upval), u12 (val), u4 (val)
            u62:info("Dispatching unread messsage count as {}", u12)
            u4(u12)
        end,
        v3
    )

    v3 = {u6, u27}
    useRealtimePlatformChat(
        function(a1) -- Line: 81; upvalues: u62 (upval), u27 (val), u6 (val), AppChatNetworking (upval)
            local v1 = true

            if a1.Type ~= "ChannelMetadataUpdated" then
                v1 = a1.Type == "ChannelMarkedRead"
            end

            if v1 then
                u62:info("Received event {}, fetching conversation metadata to get unread count", a1.Type)

                if u27 then
                    u62:info("Chat tab is visible during realtime event, calling clear endpoint")

                    ;(u6((AppChatNetworking.rodux.ClearGlobalUnreadCount.API()))):catch(function(a1)
                        -- Line: 89
                        -- upvalues: u62 (upval)
                        u62:error("Failure in ClearGlobalUnreadCount. Error: {}", (tostring(a1)))
                    end)

                    return
                end

                ;(u6((AppChatNetworking.rodux.GetConversationMetadata.API()))):catch(function(a1)
                    -- Line: 93
                    -- upvalues: u62 (upval)
                    u62:error("Failure in GetConversationMetadata. Error: {}", (tostring(a1)))
                end)
            end
        end,
        v3
    )

    local v4 = {u6, u27}
    RealtimeDelivery.useRealtimeConnectionStateChanged(
        "CommunicationChannels",
        function(a1, a2) -- Line: 103; upvalues: u62 (upval), u27 (val), u6 (val), AppChatNetworking (upval)
            if a1 == Enum.ConnectionState.Connected and a2 then
                u62:info("Connection re-established, fetching conversation metadata to get unread count")

                if u27 then
                    u62:info("Chat tab is visible during connection recovery, calling clear endpoint")

                    ;(u6((AppChatNetworking.rodux.ClearGlobalUnreadCount.API()))):catch(function(a1)
                        -- Line: 109
                        -- upvalues: u62 (upval)
                        u62:error("Failure in ClearGlobalUnreadCount. Error: {}", (tostring(a1)))
                    end)

                    return
                end

                ;(u6((AppChatNetworking.rodux.GetConversationMetadata.API()))):catch(function(a1)
                    -- Line: 113
                    -- upvalues: u62 (upval)
                    u62:error("Failure in GetConversationMetadata. Error: {}", (tostring(a1)))
                end)
            end
        end,
        v4
    )

    return nil
end)