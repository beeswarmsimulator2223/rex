-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Flags.FFlagAddTraversalHistoryReactMenuButtons
-- Decompile time: 0.33 ms

local CorePackages = game:GetService("CorePackages")
return require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).Traversal.Flags.FFlagAddTraversalHistory
    and game:DefineFastFlag("AddTraversalHistoryReactMenuButtons", false)