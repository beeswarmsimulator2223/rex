-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.Helpers.isBorderlessBubbleChatMessage
-- Decompile time: 0.82 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local MessageEffect = require(ExpChat.MessageEffects.MessageEffect)
local getMessageEffects = require(ExpChat.MessageEffects.getMessageEffects)
local getBubbleChatDisplayText = require(script.Parent.getBubbleChatDisplayText)

return function(a1) -- Line: 7; upvalues: getMessageEffects (val), getBubbleChatDisplayText (val), MessageEffect (val)
    return table.find(getMessageEffects((getBubbleChatDisplayText(a1))), MessageEffect.BorderlessBubbleChat)
        ~= nil
end