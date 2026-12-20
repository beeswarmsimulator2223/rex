-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Flags.FFlagRemoveLeaveShortcutFromLeaveConfirm
-- Decompile time: 0.34 ms

local CorePackages = game:GetService("CorePackages")
return require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableConsoleExpControls
    and game:DefineFastFlag("RemoveLeaveShortcutFromLeaveConfirm", false)