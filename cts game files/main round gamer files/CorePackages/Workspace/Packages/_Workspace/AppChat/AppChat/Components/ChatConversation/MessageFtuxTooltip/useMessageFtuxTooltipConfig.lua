-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.MessageFtuxTooltip.useMessageFtuxTooltipConfig
-- Decompile time: 1.13 ms

local UserInputService = game:GetService("UserInputService")
local MessageFtuxTooltipVariant = require(script.Parent.MessageFtuxTooltipVariant)
local u11 = {}

u11[MessageFtuxTooltipVariant.Replies] = function() -- Line: 15; upvalues: UserInputService (val)
    return {
        storageKey = "AppChatEnableRepliesUIFtuxTooltip",
        textKey = if not UserInputService.TouchEnabled then
            "Feature.Chat.Label.HoverToReplyTooltip"
        else
            if UserInputService.MouseEnabled then
                "Feature.Chat.Label.HoverToReplyTooltip"
            else
                "Feature.Chat.Label.SwipeToReplyTooltip",
    }
end

return function(a1) -- Line: 28; upvalues: u11 (val)
    return u11[a1]()
end