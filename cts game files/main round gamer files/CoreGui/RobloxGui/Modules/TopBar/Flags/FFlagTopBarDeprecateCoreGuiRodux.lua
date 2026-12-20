-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Flags.FFlagTopBarDeprecateCoreGuiRodux
-- Decompile time: 1.44 ms

local CorePackages = game:GetService("CorePackages")
local FFlagEnableConsoleExpControls = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagEnableConsoleExpControls
local Enabled = (require(CorePackages.Workspace.Packages.Chrome)).Enabled
local FFlagTopBarSignalizeHealthBar = (require(CorePackages.Workspace.Packages.CoreGuiCommon)).Flags.FFlagTopBarSignalizeHealthBar

return game:DefineFastFlag("TopBarDeprecateCoreGuiRodux2", false)
    and FFlagTopBarSignalizeHealthBar and FFlagEnableConsoleExpControls and Enabled()