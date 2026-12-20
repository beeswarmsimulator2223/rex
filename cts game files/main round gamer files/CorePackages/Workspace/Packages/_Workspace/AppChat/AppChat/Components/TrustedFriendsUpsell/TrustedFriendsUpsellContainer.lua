-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.TrustedFriendsUpsell.TrustedFriendsUpsellContainer
-- Decompile time: 12.88 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local AppChatNetworking = require(Parent.AppChatNetworking)
local React = require(Parent.React)
local TrustedContacts = require(Parent.TrustedContacts)
local AppTabBarRodux = require(Parent.AppTabBarRodux)
local ConversationOverlay = AppChatNetworking.Constants.ConversationOverlay
local useIsAppChatVerticallyConstrained = require(AppChat.App.Hooks.useIsAppChatVerticallyConstrained)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local refreshConversationUnfilteredThreadsDetails = require(AppChat.Conversations.Thunks.refreshConversationUnfilteredThreadsDetails)
local Promise = require(Parent.Promise)
local useIsInExperience = require(AppChat.Hooks.useIsInExperience)
local SetTabBarVisibleFromChat = AppTabBarRodux.Thunks.SetTabBarVisibleFromChat
local ConversationOverlayTelemetry = require(AppChat.Components.ChatConversation.PartialModal.ConversationOverlayTelemetry)
local ModalTelemetry = require(AppChat.Components.ModalTelemetry)
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local AppTelemetryLayer = require(AppChat.Telemetry.Layers.AppTelemetryLayer)
local TrustedFriendsModalEntry = TrustedContacts.TrustedFriendsModalEntry
local FIntUnfilteredThreadsPvDelayMs = require(AppChat.Flags.FIntUnfilteredThreadsPvDelayMs)

return function(a1)
    -- Line: 47
    -- upvalues: useIsAppChatVerticallyConstrained (val), useDispatch (val), useIsInExperience (val), useTelemetry (val)
    -- upvalues: AppTelemetryLayer (val), React (val), ConversationOverlayTelemetry (val)
    -- upvalues: SetTabBarVisibleFromChat (val), Promise (val), FIntUnfilteredThreadsPvDelayMs (val)
    -- upvalues: refreshConversationUnfilteredThreadsDetails (val), ModalTelemetry (val), TrustedFriendsModalEntry (val)
    -- types: a1: table
    local v1 = useIsAppChatVerticallyConstrained()
    local u4 = useDispatch()
    local u6 = useIsInExperience()
    local analyticsModalVariant = a1.analyticsModalVariant
    local conversationId = a1.conversationId
    local u12 = useTelemetry(AppTelemetryLayer.Context)
    local v2 = {analyticsModalVariant}

    React.useEffect(
        function() -- Line: 55; upvalues: analyticsModalVariant (val), u12 (val), ConversationOverlayTelemetry (upval)
            if analyticsModalVariant == nil then
                return
            end

            u12.emit(
                ConversationOverlayTelemetry.Events.ModalRendered,
                {modalVariant = analyticsModalVariant}
            )
        end,
        v2
    )

    v2 = {u4}
    React.useEffect(
        function() -- Line: 67; upvalues: u4 (val), SetTabBarVisibleFromChat (upval)
            u4(SetTabBarVisibleFromChat(false))
            return function() -- Line: 69; upvalues: u4 (upval), SetTabBarVisibleFromChat (upval)
                u4(SetTabBarVisibleFromChat(true))
            end
        end,
        v2
    )

    local useCallback = React.useCallback
    v2 = {conversationId, u4, a1.dismissModal, u6}
    local u33 = useCallback(
        function()
            -- Line: 74
            -- upvalues: a1 (val), conversationId (val), Promise (upval), FIntUnfilteredThreadsPvDelayMs (upval)
            -- upvalues: u4 (val), refreshConversationUnfilteredThreadsDetails (upval), u6 (val)
            a1.dismissModal()

            if conversationId ~= nil then
                (Promise.delay(FIntUnfilteredThreadsPvDelayMs / 1000)):andThen(function()
                    -- Line: 77
                    -- upvalues: u4 (upval), refreshConversationUnfilteredThreadsDetails (upval), conversationId (upval)
                    -- upvalues: u6 (upval)
                    u4(refreshConversationUnfilteredThreadsDetails(conversationId, u6))
                end)
            end
        end,
        v2
    )

    return React.createElement(
        TrustedFriendsModalEntry,
        {
            userId = a1.userId,
            source = a1.source,
            isVerticallyConstrained = v1,
            modalVariantOverride = a1.modalVariantOverride,
            onRequestSent = a1.onRequestSent,
            onRequestAccepted = a1.onRequestAccepted,
            onAcknowledged = React.useCallback(
                function()
                    -- Line: 91
                    -- upvalues: analyticsModalVariant (val), u12 (val), ConversationOverlayTelemetry (upval)
                    -- upvalues: ModalTelemetry (upval), a1 (val)
                    if analyticsModalVariant ~= nil then
                        u12.emit(
                            ConversationOverlayTelemetry.Events.ModalAction,
                            {
                                modalVariant = analyticsModalVariant,
                                action = ModalTelemetry.Enums.ModalActions.PrimaryCta,
                            }
                        )
                    end

                    if a1.onAcknowledged ~= nil then
                        a1.onAcknowledged()
                    end
                end,
                {u12, analyticsModalVariant, a1.onAcknowledged}
            ),
            onClosed = React.useCallback(
                function()
                    -- Line: 82
                    -- upvalues: analyticsModalVariant (val), u12 (val), ConversationOverlayTelemetry (upval)
                    -- upvalues: ModalTelemetry (upval), u33 (val)
                    if analyticsModalVariant ~= nil then
                        u12.emit(
                            ConversationOverlayTelemetry.Events.ModalAction,
                            {
                                modalVariant = analyticsModalVariant,
                                action = ModalTelemetry.Enums.ModalActions.Dismiss,
                            }
                        )
                    end

                    u33()
                end,
                {u33, u12, analyticsModalVariant}
            ),
        }
    )
end