-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagChromeShortcutAddRespawnLeaveToIEM
-- Decompile time: 0.55 ms

local FFlagEnableConsoleExpControls = require(script.Parent:WaitForChild("FFlagEnableConsoleExpControls"))
local v1 = game:DefineFastFlag("ChromeShortcutAddRespawnLeaveToIEM", false)

return FFlagEnableConsoleExpControls and v1