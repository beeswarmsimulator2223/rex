-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagUnifiedPurchaseOptimizeTTIMarketplaceIntegration
-- Decompile time: 0.81 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceFlags")).Parent
local FFlagUnifiedPurchaseOptimizeTTIMarketplace = (require(Parent.SharedFlags)).FFlagUnifiedPurchaseOptimizeTTIMarketplace

return game:DefineFastFlag("UnifiedPurchaseOptimizeTTIMarketplaceIntegration", false)
    and FFlagUnifiedPurchaseOptimizeTTIMarketplace