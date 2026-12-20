-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.TestHelpers.JestSetupDummyInstances
-- Decompile time: 0.48 ms

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")

if not RobloxGui:FindFirstChild("Sounds") then
    local Folder = Instance.new("Folder")
    Folder.Name = "Sounds"
    Folder.Parent = RobloxGui
end