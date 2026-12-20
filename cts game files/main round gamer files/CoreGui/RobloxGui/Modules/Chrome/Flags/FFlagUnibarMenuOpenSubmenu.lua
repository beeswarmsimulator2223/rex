-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Flags.FFlagUnibarMenuOpenSubmenu
-- Decompile time: 0.58 ms

local CorePackages = game:GetService("CorePackages")
local FFlagEnableConsoleExpControls = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagEnableConsoleExpControls
local v1 = game:DefineFastFlag("UnibarMenuOpenSubmenu", false)

return FFlagEnableConsoleExpControls and v1