-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Flags.isExitModalRemoved
-- Decompile time: 0.68 ms

local CorePackages = game:GetService("CorePackages")
local isPioneerLaunch = (require(CorePackages.Workspace.Packages.PioneerUtils)).isPioneerLaunch

return game:DefineFastFlag("RemoveExitModal", false) or isPioneerLaunch()