-- Script path: game:GetService("Workspace").Garage.Assets.Structures.changelogs.Board.ClickDetector.changelogs
-- Decompile time: 1.37 ms

local PlayerGui = game:GetService("Players").LocalPlayer.PlayerGui
script.Parent.MouseClick:Connect(function() -- Line: 6; upvalues: PlayerGui (val)
    if _G.testing then
        return
    end

    if PlayerGui:FindFirstChild("changelogs") then
        game.ReplicatedStorage.closeall:Fire(script)
        PlayerGui.changelogs:SetAttribute("tab", "logs")

        PlayerGui.changelogs.Enabled = true
        _G.changelogsopen = true

        if PlayerGui:FindFirstChild("TopBar") then
            PlayerGui.TopBar.Enabled = false
        end
    end
end)

game.ReplicatedStorage.closeall.Event:Connect(function(a1) -- Line: 21; upvalues: PlayerGui (val)
    if a1 ~= script and PlayerGui:FindFirstChild("changelogs") then
        PlayerGui.changelogs.Enabled = false
        _G.changelogsopen = false

        if PlayerGui:FindFirstChild("TopBar") then
            PlayerGui.TopBar.Enabled = true
        end
    end
end)