-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.TextChannelWindowExpressionTray.sendPresetExpression
-- Decompile time: 1.13 ms

local TextChannelWindow = script:FindFirstAncestor("TextChannelWindow")
local Logger = require(TextChannelWindow.Logger)
local sendPreset = require(script.Parent.sendPreset)

return function(a1, a2) -- Line: 5; upvalues: sendPreset (val), Logger (val); types: a1: string, a2: userdata?
    local v1 = sendPreset(a1, a2)

    if v1 == "Sent" then
        return true
    end

    if v1 == "NoChannel" then
        Logger:warning("Preset not sent: no reachable channel")
    elseif v1 == "DirectChat" then
        Logger:warning("Preset not sent: direct chats do not support Quick Words")
    end

    return false
end