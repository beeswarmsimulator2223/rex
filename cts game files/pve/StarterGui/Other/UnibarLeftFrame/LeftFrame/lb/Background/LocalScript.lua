-- Script path: game:GetService("StarterGui").Other.UnibarLeftFrame.LeftFrame.lb.Background.LocalScript
-- Decompile time: 1.35 ms

local u12 = game.Players.LocalPlayer.PlayerGui:WaitForChild("GameGui"):WaitForChild("leaderboard")
script.Parent.MouseButton1Click:Connect(function() -- Line: 6; upvalues: u12 (val)
    if not _G.toggleleaderboard then
        u12.Visible = not u12.Visible
    else
        _G.toggleleaderboard()
    end

    if script.Parent:FindFirstChild("focus") then
        script.Parent.focus.Visible = false
    end
end)