-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagPurchasePromptCartPricingSkipLimitedCollectibles
-- Decompile time: 1.03 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceFlags")).Parent
local FFlagMarketplaceOffersOptOutRoot = (require(Parent.SharedFlags)).FFlagMarketplaceOffersOptOutRoot

return game:DefineFastFlag("PurchasePromptCartPricingSkipLimitedCollectibles2", false)
    and FFlagMarketplaceOffersOptOutRoot