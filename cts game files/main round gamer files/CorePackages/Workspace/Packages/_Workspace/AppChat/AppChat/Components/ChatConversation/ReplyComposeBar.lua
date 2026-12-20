-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.ReplyComposeBar
-- Decompile time: 4.56 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local FFlagAppChatUseProfileFrameThumbnail = require(AppChat.Flags.FFlagAppChatUseProfileFrameThumbnail)
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local Foundation = require(Parent.Foundation)
local BuilderIcons = require(Parent.BuilderIcons)
local ReplyComposeBarText = require(script.Parent.ReplyComposeBarText)
local useFoundationPresence = require(AppChat.Hooks.useFoundationPresence)
local u31 = {LayoutOrder = 3}

function u31.onCloseActivated() -- Line: 32
end

function ReplyComposeBar(a1)
    -- Line: 35
    -- upvalues: Cryo (val), u31 (val), Foundation (val), useFoundationPresence (val), React (val)
    -- upvalues: FFlagAppChatUseProfileFrameThumbnail (val), ReplyComposeBarText (val), BuilderIcons (val)
    local v1 = Cryo.Dictionary.union(u31, a1)
    local v2 = Foundation.Hooks.useTokens()
    local v3 = useFoundationPresence(v1.replyingToUserId)
    local createElement = React.createElement
    local View = Foundation.View
    local v4 = {tag = "row size-full-0 auto-y align-y-center gap-medium", LayoutOrder = v1.LayoutOrder}
    local v5 = {}
    local v6 = v1.replyingToUserId
        and React.createElement(
            Foundation.Avatar,
            {
                LayoutOrder = 1,
                userId = v1.replyingToUserId,
                userPresence = v3.presence,
                backgroundStyle = v2.Color.Surface.Surface_200,
                size = Foundation.Enums.InputSize.Medium,
                includeProfileFrame = FFlagAppChatUseProfileFrameThumbnail,
            }
        )
        or nil
    v5.Avatar = v6
    v5.Text = React.createElement(
        ReplyComposeBarText,
        {
            layoutOrder = 2,
            userText = v1.replyingToUserText,
            contentText = v1.replyingToUserContent,
        }
    )
    v5.CloseButton = React.createElement(
        Foundation.IconButton,
        {
            isCircular = true,
            LayoutOrder = 3,
            onActivated = v1.onCloseActivated,
            icon = BuilderIcons.Icon.X,
            variant = Foundation.Enums.ButtonVariant.Utility,
            size = Foundation.Enums.InputSize.Medium,
        }
    )

    return createElement(View, v4, v5)
end

return React.memo(ReplyComposeBar)