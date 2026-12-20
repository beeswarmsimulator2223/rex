-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Flags.FFlagAXEnableFetchAvatarPreview
-- Decompile time: 0.32 ms

local CorePackages = game:GetService("CorePackages")
return require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableInspectAndBuyV2RootFlag
    and game:DefineFastFlag("AXEnableFetchAvatarPreview9", false)