-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagPurchasePromptCartPricingRequireOffer
-- Decompile time: 1.23 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceFlags")).Parent
local FFlagMarketplaceOffersOptOutRoot = (require(Parent.SharedFlags)).FFlagMarketplaceOffersOptOutRoot

return game:DefineFastFlag("PurchasePromptCartPricingRequireOffer2", false) and FFlagMarketplaceOffersOptOutRoot