-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.spawn.side.team.right.ready.detail
-- Decompile time: 0.89 ms

local TweenService = game:GetService("TweenService")
local THEME_ALT = game:GetService("ReplicatedStorage"):WaitForChild("THEME_ALT")
local Parent = script.Parent
local u22 = TweenInfo.new(0.025, Enum.EasingStyle.Linear, Enum.EasingDirection.In, 1, true)

if not _G.uic then
    _G.uic = {}
end

local v1 = Parent.MouseEnter:Connect(function()
    -- Line: 14
    -- upvalues: TweenService (val), Parent (val), u22 (val), THEME_ALT (val)
    TweenService:Create(
        Parent,
        u22,
        {BackgroundColor3 = THEME_ALT.Value}
    ):Play()
end)
table.insert(_G.uic, v1)