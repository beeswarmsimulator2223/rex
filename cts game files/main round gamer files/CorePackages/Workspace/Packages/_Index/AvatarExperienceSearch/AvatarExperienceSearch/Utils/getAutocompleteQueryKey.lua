-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Utils.getAutocompleteQueryKey
-- Decompile time: 0.30 ms

local MarketplaceQueryNormalizer = require(script.Parent.MarketplaceQueryNormalizer)
return function(a1) -- Line: 12; upvalues: MarketplaceQueryNormalizer (val); types: a1: string
    return MarketplaceQueryNormalizer.canonicalizeMarketplaceQuery((a1:gsub("￼", "")))
end