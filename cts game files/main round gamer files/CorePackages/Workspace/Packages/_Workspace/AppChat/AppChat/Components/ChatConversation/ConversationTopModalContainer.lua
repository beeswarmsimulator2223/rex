-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ConversationTopModalContainer
-- Decompile time: 11.33 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local u13 = (require(AppChat.Logger)):new(script.Name)
local Foundation = require(Parent.Foundation)

require(AppChat.types)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local AppChatNetworking = require(Parent.AppChatNetworking)
local ConversationTopModal = AppChatNetworking.Constants.ConversationTopModal
local ModalConfiguration = require(AppChat.Models.ModalConfiguration)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local getDeepValue2 = require(AppChat.Utils.getDeepValue2)
local useRecordModalSeenWithDelay = require(AppChat.Hooks.useRecordModalSeenWithDelay)
local ModalSequence = AppChatNetworking.Constants.ModalSequence
local useRecordModalSequenceResponseForConversation = require(AppChat.Hooks.useRecordModalSequenceResponseForConversation)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local DismissedChatModal = require(AppChat.Conversations.Actions.DismissedChatModal)
local useIsGuiInChatVisible = require(AppChat.Hooks.useIsGuiInChatVisible)
local ConversationBannerContainer = require(script.Parent.ConversationBanner.ConversationBannerContainer)
local SduiConstants = require(AppChat.Sdui.SduiConstants)
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local SduiFeatureEntryPoint = SduiSharedUtilities.SduiFeatureEntryPoint
local useComponentConfig = SduiSharedUtilities.useComponentConfig
local FIntAppChatModalSeenImpressionDelayMs = require(AppChat.Flags.FIntAppChatModalSeenImpressionDelayMs)
local FFlagAppChatUseSignalsForModals = require(AppChat.Flags.FFlagAppChatUseSignalsForModals)
local GetModalsStore = if not FFlagAppChatUseSignalsForModals then
    nil
else
    require(AppChat.Stores.GetModalsStore)
local useConversationModal = if not FFlagAppChatUseSignalsForModals then
    nil
else
    require(AppChat.Hooks.useConversationModal)
local u105 = {}

function u105.setModalHeight(a1) -- Line: 44
end

local u107 = {
    [ConversationTopModal.AddTrustedConnection] = ConversationBannerContainer,
    [ConversationTopModal.TrustedConnectionRequest] = ConversationBannerContainer,
}

return React.memo(function(a1)
    -- Line: 53
    -- upvalues: Cryo (val), u105 (val), FFlagAppChatUseSignalsForModals (val), useConversationModal (val)
    -- upvalues: GetModalsStore (val), ModalConfiguration (val), useSelector (val), getDeepValue2 (val), u107 (val)
    -- upvalues: useDispatch (val), useRecordModalSequenceResponseForConversation (val), React (val)
    -- upvalues: useIsGuiInChatVisible (val), SduiConstants (val), useComponentConfig (val)
    -- upvalues: useRecordModalSeenWithDelay (val), ModalSequence (val), FIntAppChatModalSeenImpressionDelayMs (val)
    -- upvalues: u13 (val), DismissedChatModal (val), AppChatNetworking (val), SduiFeatureEntryPoint (val)
    -- upvalues: ConversationTopModal (val), Foundation (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.union(u105, a1)
    local u23 = if not FFlagAppChatUseSignalsForModals then
        useSelector(function(a1) -- Line: 60; upvalues: getDeepValue2 (upval), u6 (val), ModalConfiguration (upval)
            return getDeepValue2(a1, (("ChatAppReducer.Modals.conversationTopModals.%*"):format(u6.conversationId)))
                or ModalConfiguration.default
        end)
    else
        useConversationModal(GetModalsStore(false).getConversationTopModals, u6.conversationId)
            or ModalConfiguration.defaultConversationTopModal
    local modal_layout = u23.modal_layout
    local v1 = u107[u23.modal_variant]
    local u30 = useDispatch()
    local u35 = useRecordModalSequenceResponseForConversation(u6.conversationId)
    local v2 = React.useRef(nil)
    local v3 = useIsGuiInChatVisible(
        v2,
        {v2.current, v1}
    )
    local v4 = SduiConstants.getConversationTopModalConfigKey(u6.conversationId)
    local v5 = useComponentConfig(v4, SduiConstants.ConversationTopModalIdentifier)
    local v6 = false

    if v1 == nil then
        v6 = v5 ~= nil
    end

    useRecordModalSeenWithDelay({
        modalSequence = ModalSequence.ConversationTopModal,
        modalVariant = u23.modal_variant,
        actionToRecord = modal_layout.seen_record_action,
        delayMs = FIntAppChatModalSeenImpressionDelayMs,
        canRecordAction = v3 and v1 ~= nil,
        conversationId = u6.conversationId,
    })

    local useCallback = React.useCallback
    local v7 = {
        u6.conversationId,
        u23.modal_layout.dismissed_record_action,
        u23.modal_variant,
        u35,
        u30,
    }
    local v8 = useCallback(
        function()
            -- Line: 90
            -- upvalues: u35 (val), u23 (ref), ModalSequence (upval), u13 (upval), u30 (val), DismissedChatModal (upval)
            -- upvalues: AppChatNetworking (upval), u6 (val)
            (u35(u23.modal_layout.dismissed_record_action, ModalSequence.ConversationTopModal, nil, u23.modal_variant)):catch(function(a1)
                -- Line: 96
                -- upvalues: u13 (upval), u23 (upval)
                u13:warning((("Error in ConversationOverlayContainer %* -> RecordModalSequenceResponse: %*"):format(u23.modal_layout.id, (tostring(a1)))))
            end)

            u30(DismissedChatModal(AppChatNetworking.Constants.ModalSequence.ConversationTopModal, u6.conversationId))
        end,
        v7
    )
    local useCallback_2 = React.useCallback
    local v9 = {u6.setModalHeight}
    local v10 = useCallback_2(
        function(a1) -- Line: 116; upvalues: u6 (val)
            u6.setModalHeight(a1.AbsoluteSize.Y)
        end,
        v9
    )
    v7 = nil

    if v1 then
        local createElement = React.createElement
        local v11 = {
            conversationId = u6.conversationId,
            modalVariant = u23.modal_variant,
            onDismissed = v8,
        }
        local body = modal_layout.body and modal_layout.body.text
        v11.bodyText = body
        local buttons = modal_layout.buttons
            and modal_layout.buttons[1] and modal_layout.buttons[1].text
        v11.actionText = buttons
        v7 = createElement(v1, v11)
    elseif v6 then
        v7 = React.createElement(
            SduiFeatureEntryPoint,
            {
                shouldDisplayLoading = false,
                shouldDisplayError = false,
                configKey = v4,
                identifier = SduiConstants.ConversationTopModalIdentifier,
                appPage = SduiConstants.SurfaceKey,
            }
        )
    elseif u23.modal_variant ~= nil and u23.modal_variant ~= ConversationTopModal.None then
        u13:warning((("Unsupported ConversationTopModal variant: %*"):format(u23.modal_variant)))
    end

    return (React.createElement(
        Foundation.View,
        {
            tag = "gui-objects-default auto-y size-full-0",
            LayoutOrder = u6.layoutOrder,
            onAbsoluteSizeChanged = v10,
            ref = if not v6 then v2 else nil,
        },
        {conversationTopModal = v7}
    ))
end)