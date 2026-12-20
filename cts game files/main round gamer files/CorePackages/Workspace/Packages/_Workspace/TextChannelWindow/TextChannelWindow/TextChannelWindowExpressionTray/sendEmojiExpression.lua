-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.TextChannelWindowExpressionTray.sendEmojiExpression
-- Decompile time: 1.20 ms

local TextChannelWindow = script:FindFirstAncestor("TextChannelWindow")
local Logger = require(TextChannelWindow.Logger)
local FFlagExpChatTextChannelWindowExpressionTrayEmoji = require(TextChannelWindow.Flags.FFlagExpChatTextChannelWindowExpressionTrayEmoji)
local sendTextToChannel = require(TextChannelWindow.sendTextToChannel)

return function(a1, a2, a3)
    -- Line: 7
    -- upvalues: FFlagExpChatTextChannelWindowExpressionTrayEmoji (val), Logger (val), sendTextToChannel (val)
    -- types: a1: string?, a2: userdata?, a3: boolean
    if FFlagExpChatTextChannelWindowExpressionTrayEmoji and a3 and a1 ~= nil and a1 ~= "" then
        if a2 ~= nil then
            return sendTextToChannel(a2, a1)
        end

        Logger:warning("Emoji not sent: no target channel")

        return false
    end

    return false
end