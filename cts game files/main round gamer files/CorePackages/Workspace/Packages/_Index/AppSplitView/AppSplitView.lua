-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppSplitView.AppSplitView
-- Decompile time: 0.37 ms

local SplitView = require(script.Components.SplitView)
local Enums = require(script.Common.Enums)

return {
    SplitView = SplitView,
    PaneResizer = require(script.Components.PaneResizer),
    useSplitViewResize = require(script.Hooks.useSplitViewResize),
    Enums = Enums,
    ["jest.config"] = script["jest.config"],
}