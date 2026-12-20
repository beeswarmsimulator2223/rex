-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Flags.FFlagProfileInspectAndBuyKeepUpsellDialogOpen
-- Decompile time: 1.00 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
return game:DefineFastFlag("ProfileInspectAndBuyKeepUpsellDialogOpen", false)
    and require(ProfilePlatform.Flags.FFlagProfileInspectAndBuyRefreshBalanceAfterPurchase)