-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerFeedback
-- Decompile time: 0.41 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local v1 = require(CorePackages.Workspace.Packages.CoreScriptsPlayerFeedback).createApp()
v1.instance.Parent = RobloxGui

return v1