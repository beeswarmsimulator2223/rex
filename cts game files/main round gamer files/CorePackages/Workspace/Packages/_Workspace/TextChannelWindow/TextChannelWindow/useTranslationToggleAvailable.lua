-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.TextChannelWindow.TextChannelWindow.useTranslationToggleAvailable
-- Decompile time: 5.08 ms

local TextChatService = game:GetService("TextChatService")
local Parent = script.Parent.Parent
local React = require(Parent.React)
local useEventConnection = require(Parent.ReactUtils).useEventConnection
local GameSettings = if not require(Parent.SharedFlags).FFlagChatTranslationReadsUserGameSettings then
    TextChatService
else
    UserSettings().GameSettings

local function readAvailable() -- Line: 18; upvalues: GameSettings (val)
    return GameSettings.ChatTranslationEnabled and GameSettings.ChatTranslationToggleEnabled
end

return function()
    -- Line: 22
    -- upvalues: React (val), readAvailable (val), useEventConnection (val), GameSettings (val)
    local v1, u4 = React.useState(readAvailable)
    useEventConnection(
        GameSettings.Changed,
        function(a1) -- Line: 25; upvalues: u4 (val), GameSettings (upval); types: a1: string
            if a1 == "ChatTranslationEnabled" or a1 == "ChatTranslationToggleEnabled" then
                u4(GameSettings.ChatTranslationEnabled and GameSettings.ChatTranslationToggleEnabled)
            end
        end
    )

    return v1
end