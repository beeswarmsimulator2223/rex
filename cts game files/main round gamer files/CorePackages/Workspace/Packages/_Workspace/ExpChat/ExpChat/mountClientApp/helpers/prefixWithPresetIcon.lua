-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.mountClientApp.helpers.prefixWithPresetIcon
-- Decompile time: 1.81 ms

local TextChatService = game:GetService("TextChatService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local ExpChatShared = require(Parent.ExpChatShared)
local Config = require(ExpChat.Config)
local getPresetIconRichText = ExpChatShared.getPresetIconRichText

local function getChatWindowTextSize() -- Line: 11; upvalues: TextChatService (val), Config (val)
    local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")

    if ChatWindowConfiguration then
        return ChatWindowConfiguration.TextSize
    end

    return Config.ChatWindowTextSize
end

return function(a1, a2)
    -- Line: 16
    -- upvalues: getPresetIconRichText (val), TextChatService (val), Config (val)
    -- types: a1: string, a2: number?
    local TextSize = a2

    if not TextSize then
        local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")
        TextSize = if not ChatWindowConfiguration then
            Config.ChatWindowTextSize
        else
            ChatWindowConfiguration.TextSize
    end

    return (("%* %*"):format(getPresetIconRichText(TextSize), a1))
end