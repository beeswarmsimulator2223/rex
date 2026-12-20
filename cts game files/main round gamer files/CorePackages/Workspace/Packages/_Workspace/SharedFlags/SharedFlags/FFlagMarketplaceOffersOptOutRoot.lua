-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SharedFlags.SharedFlags.FFlagMarketplaceOffersOptOutRoot
-- Decompile time: 1.32 ms

local FFlagMarketplaceOffersOptOutRootLowSpender = require(script.Parent.FFlagMarketplaceOffersOptOutRootLowSpender)
local FFlagMarketplaceOffersOptOutRootNoSpender = require(script.Parent.FFlagMarketplaceOffersOptOutRootNoSpender)
local FFlagMarketplaceOffersOptOutRootRandom = require(script.Parent.FFlagMarketplaceOffersOptOutRootRandom)

return FFlagMarketplaceOffersOptOutRootLowSpender
    or FFlagMarketplaceOffersOptOutRootNoSpender or FFlagMarketplaceOffersOptOutRootRandom