-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.InExpBugReport
-- Decompile time: 1.50 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)
local CoreScriptsRootProvider = (require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon)).CoreScriptsRootProvider
local BugReporterInExpApp = (require(CorePackages.Workspace.Packages.BugReporting)).BugReporterInExpApp
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "InExpBugReport"
ScreenGui.AutoLocalize = false
ScreenGui.DisplayOrder = 7
ScreenGui.IgnoreGuiInset = true
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = CoreGui
local v1 = ReactRoblox.createRoot(ScreenGui)

v1:render(
    (React.createElement(
        CoreScriptsRootProvider,
        nil,
        {BugReporterInExpApp = React.createElement(BugReporterInExpApp)}
    ))
)

return v1