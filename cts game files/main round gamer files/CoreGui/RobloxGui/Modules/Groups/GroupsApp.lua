-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Groups.GroupsApp
-- Decompile time: 0.65 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local v1 = require(CorePackages.Workspace.Packages.Groups).GroupsInExperienceApp.createApp()

v1.mountCoreUI(RobloxGui)

return v1