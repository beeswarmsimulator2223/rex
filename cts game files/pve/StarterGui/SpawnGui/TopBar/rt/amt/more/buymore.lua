-- Script path: game:GetService("StarterGui").SpawnGui.TopBar.rt.amt.more.buymore
-- Decompile time: 1.73 ms

local Players = game:GetService("Players")
game:GetService("ReplicatedStorage")
game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer.PlayerGui
local Parent_2 = script.Parent
local Parent = Parent_2.Parent

Parent_2.MouseButton1Click:Connect(function() -- Line: 11
    game.ReplicatedStorage.respawn_prompt:FireServer()
end)

Parent.MouseEnter:Connect(function() -- Line: 15; upvalues: Parent (val)
    Parent.extra.Visible = true
end)

Parent.MouseLeave:Connect(function() -- Line: 19; upvalues: Parent (val)
    Parent.extra.Visible = false
end)

while task.wait(1) do
    Parent.Text = ("%*  💶"):format((LocalPlayer:GetAttribute("rt")) or 0)
end