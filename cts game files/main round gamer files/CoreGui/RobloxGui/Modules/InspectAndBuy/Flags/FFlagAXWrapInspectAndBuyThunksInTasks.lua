-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Flags.FFlagAXWrapInspectAndBuyThunksInTasks
-- Decompile time: 0.47 ms

local CorePackages = game:GetService("CorePackages")
return require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableInspectAndBuyV2RootFlag
    and game:DefineFastFlag("AXWrapInspectAndBuyThunksInTasks", false)