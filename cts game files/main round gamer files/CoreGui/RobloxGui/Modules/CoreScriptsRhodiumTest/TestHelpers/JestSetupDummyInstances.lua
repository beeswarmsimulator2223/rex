-- Script path: game:GetService("CoreGui").RobloxGui.Modules.CoreScriptsRhodiumTest.TestHelpers.JestSetupDummyInstances
-- Decompile time: 0.67 ms

local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local RobloxReplicatedStorage = game:GetService("RobloxReplicatedStorage")

if not RobloxGui:FindFirstChild("SendNotificationInfo") then
    local BindableEvent = Instance.new("BindableEvent")
    BindableEvent.Name = "SendNotificationInfo"
    BindableEvent.Parent = RobloxGui
end

if not RobloxGui:FindFirstChild("Sounds") then
    local Folder = Instance.new("Folder")
    Folder.Name = "Sounds"
    Folder.Parent = RobloxGui
end

if not RobloxReplicatedStorage:FindFirstChild("NewPlayerGroupDetails") then
    local RemoteEvent = Instance.new("RemoteEvent")
    RemoteEvent.Name = "NewPlayerGroupDetails"
    RemoteEvent.Parent = RobloxReplicatedStorage
end

if not RobloxReplicatedStorage:FindFirstChild("UpdatePlayerBlockList") then
    local RemoteEvent_2 = Instance.new("RemoteEvent")
    RemoteEvent_2.Name = "UpdatePlayerBlockList"
    RemoteEvent_2.Parent = RobloxReplicatedStorage
end

if not RobloxReplicatedStorage:FindFirstChild("NewPlayerCanManageDetails") then
    local RemoteEvent_3 = Instance.new("RemoteEvent")
    RemoteEvent_3.Name = "NewPlayerCanManageDetails"
    RemoteEvent_3.Parent = RobloxReplicatedStorage
end