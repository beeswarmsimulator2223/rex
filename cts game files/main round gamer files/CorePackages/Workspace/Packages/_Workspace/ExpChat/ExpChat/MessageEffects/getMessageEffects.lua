-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.MessageEffects.getMessageEffects
-- Decompile time: 0.74 ms

local MessageEffect = require(script.Parent.MessageEffect)
local isSingleSupportedEmoji = require(script.Parent.isSingleSupportedEmoji)

return function(a1) -- Line: 16; upvalues: isSingleSupportedEmoji (val), MessageEffect (val); types: a1: string
    local v1 = {}

    if isSingleSupportedEmoji(a1) then
        table.insert(v1, MessageEffect.BorderlessBubbleChat)
        table.insert(v1, MessageEffect.ChatWindowEnlarge)
    end

    return v1
end