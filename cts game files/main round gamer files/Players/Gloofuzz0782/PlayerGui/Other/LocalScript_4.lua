-- Script path: game:GetService("Players").Gloofuzz0782.PlayerGui.Other.UnibarLeftFrame.LeftFrame.showhide.Background.LocalScript
-- Decompile time: 1.18 ms

local LocalPlayer = game.Players.LocalPlayer
game:GetService("UserInputService")

local Value = script:WaitForChild("list").Value
local u22 = true

repeat
    task.wait()
until _G.LAST_INPUT

if _G.LAST_INPUT == Enum.UserInputType.Touch then
    u22 = false
    local ScalingIcon = script.Parent.ScalingIcon
    ScalingIcon.Rotation = if not u22 then 180 else 0
    script.Parent.focus.Visible = true

    for k, v in pairs(Value:GetChildren()) do
        if v:IsA("Frame") and v ~= script.Parent.Parent and v.Name ~= "quickchat" then
            v.Visible = u22
        end
    end
end

script.Parent.MouseButton1Click:Connect(function() -- Line: 26; upvalues: u22 (ref), Value (val)
    u22 = not u22
    script.Parent.focus.Visible = false
    local ScalingIcon = script.Parent.ScalingIcon
    ScalingIcon.Rotation = if not u22 then 180 else 0

    for k, v in pairs(Value:GetChildren()) do
        if v:IsA("Frame") and v ~= script.Parent.Parent and v.Name ~= "quickchat" then
            v.Visible = u22
        end
    end
end)