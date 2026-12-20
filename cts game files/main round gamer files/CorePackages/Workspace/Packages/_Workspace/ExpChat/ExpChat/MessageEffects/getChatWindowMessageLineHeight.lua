-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.MessageEffects.getChatWindowMessageLineHeight
-- Decompile time: 1.29 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local MessageEffect = require(script.Parent.MessageEffect)
local FIntExpChatMessageEffectChatWindowEnlargeTextSize = require(ExpChat.Flags.FIntExpChatMessageEffectChatWindowEnlargeTextSize)

return function(a1, a2, a3)
    -- Line: 8
    -- upvalues: MessageEffect (val), FIntExpChatMessageEffectChatWindowEnlargeTextSize (val)
    -- types: a1: table?, a2: number, a3: number
    if a1 and table.find(a1, MessageEffect.ChatWindowEnlarge) then
        return (math.clamp(FIntExpChatMessageEffectChatWindowEnlargeTextSize / math.min(a2, a3), 1, 3))
    end

    return 1
end