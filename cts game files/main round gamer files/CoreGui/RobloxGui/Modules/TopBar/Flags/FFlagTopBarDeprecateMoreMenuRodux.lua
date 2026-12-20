-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Flags.FFlagTopBarDeprecateMoreMenuRodux
-- Decompile time: 0.87 ms

local CorePackages = game:GetService("CorePackages")
local FFlagEnableConsoleExpControls = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagEnableConsoleExpControls
local Enabled = (require(CorePackages.Workspace.Packages.Chrome)).Enabled

return game:DefineFastFlag("TopBarDeprecateMoreMenuRodux2", false)
    and FFlagEnableConsoleExpControls and Enabled()