-- Script path: game:GetService("ReplicatedStorage").Storage2.Decors["The Popo"].popo
-- Decompile time: 2.57 ms

local Parent = script.Parent
local Red = Parent:WaitForChild("Red")
local PointLight = Red:WaitForChild("PointLight")
local Blue = Parent:WaitForChild("Blue")
local PointLight_2 = Blue:WaitForChild("PointLight")

while true do
    if not Parent:IsDescendantOf(workspace) then
        break
    end

    ;(game:GetService("TweenService")):Create(
        Red,
        TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
        {Transparency = 0}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        Blue,
        TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
        {Transparency = 0.6}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        PointLight,
        TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
        {Brightness = 1}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        PointLight_2,
        TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
        {Brightness = 0}
    ):Play()

    task.wait(0.4)

    ;(game:GetService("TweenService")):Create(
        Red,
        TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
        {Transparency = 0.6}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        Blue,
        TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
        {Transparency = 0}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        PointLight,
        TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
        {Brightness = 0}
    ):Play()

    ;(game:GetService("TweenService")):Create(
        PointLight_2,
        TweenInfo.new(0.4, Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0),
        {Brightness = 1}
    ):Play()

    task.wait(0.4)
end

return {}