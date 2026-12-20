-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.getNewGameChatDraftKey
-- Decompile time: 1.07 ms

local Players = game:GetService("Players")
return function(a1) -- Line: 6; upvalues: Players (val); types: a1: userdata?
    local LocalPlayer = a1 or Players.LocalPlayer

    if LocalPlayer ~= nil and not (LocalPlayer.UserId <= 0) then
        return "newGame:" .. tostring(LocalPlayer.UserId)
    end

    return nil
end