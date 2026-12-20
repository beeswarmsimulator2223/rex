-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FocusNavigationUtils.FocusNavigationUtils.FocusNavigationDefaultEventMap
-- Decompile time: 0.71 ms

local FocusNavigationEventNameEnum = require(script.Parent.FocusNavigationEventNameEnum)
local v1 = {}
v1[Enum.KeyCode.ButtonB] = FocusNavigationEventNameEnum.NavigateBack
v1[Enum.KeyCode.Escape] = FocusNavigationEventNameEnum.NavigateBack
v1[Enum.KeyCode.ButtonY] = FocusNavigationEventNameEnum.Search
v1[Enum.KeyCode.Slash] = FocusNavigationEventNameEnum.Search
v1[Enum.KeyCode.PageUp] = FocusNavigationEventNameEnum.ScrollUp
v1[Enum.KeyCode.LeftBracket] = FocusNavigationEventNameEnum.ScrollUp
v1[Enum.KeyCode.PageDown] = FocusNavigationEventNameEnum.ScrollDown
v1[Enum.KeyCode.RightBracket] = FocusNavigationEventNameEnum.ScrollDown

return v1