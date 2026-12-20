-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceFlags.AvatarExperienceFlags.FFlagAXPassScreenSizeToWidgetApi
-- Decompile time: 1.55 ms

local FFlagAXRootRFYMigration = require(script.Parent.FFlagAXRootRFYMigration)
local FFlagAXUnifiedMarketplaceResultsFetcher = require(script.Parent.FFlagAXUnifiedMarketplaceResultsFetcher)
local FFlagAXResetFetchMarketplaceLogic = require(script.Parent.FFlagAXResetFetchMarketplaceLogic)

return FFlagAXRootRFYMigration
    and FFlagAXUnifiedMarketplaceResultsFetcher
        and FFlagAXResetFetchMarketplaceLogic and game:DefineFastFlag("AXPassScreenSizeToWidgetApi5", false)