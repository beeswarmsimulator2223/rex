-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ScrollToLatest.ScrollToLatestButton
-- Decompile time: 3.83 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local EventNames = require(AppChat.Analytics.EventNames)
local useAnalytics = require(AppChat.Analytics.useAnalytics)
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local InputSize = Foundation.Enums.InputSize
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide

return function(a1)
    -- Line: 26
    -- upvalues: useAnalytics (val), useLocalization (val), React (val), EventNames (val), Foundation (val)
    -- upvalues: PopoverSide (val), PopoverAlign (val), IconName (val), InputSize (val), ButtonVariant (val)
    -- types: a1: table
    local u2 = useAnalytics()
    local v1 = useLocalization({jumpToLatestMessages = "Feature.Chat.Action.JumpToLatestMessages"})
    local conversationId = a1.conversationId
    local messageListVersion = a1.messageListVersion
    local onActivated = a1.onActivated

    return React.createElement(
        Foundation.View,
        {
            tag = "position-bottom-right anchor-bottom-right auto-xy padding-medium",
            ZIndex = 2,
            testId = "chat-conversation-scrollToLatest",
        },
        {
            Tooltip = React.createElement(
                Foundation.Tooltip,
                {
                    title = v1.jumpToLatestMessages,
                    side = PopoverSide.Left,
                    align = PopoverAlign.Center,
                },
                {
                    Button = React.createElement(
                        Foundation.IconButton,
                        {
                            isCircular = true,
                            testId = "chat-conversation-scrollToLatest-button",
                            icon = IconName.ChevronLargeDown,
                            size = InputSize.Medium,
                            variant = ButtonVariant.Standard,
                            onActivated = React.useCallback(
                                function()
                                    -- Line: 35
                                    -- upvalues: u2 (val), EventNames (upval), conversationId (val)
                                    -- upvalues: messageListVersion (val), onActivated (val)
                                    u2.fireAnalyticsEvent(
                                        EventNames.ConversationScrollToLatestBtnClicked,
                                        {
                                            conversationId = conversationId,
                                            messageListVersion = messageListVersion,
                                        }
                                    )

                                    onActivated()
                                end,
                                {u2, conversationId, messageListVersion, onActivated}
                            ),
                        }
                    ),
                }
            ),
        }
    )
end