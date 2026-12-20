-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.PushNotificationsUpsellCard
-- Decompile time: 4.59 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local LocalizationStrings = require(BuildExperience.LocalizationStrings)
local ChatCardPriority = require(script.Parent.ChatCardEmphasis.ChatCardPriority)
local useChatCardEmphasis = require(script.Parent.ChatCardEmphasis.useChatCardEmphasis)
local Button = Foundation.Button
local Text = Foundation.Text
local View = Foundation.View
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local InputSize = Foundation.Enums.InputSize

return function(a1)
    -- Line: 28
    -- upvalues: useLocalization (val), LocalizationStrings (val), useChatCardEmphasis (val), ChatCardPriority (val)
    -- upvalues: React (val), View (val), Text (val), Button (val), InputSize (val), ButtonVariant (val)
    -- upvalues: FillBehavior (val)
    -- types: a1: table
    local v1 = useLocalization({
        disabledDescription = LocalizationStrings.CHAT_NOTIFICATION_DISABLED_DESCRIPTION,
        dontAskAgain = LocalizationStrings.CHAT_DONT_ASK_AGAIN,
        notifyMe = LocalizationStrings.CHAT_NOTIFY_ME,
        openSettings = LocalizationStrings.CHAT_OPEN_SETTINGS,
        promptDescription = LocalizationStrings.CHAT_NOTIFICATION_PROMPT_DESCRIPTION,
        promptTitle = LocalizationStrings.CHAT_NOTIFICATION_PROMPT_TITLE,
    })
    local v2 = a1.shouldOpenSettings == true
    local v3 = useChatCardEmphasis(ChatCardPriority.PushNotificationsUpsell)
    local createElement = React.createElement
    local v4 = {
        tag = "col gap-medium size-full-0 auto-y padding-large stroke-standard stroke-default radius-large",
        testId = "PushNotificationsUpsellCard",
        LayoutOrder = a1.LayoutOrder,
    }
    local v5 = {
        Title = React.createElement(
            Text,
            {
                LayoutOrder = 1,
                tag = "size-full-0 auto-y text-title-medium text-wrap text-align-x-left content-emphasis",
                Text = v1.promptTitle,
            }
        ),
    }
    local createElement_3 = React.createElement
    local v6 = {
        LayoutOrder = 2,
        tag = "size-full-0 auto-y text-body-medium text-wrap text-align-x-left content-emphasis",
    }
    local disabledDescription = if not v2 then v1.promptDescription else v1.disabledDescription
    v6.Text = disabledDescription
    v5.Description = createElement_3(Text, v6)
    local createElement_4 = React.createElement
    local v7 = {}
    local createElement_5 = React.createElement
    local v8 = {LayoutOrder = 1}
    local openSettings = if not v2 then v1.notifyMe else v1.openSettings
    v8.text = openSettings
    v8.size = InputSize.Small
    local SoftEmphasis = if v3 ~= false then ButtonVariant.Emphasis else ButtonVariant.SoftEmphasis
    v8.variant = SoftEmphasis
    v8.fillBehavior = FillBehavior.Fill
    v8.isLoading = a1.isRequestPending == true
    local onOpenSettings = if not v2 then a1.onNotifyMe else a1.onOpenSettings
    v8.onActivated = onOpenSettings
    v8.testId = if not v2 then
        "PushNotificationsUpsellCard.NotifyMe"
    else
        "PushNotificationsUpsellCard.OpenSettings"
    v7.PrimaryAction = createElement_5(Button, v8)
    v7.NotNow = React.createElement(
        Button,
        {
            LayoutOrder = 2,
            testId = "PushNotificationsUpsellCard.NotNow",
            text = v1.dontAskAgain,
            size = InputSize.Small,
            variant = ButtonVariant.Standard,
            fillBehavior = FillBehavior.Fill,
            onActivated = a1.onNotNow,
        }
    )
    v5.Actions = createElement_4(
        View,
        {LayoutOrder = 3, tag = "row gap-small size-full-0 auto-y"},
        v7
    )

    return createElement(View, v4, v5)
end