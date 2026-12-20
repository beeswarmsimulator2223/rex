-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ConversationBanner.ConversationBannerContainer
-- Decompile time: 12.46 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)

require(AppChat.types)

local ConversationTopModal = AppChatNetworking.Constants.ConversationTopModal
local ConversationOverlay = AppChatNetworking.Constants.ConversationOverlay
local EnumScreens = require(AppChat.EnumScreens)
local useNavigation = require(Parent.Navigation).useNavigation
local useTelemetry = require(AppChat.Telemetry.useTelemetry)
local ChatConversationTelemetryLayer = require(AppChat.Telemetry.Layers.ChatConversationTelemetryLayer)
local ConversationTopModalTelemetry = require(script.Parent.Parent.ConversationTopModalTelemetry)
local ModalTelemetry = require(AppChat.Components.ModalTelemetry)
local useGetConversationFromId = require(AppChat.Hooks.useGetConversationFromId)
local useGetOneToOneFriendIdFromConversationId = require(AppChat.Hooks.useGetOneToOneFriendIdFromConversationId)

require(AppChat.Models.ConversationChannels)

local ConversationBanner = require(script.Parent.ConversationBanner)
local u65 = {}
u65[ConversationTopModal.AddTrustedConnection] = {onActivatedOverlayVariant = ConversationOverlay.AddTrustedConnectionU18}
u65[ConversationTopModal.TrustedConnectionRequest] = {onActivatedOverlayVariant = ConversationOverlay.TrustedConnectionRequestU18}
local u72 = {actionText = "PLACEHOLDER Action", bodyText = "PLACEHOLDER Body"}

function u72.onDismissed() -- Line: 54
end

return React.memo(function(a1)
    -- Line: 57
    -- upvalues: Cryo (val), u72 (val), useNavigation (val), u65 (val), useTelemetry (val)
    -- upvalues: ChatConversationTelemetryLayer (val), useGetConversationFromId (val)
    -- upvalues: useGetOneToOneFriendIdFromConversationId (val), React (val), ConversationTopModalTelemetry (val)
    -- upvalues: ModalTelemetry (val), EnumScreens (val), ConversationBanner (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.union(u72, a1)
    local u8 = useNavigation()
    local u11 = u65[u6.modalVariant]
    local u25 = nil
    local u16 = useTelemetry(ChatConversationTelemetryLayer.Context)
    local v1 = useGetConversationFromId(u6.conversationId)

    if v1 and v1.participants then
        u25 = table.concat(v1.participants, ",")
    end

    local u29 = useGetOneToOneFriendIdFromConversationId(u6.conversationId)
    local useEffect = React.useEffect
    local v2 = {u6.modalVariant}

    useEffect(
        function() -- Line: 68; upvalues: u16 (val), ConversationTopModalTelemetry (upval), u6 (val), u25 (ref)
            u16.emit(
                ConversationTopModalTelemetry.Events.ModalRendered,
                {modalVariant = u6.modalVariant, modalContext = u25}
            )
        end,
        v2
    )

    local useCallback = React.useCallback
    v2 = {u6.onDismissed}
    local v3 = useCallback(
        function()
            -- Line: 75
            -- upvalues: u6 (val), u16 (val), ConversationTopModalTelemetry (upval), ModalTelemetry (upval), u25 (ref)
            u6.onDismissed()

            u16.emit(
                ConversationTopModalTelemetry.Events.ModalAction,
                {
                    modalVariant = u6.modalVariant,
                    action = ModalTelemetry.Enums.ModalActions.Dismiss,
                    modalContext = u25,
                }
            )
        end,
        v2
    )
    local v4 = {u8, u11, u29}
    local v5 = React.useCallback(
        function()
            -- Line: 84
            -- upvalues: u11 (val), u8 (val), EnumScreens (upval), u29 (val), u6 (val), u16 (val)
            -- upvalues: ConversationTopModalTelemetry (upval), ModalTelemetry (upval), u25 (ref)
            if u11 then
                u8.navigate(
                    EnumScreens.TrustedConnectionsUpsell,
                    {
                        isOverlay = true,
                        userId = u29,
                        modalVariant = u11.onActivatedOverlayVariant,
                        conversationId = u6.conversationId,
                    }
                )
            end

            u16.emit(
                ConversationTopModalTelemetry.Events.ModalAction,
                {
                    modalVariant = u6.modalVariant,
                    action = ModalTelemetry.Enums.ModalActions.PrimaryCta,
                    modalContext = u25,
                }
            )
        end,
        v4
    )

    if u11 then
        return (React.createElement(
            ConversationBanner,
            {
                actionText = u6.actionText,
                bodyText = u6.bodyText,
                onDismissed = v3,
                onActivated = v5,
                layoutOrder = u6.layoutOrder,
            }
        ))
    end

    return nil
end)