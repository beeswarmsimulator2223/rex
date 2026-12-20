-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.Helpers.getBubbleDurationInMillis
-- Decompile time: 0.90 ms

local isBorderlessBubbleChatMessage = require(script.Parent.isBorderlessBubbleChatMessage)
require(script.Parent.getBubbleChatDisplayText)

return function(a1, a2) -- Line: 7; upvalues: isBorderlessBubbleChatMessage (val); types: a2: number
    if isBorderlessBubbleChatMessage(a1) then
        return 3400
    end

    return a2
end