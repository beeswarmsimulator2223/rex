-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.PartialModal.LearnMorePartialModalContainer
-- Decompile time: 12.96 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(AppChat.types)

local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local memo = React.memo
local useAnalytics = require(AppChat.Analytics.useAnalytics)
local useCallback = React.useCallback
local useEffectOnMount = require(Parent.RoactUtils).Hooks.useEffectOnMount
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local EventNames = require(AppChat.Analytics.EventNames)
local UIBlox = require(Parent.UIBlox)
local useStyle = UIBlox.Core.Style.useStyle
local useLayerCollector = UIBlox.Core.Layout.LayerCollector.useLayerCollector
local PartialModal = require(script.Parent.PartialModal)
local u54 = {
    conversationId = "",
    titleKey = "Feature.Chat.Heading.ExpressiveChat",
    bodyKey = "Feature.Chat.Description.ExpressiveChatLearnMore",
    cancelAlertKey = "CommonUI.Features.Action.Close",
}

function u54.onDismissed() -- Line: 33
end

return memo(function(a1)
    -- Line: 40
    -- upvalues: Cryo (val), u54 (val), useStyle (val), useScreenSize (val), useLayerCollector (val), useAnalytics (val)
    -- upvalues: useEffectOnMount (val), EventNames (val), useCallback (val), useLocalization (val), React (val)
    -- upvalues: PartialModal (val)
    -- types: a1: table
    local u6 = Cryo.Dictionary.union(u54, a1)
    local v1 = useStyle()
    local absoluteSize = useScreenSize()
    local v2 = useLayerCollector()

    if v2 and v2.absoluteSize then
        absoluteSize = v2.absoluteSize
    end

    local u16 = useAnalytics()
    useEffectOnMount(function() -- Line: 50; upvalues: u16 (val), EventNames (upval), u6 (val)
        if u16 then
            u16.fireAnalyticsEvent(
                EventNames.ConversationLearnMoreDialogRendered,
                {conversationId = u6.conversationId}
            )
        end
    end)

    local v3 = {u16, u6.conversationId, u6.onDismissed}
    local v4 = useCallback(
        function() -- Line: 58; upvalues: u16 (val), EventNames (upval), u6 (val)
            if u16 then
                u16.fireAnalyticsEvent(
                    EventNames.ConversationLearnMoreDialogDismissed,
                    {conversationId = u6.conversationId}
                )
            end

            u6.onDismissed()
        end,
        v3
    )
    local v5 = useLocalization({
        titleText = u6.titleKey,
        bodyText = u6.bodyKey,
        cancelAlertText = u6.cancelAlertKey,
    })

    return React.createElement(
        PartialModal,
        {
            titleText = v5.titleText,
            bodyText = v5.bodyText,
            cancelAlertText = v5.cancelAlertText,
            screenSize = absoluteSize,
            onDismissed = v4,
            style = v1,
        }
    )
end)