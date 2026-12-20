-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.MessageEffects.getChatWindowPrefixOffset
-- Decompile time: 1.40 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local MessageEffect = require(script.Parent.MessageEffect)
local FIntExpChatMessageEffectChatWindowEnlargeTextSize = require(ExpChat.Flags.FIntExpChatMessageEffectChatWindowEnlargeTextSize)

return function(a1, a2)
    -- Line: 22
    -- upvalues: MessageEffect (val), FIntExpChatMessageEffectChatWindowEnlargeTextSize (val)
    -- types: a1: table?, a2: number
    if a1 and table.find(a1, MessageEffect.ChatWindowEnlarge) then
        return (math.max(0, (math.round(FIntExpChatMessageEffectChatWindowEnlargeTextSize * 0.44 - a2 / 2))))
    end

    return 0
end