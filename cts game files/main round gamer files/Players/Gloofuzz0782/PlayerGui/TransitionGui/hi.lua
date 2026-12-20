-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.TransitionGui.Frame.ImageLabel.hi
-- Decompile time: 0.88 ms

local TweenService = game:GetService("TweenService")
local v1 = TweenInfo.new(0.5, Enum.EasingStyle.Circular, Enum.EasingDirection.In, (1 / 0), true)
local ImageTransparency = script.Parent.ImageTransparency

TweenService:Create(
    script.Parent,
    v1,
    {ImageTransparency = ImageTransparency + 0.4}
):Play()