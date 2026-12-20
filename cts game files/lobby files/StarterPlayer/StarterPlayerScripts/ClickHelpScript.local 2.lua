-- Script path: game:GetService("StarterPlayer").StarterPlayerScripts["ClickHelpScript.local 2"]
-- Decompile time: 1.83 ms

local HelpGui = game.Players.LocalPlayer.PlayerGui:WaitForChild("HelpGui")
local v1 = game:GetService("UserInputService")

;((((workspace:WaitForChild("helppp")):WaitForChild("LaptopModel")):WaitForChild("ClickPart")):WaitForChild("ClickDetector")).MouseClick:Connect(function()
    -- Line: 15
    -- upvalues: HelpGui (val)
    if _G.GARAGE_TUTORIAL_ACTIVE or _G.showing5 then
        return
    end

    if HelpGui.Enabled == false then
        HelpGui.Enabled = true
        return
    end

    HelpGui.Enabled = false
end)

game.ReplicatedStorage.closeall.Event:Connect(function() -- Line: 29; upvalues: HelpGui (val)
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