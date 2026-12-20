-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useShouldShowConversationOverlay
-- Decompile time: 2.76 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ConversationOverlay = require(Parent.AppChatNetworking).Constants.ConversationOverlay
local Logger = require(AppChat.Logger)
local getDeepValue2 = require(AppChat.Utils.getDeepValue2)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local FFlagAppChatUseSignalsForModals = require(AppChat.Flags.FFlagAppChatUseSignalsForModals)
local GetModalsStore = if not FFlagAppChatUseSignalsForModals then
    nil
else
    require(AppChat.Stores.GetModalsStore)
local useConversationModal = if not FFlagAppChatUseSignalsForModals then
    nil
else
    require(AppChat.Hooks.useConversationModal)
local u40 = {
    [ConversationOverlay.TrustedConnectionCreated] = true,
    [ConversationOverlay.AddTrustedConnectionU18] = true,
    [ConversationOverlay.TrustedConnectionRequestU18] = true,
}

return function(a1)
    -- Line: 23
    -- upvalues: FFlagAppChatUseSignalsForModals (val), useConversationModal (val), GetModalsStore (val)
    -- upvalues: ConversationOverlay (val), useSelector (val), getDeepValue2 (val), u40 (val), Logger (val)
    -- types: a1: string
    local v1, v2

    if not FFlagAppChatUseSignalsForModals then
        v1 = useSelector(function(a1_2) -- Line: 29; upvalues: getDeepValue2 (upval), a1 (val)
            return getDeepValue2(a1_2, (("ChatAppReducer.Modals.conversationOverlays.%*.modal_variant"):format(a1)))
                or ""
        end)
    else
        v2 = useConversationModal(GetModalsStore(false).getConversationOverlays, a1)
        v1 = v2 and v2.modal_variant or ConversationOverlay.None
    end

    if not (if v1 == "" then false else u40[v1])
        and v1 ~= ConversationOverlay.None
        and v1 ~= "" then
        Logger:warning((("Unsupported ConversationOverlay modal variant: %* for conversationId: %*"):format(v1, a1)))
    end

    return not not v2
end