-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Flags.FFlagHideShortcutsWhileIemDropdownActive
-- Decompile time: 1.17 ms

local CorePackages = game:GetService("CorePackages")
local FFlagEnableConsoleExpControls = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagEnableConsoleExpControls
local v1 = (require(CorePackages.Workspace.Packages.Chrome)).Enabled()

return FFlagEnableConsoleExpControls and v1