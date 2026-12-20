-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Flags.FFlagAddTopBarScrim
-- Decompile time: 0.67 ms

local CorePackages = game:GetService("CorePackages")
local FFlagEnableConsoleExpControls = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagEnableConsoleExpControls
local v1 = game:DefineFastFlag("AddTopBarScrim", false)

return FFlagEnableConsoleExpControls and v1