-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.TextChannelWindowExpressionTray.sendMessageDraft
-- Decompile time: 2.29 ms

local TextChannelWindow = script:FindFirstAncestor("TextChannelWindow")
local Parent = TextChannelWindow.Parent
local MessageDraftModel = require(Parent.ChatUIPrimitives.MessageDraftModel)

require(Parent.ChatUIPrimitives.MessageComposer)

local Logger = require(TextChannelWindow.Logger)
local sendEmojiExpression = require(script.Parent.sendEmojiExpression)
local sendPresetExpression = require(script.Parent.sendPresetExpression)

return function(a1, a2, a3, a4)
    -- Line: 14
    -- upvalues: MessageDraftModel (val), sendPresetExpression (val), sendEmojiExpression (val), Logger (val)
    -- types: a2: userdata?, a3: boolean, a4: function
    local v1 = MessageDraftModel.toPreset(a1)

    if v1 ~= nil then
        sendPresetExpression(v1.presetId, a2)
        return
    end

    local v2 = MessageDraftModel.toEmoji(a1)

    if v2 ~= nil then
        sendEmojiExpression(v2.unicode, a2, a3)
        return
    end

    local v3 = MessageDraftModel.toPlainText(a1)

    if v3 ~= nil then
        a4(v3)
        return
    end

    Logger:warning("Draft not sent: unsupported content kind")
end