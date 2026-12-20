-- Script path: game:GetService("ReplicatedStorage").Storage2.Decors["Hoot Hoot"].Base.HornHandler
-- Decompile time: 0.68 ms

local UserInputService = game:GetService("UserInputService")
local playsound = script.Parent:WaitForChild("playsound")

UserInputService.InputBegan:Connect(function(a1, a2) -- Line: 5; upvalues: playsound (val)
    if a2 then
        return
    end

    if a1.KeyCode == Enum.KeyCode.H then
        playsound:FireServer()
    end
end)