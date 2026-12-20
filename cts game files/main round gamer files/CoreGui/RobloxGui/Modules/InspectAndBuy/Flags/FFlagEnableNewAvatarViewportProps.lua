-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Flags.FFlagEnableNewAvatarViewportProps
-- Decompile time: 0.52 ms

local CorePackages = game:GetService("CorePackages")
return require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableInspectAndBuyV2RootFlag
    and game:DefineFastFlag("EnableNewAvatarViewportProps", false)