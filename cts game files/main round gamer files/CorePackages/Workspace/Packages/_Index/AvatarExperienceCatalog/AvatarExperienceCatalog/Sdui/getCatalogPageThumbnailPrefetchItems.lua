-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Sdui.getCatalogPageThumbnailPrefetchItems
-- Decompile time: 1.92 ms

local AvatarExperienceCatalog = script:FindFirstAncestor("AvatarExperienceCatalog")
local buildOrderedWidgetsFromCatalogPage = require(AvatarExperienceCatalog.Sdui.buildOrderedWidgetsFromCatalogPage)
local collectDedupedHydrationContent = require(AvatarExperienceCatalog.Sdui.Utils.collectDedupedHydrationContent)
local getCatalogConfigKey = require(AvatarExperienceCatalog.Sdui.Utils.getCatalogConfigKey)
local getCatalogPageIdentifier = require(AvatarExperienceCatalog.Sdui.Utils.getCatalogPageIdentifier)
local GetAXMarketplaceWidgetStore = require(AvatarExperienceCatalog.Stores.GetAXMarketplaceWidgetStore)

require(AvatarExperienceCatalog.Components.ResultsList.WidgetListInfoViewModel)

return function(a1, a2, a3)
    -- Line: 22
    -- upvalues: GetAXMarketplaceWidgetStore (val), buildOrderedWidgetsFromCatalogPage (val), getCatalogConfigKey (val)
    -- upvalues: getCatalogPageIdentifier (val), collectDedupedHydrationContent (val)
    -- types: a1: string, a2: number, a3: number
    local v1 = {}
    local v2 = 0

    for i, j in (buildOrderedWidgetsFromCatalogPage(getCatalogConfigKey(a1, (GetAXMarketplaceWidgetStore(false).getDebouncedScreenSize(false))), getCatalogPageIdentifier(a1))) do
        if a2 <= v2 then
            break
        end

        if #j.content ~= 0 then
            collectDedupedHydrationContent(
                j.content,
                v1,
                {},
                a3
            )

            v2 = v2 + 1
        end
    end

    return v1
end