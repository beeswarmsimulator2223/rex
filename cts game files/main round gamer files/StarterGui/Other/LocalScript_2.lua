-- Script path: game:GetService("StarterGui").Other.UnibarLeftFrame.LeftFrame.dq.Background.LocalScript
-- Decompile time: 1.59 ms

local u12 = game.Players.LocalPlayer.PlayerGui:WaitForChild("GameGui"):WaitForChild("dailyquest")
game:GetService("UserInputService")

local function guihandler(a1, a2) -- Line: 6; upvalues: u12 (val)
    if not a2 and a1.KeyCode == Enum.KeyCode.F1 then
        u12.Visible = not u12.Visible
    end
end

script.Parent.MouseButton1Click:Connect(function() -- Line: 12; upvalues: u12 (val)
    u12.Visible = not u12.Visible
    script.Parent.focus.Visible = false
end)