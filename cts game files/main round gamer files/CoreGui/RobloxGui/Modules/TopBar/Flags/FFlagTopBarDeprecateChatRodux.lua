-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Flags.FFlagTopBarDeprecateChatRodux
-- Decompile time: 0.73 ms

local CorePackages = game:GetService("CorePackages")
local FFlagEnableConsoleExpControls = (require(CorePackages.Workspace.Packages.SharedFlags)).FFlagEnableConsoleExpControls
local Enabled = (require(CorePackages.Workspace.Packages.Chrome)).Enabled

return game:DefineFastFlag("TopBarDeprecateChatRodux2", false)
    and FFlagEnableConsoleExpControls and Enabled()