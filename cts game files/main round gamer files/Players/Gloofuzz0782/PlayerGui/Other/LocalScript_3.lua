-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.Other.UnibarLeftFrame.LeftFrame.team.Background.LocalScript
-- Decompile time: 0.57 ms

local GameGui = game.Players.LocalPlayer.PlayerGui:WaitForChild("GameGui")
GameGui:WaitForChild("dailyquest")
game:GetService("UserInputService")

local u23 = GameGui:WaitForChild("teamcf")
script.Parent.MouseButton1Click:Connect(function() -- Line: 8; upvalues: u23 (val)
    u23.Visible = not u23.Visible
end)