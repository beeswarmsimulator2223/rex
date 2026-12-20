-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AvatarGeneration.SelfieQr
-- Decompile time: 0.71 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local v1 = require(CorePackages.Workspace.Packages.SelfieQr).SelfieQRFactory.createFactory()

v1.mountCoreUI(RobloxGui)

return v1