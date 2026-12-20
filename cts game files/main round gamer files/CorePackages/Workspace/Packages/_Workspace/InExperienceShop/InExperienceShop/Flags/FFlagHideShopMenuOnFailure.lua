-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Flags.FFlagHideShopMenuOnFailure
-- Decompile time: 0.35 ms

return require(script.Parent.FFlagEnableShopPrefetch)
    and game:DefineFastFlag("HideShopMenuOnFailure", false)