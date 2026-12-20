-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ConversationModal.ConversationBottomModalContainer
-- Decompile time: 5.25 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)

require(AppChat.types)

local ConversationBottomModal = require(Parent.AppChatNetworking).Constants.ConversationBottomModal
local ModalConfiguration = require(AppChat.Models.ModalConfiguration)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local getDeepValue2 = require(AppChat.Utils.getDeepValue2)
local SocialExperiments = require(Parent.SocialExperiments)
local FFlagTestDeviceForFAEUpsell = SocialExperiments.FFlagTestDeviceForFAEUpsell
local FFlagAppChatUseSignalsForModals = require(AppChat.Flags.FFlagAppChatUseSignalsForModals)
local GetModalsStore = if not FFlagAppChatUseSignalsForModals then
    nil
else
    require(AppChat.Stores.GetModalsStore)
local useConversationModal = if not FFlagAppChatUseSignalsForModals then
    nil
else
    require(AppChat.Hooks.useConversationModal)
local deviceMeetsRequirementsForFAE = SocialExperiments.deviceMeetsRequirementsForFAE
local ConversationModal = require(script.Parent.ConversationModal)
local AppChatFAEBanner = require(AppChat.Components.FaeBanner.AppChatFAEBanner)
local u71 = {shouldShowLegacyBottomModal = false}

function u71.onHeightChanged(a1) -- Line: 39
end

return React.memo(function(a1)
    -- Line: 42
    -- upvalues: Cryo (val), u71 (val), FFlagAppChatUseSignalsForModals (val), useConversationModal (val)
    -- upvalues: GetModalsStore (val), ModalConfiguration (val), useSelector (val), getDeepValue2 (val), React (val)
    -- upvalues: ConversationBottomModal (val), AppChatFAEBanner (val), FFlagTestDeviceForFAEUpsell (val)
    -- upvalues: deviceMeetsRequirementsForFAE (val), ConversationModal (val), Foundation (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.union(u71, a1)
    local v1 = if not FFlagAppChatUseSignalsForModals then
        useSelector(function(a1) -- Line: 52; upvalues: getDeepValue2 (upval), u6 (val), ModalConfiguration (upval)
            return getDeepValue2(a1, (("ChatAppReducer.Modals.conversationBottomModals.%*"):format(u6.conversationId)))
                or ModalConfiguration.default
        end)
    else
        useConversationModal(GetModalsStore(false).getConversationBottomModals, u6.conversationId)
            or ModalConfiguration.defaultConversationBottomModal
    local useCallback = React.useCallback
    local v2 = {u6.onHeightChanged}
    local v3 = useCallback(
        function(a1) -- Line: 57; upvalues: u6 (val)
            u6.onHeightChanged(a1.AbsoluteSize.Y)
        end,
        v2
    )
    local v4 = nil

    if not u6.shouldShowChatInputBar
        and v1
        and v1.modal_variant ~= nil
        and v1.modal_variant ~= ConversationBottomModal.None then
        v4 = React.createElement(
            AppChatFAEBanner,
            {modalConfiguration = v1, conversationId = u6.conversationId}
        )
    end

    if FFlagTestDeviceForFAEUpsell and not deviceMeetsRequirementsForFAE() then
        return nil
    end

    if not v4 and u6.shouldShowLegacyBottomModal then
        v4 = React.createElement(
            ConversationModal,
            {bodyText = u6.legacyBottomModalText}
        )
    end

    return React.createElement(
        Foundation.View,
        {tag = "auto-y size-full-0", LayoutOrder = u6.layoutOrder, onAbsoluteSizeChanged = v3},
        {ConversationBottomModal = v4}
    )
end)