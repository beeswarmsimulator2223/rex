-- Script path: game:GetService("StarterGui").GameGui.LeaderboardButton.LocalScript
-- Decompile time: 2.12 ms

local UserInputService = game:GetService("UserInputService")
local Parent = script.Parent

local function updateSelectable() -- Line: 4; upvalues: UserInputService (val), Parent (val)
    Parent.Selectable = not (#UserInputService:GetConnectedGamepads() > 0)
end

UserInputService.GamepadConnected:Connect(function() -- Line: 9; upvalues: UserInputService (val), Parent (val)
    Parent.Selectable = not (#UserInputService:GetConnectedGamepads() > 0)
end)

UserInputService.GamepadDisconnected:Connect(function() -- Line: 13; upvalues: UserInputService (val), Parent (val)
    Parent.Selectable = not (#UserInputService:GetConnectedGamepads() > 0)
end)

Parent.Selectable = not (#UserInputService:GetConnectedGamepads() > 0)