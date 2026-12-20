-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.MessageEffects.applyChatWindowMessageEffects
-- Decompile time: 0.83 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local MessageEffect = require(script.Parent.MessageEffect)
local FIntExpChatMessageEffectChatWindowEnlargeTextSize = require(ExpChat.Flags.FIntExpChatMessageEffectChatWindowEnlargeTextSize)

return function(a1, a2)
    -- Line: 16
    -- upvalues: MessageEffect (val), FIntExpChatMessageEffectChatWindowEnlargeTextSize (val)
    -- types: a1: string, a2: table?
    if a2 and table.find(a2, MessageEffect.ChatWindowEnlarge) then
        return (("<font size='%*'>%*</font>"):format(FIntExpChatMessageEffectChatWindowEnlargeTextSize, a1))
    end

    return a1
end