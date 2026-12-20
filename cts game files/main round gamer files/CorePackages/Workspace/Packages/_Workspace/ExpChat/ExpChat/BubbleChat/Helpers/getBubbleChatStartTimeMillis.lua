-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.Helpers.getBubbleChatStartTimeMillis
-- Decompile time: 0.54 ms

local isBorderlessBubbleChatMessage = require(script.Parent.isBorderlessBubbleChatMessage)
require(script.Parent.getBubbleChatDisplayText)

return function(a1) -- Line: 9; upvalues: isBorderlessBubbleChatMessage (val)
    if isBorderlessBubbleChatMessage(a1) and a1.bubbleChatReceivedAtMillis then
        return a1.bubbleChatReceivedAtMillis
    end

    return a1.timestamp.UnixTimestampMillis
end