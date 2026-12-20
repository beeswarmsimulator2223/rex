-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagShowUnibarOnVirtualCursor
-- Decompile time: 1.87 ms

local FFlagEnableConsoleExpControls = require(script.Parent:WaitForChild("FFlagEnableConsoleExpControls"))
local v1 = game:DefineFastFlag("ShowUnibarOnVirtualCursor", false)

return FFlagEnableConsoleExpControls and v1