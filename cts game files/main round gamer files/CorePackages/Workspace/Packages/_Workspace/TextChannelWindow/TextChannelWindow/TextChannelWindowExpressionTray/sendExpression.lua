-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.TextChannelWindowExpressionTray.sendExpression
-- Decompile time: 0.65 ms

local sendEmojiExpression = require(script.Parent.sendEmojiExpression)
local sendPresetExpression = require(script.Parent.sendPresetExpression)

return function(a1, a2, a3)
    -- Line: 16
    -- upvalues: sendPresetExpression (val), sendEmojiExpression (val)
    -- types: a2: userdata?, a3: boolean
    if a1.kind == "preset" then
        return sendPresetExpression(a1.presetId, a2)
    end

    if a1.kind == "emoji" then
        return sendEmojiExpression(a1.unicode, a2, a3)
    end

    return false
end