-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.Other.UnibarLeftFrame.LeftFrame.vk.Background.vkb
-- Decompile time: 0.50 ms

local u12 = game.Players.LocalPlayer.PlayerGui:WaitForChild("GameGui"):WaitForChild("vkf")
game:GetService("UserInputService")

local function guihandler(a1, a2) -- Line: 6; upvalues: u12 (val)
    u12.Visible = not u12.Visible
end

script.Parent.MouseButton1Click:Connect(function() -- Line: 10; upvalues: u12 (val)
    u12.Visible = not u12.Visible
end)