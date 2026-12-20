-- Script path: game:GetService("CoreGui").RobloxGui.Modules.ExperienceEvents.ExperienceEventsApp
-- Decompile time: 0.66 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local v1 = require(CorePackages.Workspace.Packages.VirtualEvents).EventsInExperienceApp.createApp()

v1.mountCoreUI(RobloxGui)

return v1