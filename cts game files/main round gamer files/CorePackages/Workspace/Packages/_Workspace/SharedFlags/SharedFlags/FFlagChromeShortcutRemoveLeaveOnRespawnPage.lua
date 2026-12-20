-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagChromeShortcutRemoveLeaveOnRespawnPage
-- Decompile time: 16.61 ms

local FFlagEnableConsoleExpControls = require(script.Parent:WaitForChild("FFlagEnableConsoleExpControls"))
local v1 = game:DefineFastFlag("ChromeShortcutRemoveLeaveOnRespawnPage", false)

return FFlagEnableConsoleExpControls and v1