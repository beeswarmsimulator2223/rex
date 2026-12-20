-- Script path: game:GetService("Workspace").Interactive.Badge.spin
-- Decompile time: 0.51 ms

local Parent = script.Parent

while task.wait() do
    Parent.CFrame = Parent.CFrame * CFrame.Angles(0, 0.007853981633974483, 0)
end