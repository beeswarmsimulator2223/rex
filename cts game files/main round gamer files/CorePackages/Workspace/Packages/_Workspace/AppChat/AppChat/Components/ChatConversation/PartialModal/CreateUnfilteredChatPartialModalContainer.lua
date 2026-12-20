-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.PartialModal.CreateUnfilteredChatPartialModalContainer
-- Decompile time: 8.05 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local memo = React.memo
local useAnalytics = require(AppChat.Analytics.useAnalytics)
local useCallback = React.useCallback
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useEffectOnMount = require(Parent.RoactUtils).Hooks.useEffectOnMount
local useIsLocalPlayerPartyVoiceEligible = require(Parent.SquadsCore.Hooks).useIsLocalPlayerPartyVoiceEligible
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local useState = React.useState
local AppChatNetworking = require(Parent.AppChatNetworking)
local EventNames = require(AppChat.Analytics.EventNames)
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local useLayerCollector = UIBlox.Core.Layout.LayerCollector.useLayerCollector
local PartialModal = require(script.Parent.PartialModal)
local u69 = {
    conversationId = "",
    titleKey = "Feature.Chat.Heading.CreateUnfilteredChatDialog",
    bodyKey = "Feature.Chat.Description.CreateUnfilteredChatDialog",
    bodyKeyWithVoice = "Feature.Chat.Description.CreateUnfilteredChatWithVoice",
    networkErrorTextKey = "Feature.Toast.NetworkingError.SomethingIsWrong",
    actionKey = "Feature.Chat.Action.Create",
    cancelAlertKey = "Feature.Chat.Action.Cancel",
}

function u69.onDismissed() -- Line: 41
end

function u69.navigateToConversation(a1) -- Line: 42
end

function u69.navigateToToast(a1) -- Line: 43
end

return memo(function(a1)
    -- Line: 53
    -- upvalues: Cryo (val), u69 (val), useStyle (val), useScreenSize (val), useLayerCollector (val), useState (val)
    -- upvalues: useDispatch (val), useAnalytics (val), useIsLocalPlayerPartyVoiceEligible (val), useEffectOnMount (val)
    -- upvalues: EventNames (val), useLocalization (val), useCallback (val), AppChatNetworking (val), React (val)
    -- upvalues: PartialModal (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.union(u69, a1)
    local v1 = useStyle()
    local absoluteSize = useScreenSize()
    local v2 = useLayerCollector()

    if v2 and v2.absoluteSize then
        absoluteSize = v2.absoluteSize
    end

    local v3, u18 = useState(false)
    local u20 = useDispatch()
    local u22 = useAnalytics()
    local v4 = useIsLocalPlayerPartyVoiceEligible()

    useEffectOnMount(function() -- Line: 66; upvalues: u22 (val), EventNames (upval), u6 (val)
        if u22 then
            u22.fireAnalyticsEvent(
                EventNames.ConversationUpgradeDialogRendered,
                {conversationId = u6.conversationId}
            )
        end
    end)

    local u37 = useLocalization({
        networkErrorText = u6.networkErrorTextKey,
        titleText = u6.titleKey,
        bodyText = u6.bodyKey,
        bodyTextWithVoice = u6.bodyKeyWithVoice,
        actionText = u6.actionKey,
        cancelAlertText = u6.cancelAlertKey,
    })
    local v5 = {u6.navigateToToast, u37.networkErrorText}
    local u43 = useCallback(
        function() -- Line: 83; upvalues: u6 (val), u37 (val)
            u6.navigateToToast(u37.networkErrorText)
        end,
        v5
    )
    local v6 = {u20, u18, u43, u6.navigateToConversation, u6.conversationId, u22}
    local v7 = useCallback(
        function()
            -- Line: 88
            -- upvalues: u22 (val), EventNames (upval), u6 (val), u18 (val), u20 (val), AppChatNetworking (upval)
            -- upvalues: u43 (val)
            if u22 then
                u22.fireAnalyticsEvent(
                    EventNames.ConversationUpgradeDialogActionClicked,
                    {conversationId = u6.conversationId}
                )
            end

            u18(true)

            ;(((u20((AppChatNetworking.rodux.DuplicateConversation.API(u6.conversationId, "trusted_comms")))):andThen(function(a1)
                -- Line: 96
                -- upvalues: u6 (upval), u43 (upval)
                local responseBody = a1.responseBody
                local conversations = responseBody
                    and responseBody.conversations
                        and responseBody.conversations[1] and responseBody.conversations[1].id

                if conversations then
                    u6.navigateToConversation(conversations)
                    return
                end

                u43()
            end)):catch(function() -- Line: 108; upvalues: u43 (upval)
                u43()
            end)):finally(function() -- Line: 111; upvalues: u18 (upval)
                u18(false)
            end)
        end,
        v6
    )
    local v8 = {u6.onDismissed, u22, u6.conversationId}
    v5 = useCallback(
        function() -- Line: 117; upvalues: u22 (val), EventNames (upval), u6 (val)
            if u22 then
                u22.fireAnalyticsEvent(
                    EventNames.ConversationUpgradeDialogDismissed,
                    {conversationId = u6.conversationId}
                )
            end

            u6.onDismissed()
        end,
        v8
    )
    local createElement = React.createElement
    local v9 = {titleText = u37.titleText}
    local bodyTextWithVoice = if not v4 then u37.bodyText else u37.bodyTextWithVoice
    v9.bodyText = bodyTextWithVoice
    v9.actionText = u37.actionText
    v9.cancelAlertText = u37.cancelAlertText
    v9.isButtonDisabled = v3
    v9.screenSize = absoluteSize
    v9.onActivated = v7
    v9.onDismissed = v5
    v9.style = v1

    return createElement(PartialModal, v9)
end)