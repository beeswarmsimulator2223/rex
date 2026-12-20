-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagEnableChartsInFlyout
-- Decompile time: 0.90 ms

local FFlagAppIaHomeSubTab = require(script.Parent.FFlagAppIaHomeSubTab)
local v1 = game:DefineFastFlag("ChartsInFlyoutAddSubTabDependency", false)

return game:DefineFastFlag("EnableChartsInFlyout", false) and (not v1 or FFlagAppIaHomeSubTab)