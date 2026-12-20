-- Script path: game:GetService("Workspace").Garage.Assets.Structures.changelogs.Board.ProximityPrompt.changelogsprompt
-- Decompile time: 1.60 ms

local PlayerGui = (game:GetService("Players")).LocalPlayer.PlayerGui
script.Parent.Triggered:Connect(function() -- Line: 6; upvalues: PlayerGui (val)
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

        script.Parent.Enabled = false
    end
end)

while task.wait(1) do
    if not _G.LAST_INPUT then
        if not _G.changelogsopen then
            script.Parent.Enabled = true
        end
    elseif _G.LAST_INPUT ~= Enum.UserInputType.Touch then
        script.Parent.Enabled = false
    elseif not _G.changelogsopen then
        script.Parent.Enabled = true
    end
end