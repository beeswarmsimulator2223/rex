-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.SpawnGui.HelpButton.LocalScript
-- Decompile time: 1.06 ms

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