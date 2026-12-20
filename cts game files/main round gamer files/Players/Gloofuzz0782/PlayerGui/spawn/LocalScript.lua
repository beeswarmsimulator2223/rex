-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.spawn.top.left.help.LocalScript
-- Decompile time: 0.39 ms

local HelpGui = game.Players.LocalPlayer.PlayerGui:WaitForChild("HelpGui")
script.Parent.MouseButton1Click:Connect(function() -- Line: 5; upvalues: HelpGui (val)
    HelpGui.Enabled = not HelpGui.Enabled
end)