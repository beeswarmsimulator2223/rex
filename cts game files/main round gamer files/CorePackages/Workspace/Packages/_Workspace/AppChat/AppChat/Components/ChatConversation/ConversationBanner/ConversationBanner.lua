-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ConversationBanner.ConversationBanner
-- Decompile time: 2.73 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)

require(AppChat.types)

local useTokens = Foundation.Hooks.useTokens
local useChatPagePadding = require(AppChat.Contexts.ChatPagePadding.useChatPagePadding)
local u25 = {actionText = "PLACEHOLDER Action", bodyText = "PLACEHOLDER Body"}

function u25.onActivated() -- Line: 24
end

function u25.onDismissed() -- Line: 25
end

return React.memo(function(a1)
    -- Line: 28
    -- upvalues: Cryo (val), u25 (val), useTokens (val), useChatPagePadding (val), React (val), Foundation (val)
    -- types: a1: table
    local v1 = Cryo.Dictionary.union(u25, a1)
    local Medium = useTokens().Padding.Medium
    local v2 = useChatPagePadding()

    return React.createElement(
        Foundation.View,
        {
            tag = "row gap-medium align-y-center size-full-0 auto-y bg-shift-200",
            padding = {
                left = UDim.new(0, v2.left),
                right = UDim.new(0, v2.right),
                top = UDim.new(0, Medium),
                bottom = UDim.new(0, Medium),
            },
            LayoutOrder = v1.layoutOrder,
        },
        {
            BodyText = React.createElement(
                Foundation.Text,
                {
                    tag = "text-title-medium text-align-x-left text-truncate-end content-emphasis auto-y fill",
                    LayoutOrder = 1,
                    Text = v1.bodyText,
                }
            ),
            ActionContainer = React.createElement(
                Foundation.View,
                {LayoutOrder = 2, tag = "row gap-small align-y-center auto-xy"},
                {
                    ActionButton = React.createElement(
                        Foundation.Button,
                        {
                            LayoutOrder = 1,
                            text = v1.actionText,
                            onActivated = v1.onActivated,
                            size = Foundation.Enums.InputSize.Small,
                        }
                    ),
                    CloseButton = React.createElement(
                        Foundation.View,
                        {
                            LayoutOrder = 2,
                            tag = "auto-xy x-default-transparent radius-small padding-xsmall",
                            onActivated = v1.onDismissed,
                        },
                        {
                            Icon = React.createElement(
                                Foundation.Icon,
                                {
                                    size = Foundation.Enums.IconSize.Large,
                                    name = Foundation.Enums.IconName.X,
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end)