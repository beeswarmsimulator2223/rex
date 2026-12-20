-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.TestHelpers.JestSetupDummyInstances
-- Decompile time: 0.51 ms

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")

if not RobloxGui:FindFirstChild("SendNotificationInfo") then
    local BindableEvent = Instance.new("BindableEvent")
    BindableEvent.Name = "SendNotificationInfo"
    BindableEvent.Parent = RobloxGui
end