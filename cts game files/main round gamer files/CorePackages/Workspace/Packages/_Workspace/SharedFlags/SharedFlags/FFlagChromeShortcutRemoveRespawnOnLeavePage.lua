-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagChromeShortcutRemoveRespawnOnLeavePage
-- Decompile time: 3.75 ms

local FFlagEnableConsoleExpControls = require(script.Parent:WaitForChild("FFlagEnableConsoleExpControls"))
local v1 = game:DefineFastFlag("ChromeShortcutRemoveRespawnOnLeavePage", false)

return FFlagEnableConsoleExpControls and v1