-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.useIsLocalUserUnder13
-- Decompile time: 0.77 ms

local Players = game:GetService("Players")
return function() -- Line: 15; upvalues: Players (val)
    local LocalPlayer = Players.LocalPlayer

    if LocalPlayer == nil then
        return false
    end

    return LocalPlayer:GetUnder13() == true
end