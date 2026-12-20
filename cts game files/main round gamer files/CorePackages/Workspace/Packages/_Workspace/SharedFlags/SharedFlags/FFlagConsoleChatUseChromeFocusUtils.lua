-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagConsoleChatUseChromeFocusUtils
-- Decompile time: 1.06 ms

local FFlagEnableConsoleExpControls = require(script.Parent:WaitForChild("FFlagEnableConsoleExpControls"))
local v1 = game:DefineFastFlag("ConsoleChatUseChromeFocusUtils", false)

return FFlagEnableConsoleExpControls and v1