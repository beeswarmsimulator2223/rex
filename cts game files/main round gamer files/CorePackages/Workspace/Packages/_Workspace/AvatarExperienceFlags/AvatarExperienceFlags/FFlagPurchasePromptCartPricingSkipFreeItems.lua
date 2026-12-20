-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagPurchasePromptCartPricingSkipFreeItems
-- Decompile time: 0.85 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceFlags")).Parent
local FFlagMarketplaceOffersOptOutRoot = (require(Parent.SharedFlags)).FFlagMarketplaceOffersOptOutRoot

return game:DefineFastFlag("PurchasePromptCartPricingSkipFreeItems2", false)
    and FFlagMarketplaceOffersOptOutRoot