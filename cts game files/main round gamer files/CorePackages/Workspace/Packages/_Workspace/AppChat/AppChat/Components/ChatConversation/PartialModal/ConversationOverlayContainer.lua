-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.PartialModal.ConversationOverlayContainer
-- Decompile time: 9.24 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local u16 = (require(AppChat.Logger)):new(script.Name)
local AppChatNetworking = require(Parent.AppChatNetworking)
local React = require(Parent.React)
local ConversationOverlay = AppChatNetworking.Constants.ConversationOverlay
local ModalSequence = AppChatNetworking.Constants.ModalSequence
local getDeepValue2 = require(AppChat.Utils.getDeepValue2)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useShouldShowConversationOverlay = require(AppChat.Hooks.useShouldShowConversationOverlay)
local useRecordModalSeenWithDelay = require(AppChat.Hooks.useRecordModalSeenWithDelay)
local ModalConfiguration = require(AppChat.Models.ModalConfiguration)
local TrustedFriendsUpsellContainer = require(AppChat.Components.TrustedFriendsUpsell.TrustedFriendsUpsellContainer)
local useGetOneToOneFriendIdFromConversationId = require(AppChat.Hooks.useGetOneToOneFriendIdFromConversationId)
local useRecordModalSequenceResponseForConversation = require(AppChat.Hooks.useRecordModalSequenceResponseForConversation)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local DismissedChatModal = require(AppChat.Conversations.Actions.DismissedChatModal)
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
local u93 = {
    [ConversationOverlay.TrustedConnectionCreated] = true,
    [ConversationOverlay.AddTrustedConnectionU18] = true,
    [ConversationOverlay.TrustedConnectionRequestU18] = true,
}

return React.memo(function(a1)
    -- Line: 40
    -- upvalues: FFlagAppChatUseSignalsForModals (val), useConversationModal (val), GetModalsStore (val)
    -- upvalues: ModalConfiguration (val), useSelector (val), getDeepValue2 (val), React (val)
    -- upvalues: useShouldShowConversationOverlay (val), u93 (val), useRecordModalSequenceResponseForConversation (val)
    -- upvalues: useDispatch (val), useGetOneToOneFriendIdFromConversationId (val), useRecordModalSeenWithDelay (val)
    -- upvalues: ModalSequence (val), FIntAppChatModalSeenImpressionDelayMs (val), AppChatNetworking (val), u16 (val)
    -- upvalues: DismissedChatModal (val), TrustedFriendsUpsellContainer (val)
    -- types: a1: table
    local u17 = if not FFlagAppChatUseSignalsForModals then
        useSelector(function(a1_2) -- Line: 46; upvalues: getDeepValue2 (upval), a1 (val), ModalConfiguration (upval)
            return getDeepValue2(a1_2, (("ChatAppReducer.Modals.conversationOverlays.%*"):format(a1.conversationId)))
                or ModalConfiguration.default
        end)
    else
        useConversationModal(GetModalsStore(false).getConversationOverlays, a1.conversationId)
            or ModalConfiguration.defaultConversationOverlay
    local useMemo = React.useMemo
    local v1 = {a1.conversationId}
    u17 = useMemo(
        function() -- Line: 52; upvalues: u17 (ref)
            return u17
        end,
        v1
    )
    local modal_layout = u17.modal_layout
    local u36 = useShouldShowConversationOverlay(a1.conversationId)

    if u36 then
        u36 = u93[u17.modal_variant] == true
    end

    local u40 = useRecordModalSequenceResponseForConversation(a1.conversationId)
    local u42 = useDispatch()
    local v2 = useGetOneToOneFriendIdFromConversationId(a1.conversationId)

    useRecordModalSeenWithDelay({
        modalSequence = ModalSequence.ConversationOverlay,
        modalId = modal_layout.id,
        modalVariant = u17.modal_variant,
        actionToRecord = modal_layout.seen_record_action,
        delayMs = FIntAppChatModalSeenImpressionDelayMs,
        canRecordAction = u36,
        conversationId = a1.conversationId,
    })

    local v3 = {u36}
    React.useEffect(
        function() -- Line: 72; upvalues: u36 (val), a1 (val)
            if not u36 then
                a1.dismissModal()
            end
        end,
        v3
    )

    local useCallback = React.useCallback
    v3 = {
        a1.conversationId,
        u17.modal_layout.dismissed_record_action,
        u17.modal_layout.id,
        u17.modal_variant,
        u40,
        u42,
        a1.dismissModal,
    }
    local v4 = useCallback(
        function()
            -- Line: 79
            -- upvalues: u40 (val), u17 (ref), AppChatNetworking (upval), u16 (upval), a1 (val), u42 (val)
            -- upvalues: DismissedChatModal (upval)
            (u40(u17.modal_layout.dismissed_record_action, AppChatNetworking.Constants.ModalSequence.ConversationOverlay, u17.modal_layout.id, u17.modal_variant)):catch(function(a1)
                -- Line: 85
                -- upvalues: u16 (upval), u17 (upval)
                u16:warning((("Error in ConversationOverlayContainer %* -> RecordModalSequenceResponse: %*"):format(u17.modal_layout.id, (tostring(a1)))))
            end)

            a1.dismissModal()
            u42(DismissedChatModal(AppChatNetworking.Constants.ModalSequence.ConversationOverlay, a1.conversationId))
        end,
        v3
    )

    if u36 and v2 then
        return (React.createElement(
            TrustedFriendsUpsellContainer,
            {
                userId = v2,
                conversationId = a1.conversationId,
                analyticsModalVariant = u17.modal_variant,
                dismissModal = v4,
            }
        ))
    end

    return nil
end)