-- Script path: game:GetService("StarterGui").Other.UnibarLeftFrame.LeftFrame.dq.Background.LocalScript
-- Decompile time: 1.03 ms

local GameGui = game.Players.LocalPlayer.PlayerGui:WaitForChild("GameGui")
local u12 = GameGui:WaitForChild("dailyquest")
local leaderboard = GameGui:WaitForChild("leaderboard")

script.Parent.MouseButton1Click:Connect(function() -- Line: 6; upvalues: leaderboard (val), u12 (val)
    if leaderboard.Visible then
        return
    end

    u12.Visible = not u12.Visible
    script.Parent.focus.Visible = false
end)