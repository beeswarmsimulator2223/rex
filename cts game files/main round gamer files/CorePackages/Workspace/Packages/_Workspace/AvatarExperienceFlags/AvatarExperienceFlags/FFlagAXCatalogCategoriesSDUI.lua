-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXCatalogCategoriesSDUI
-- Decompile time: 0.80 ms

local FFlagAXCatalogSupportDisableFilters = require(script.Parent.FFlagAXCatalogSupportDisableFilters)
local FFlagAXMigrateCategoryTooltip = require(script.Parent.FFlagAXMigrateCategoryTooltip)
local FFlagAXUnifiedMarketplaceResultsFetcher = require(script.Parent.FFlagAXUnifiedMarketplaceResultsFetcher)

return FFlagAXCatalogSupportDisableFilters
    and FFlagAXMigrateCategoryTooltip
        and FFlagAXUnifiedMarketplaceResultsFetcher and game:DefineFastFlag("AXCatalogCategoriesSDUI14", false)