-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.Helpers.getBubbleChatDisplayText
-- Decompile time: 1.01 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local getMessageText = require(ExpChat.ChatWindow.Helpers.getMessageText)
local getFFlagChatTranslationUIEnabledBubbleChat = require(ExpChat.Flags.getFFlagChatTranslationUIEnabledBubbleChat)
local applyBubbleChatMessagePropertiesText = require(script.Parent.applyBubbleChatMessagePropertiesText)

return function(a1)
    -- Line: 20
    -- upvalues: applyBubbleChatMessagePropertiesText (val), getFFlagChatTranslationUIEnabledBubbleChat (val)
    -- upvalues: getMessageText (val)
    -- types: a1: table
    local v1, v2 = applyBubbleChatMessagePropertiesText(a1.text, a1.translation, a1.bubbleChatMessageProperties)
    return getMessageText(getFFlagChatTranslationUIEnabledBubbleChat() and a1.useTranslation, v2, v1)
end