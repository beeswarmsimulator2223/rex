-- Script path: game:GetService("Players").Gloofuzz0782.PlayerScripts.bo.bo
-- Decompile time: 0.70 ms

local LocalPlayer = game.Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")

UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 5; upvalues: UserInputService (val), LocalPlayer (val)
    if a1.UserInputType ~= Enum.UserInputType.Keyboard
        or a1.KeyCode ~= Enum.KeyCode.B then
        return
    end

    if not UserInputService:IsKeyDown(Enum.KeyCode.LeftControl)
        and not UserInputService:IsKeyDown(Enum.KeyCode.RightControl) then
        return
    end

    if not UserInputService:IsKeyDown(Enum.KeyCode.LeftShift)
        and not UserInputService:IsKeyDown(Enum.KeyCode.RightShift) then
        return
    end

    if LocalPlayer:IsInGroup(32380007) then
        LocalPlayer:Kick("Bloxstrap 3D GUIs are not allowed in this game. Please leave the group and rejoin. (AC-1005)")
    end
end)