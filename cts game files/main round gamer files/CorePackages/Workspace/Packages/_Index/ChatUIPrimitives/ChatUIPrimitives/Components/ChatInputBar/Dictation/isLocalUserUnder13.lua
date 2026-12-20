-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Components.ChatInputBar.Dictation.isLocalUserUnder13
-- Decompile time: 0.33 ms

local Players = game:GetService("Players")
return function() -- Line: 4; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer
    local Under13 = false

    if LocalPlayer ~= nil then
        Under13 = LocalPlayer:GetUnder13()
    end

    return Under13
end