-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.Other.UnibarLeftFrame.LeftFrame.help.Background.LocalScript
-- Decompile time: 0.85 ms

local HelpGui = game.Players.LocalPlayer.PlayerGui:WaitForChild("HelpGui")
local v1 = game:GetService("UserInputService")

script.Parent.MouseButton1Click:Connect(function() -- Line: 15; upvalues: HelpGui (val)
    if HelpGui.Enabled == false then
        HelpGui.Enabled = true
        return
    end

    HelpGui.Enabled = false
end)

v1.InputBegan:Connect(function(a1, a2) -- Line: 5; upvalues: HelpGui (val)
    if not a2 and a1.KeyCode == Enum.KeyCode.F1 then
        if HelpGui.Enabled == false then
            HelpGui.Enabled = true
            return
        end

        HelpGui.Enabled = false
    end
end)