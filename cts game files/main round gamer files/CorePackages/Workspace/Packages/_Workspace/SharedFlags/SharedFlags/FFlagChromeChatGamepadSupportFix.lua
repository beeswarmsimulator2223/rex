-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagChromeChatGamepadSupportFix
-- Decompile time: 0.65 ms

local FFlagEnableConsoleExpControls = require(script.Parent:WaitForChild("FFlagEnableConsoleExpControls"))
local v1 = game:DefineFastFlag("ChromeChatGamepadSupportFix", false)

return FFlagEnableConsoleExpControls and v1