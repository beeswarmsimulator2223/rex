-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.MarketplaceCatalogSort.MarketplaceCatalogSortStoreTypes
-- Decompile time: 1.81 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local t = require(Parent.t)

require(Parent.Signals)

local FFlagAXSduiSeeAllResponsiveColumns = (require(Parent.SharedFlags)).FFlagAXSduiSeeAllResponsiveColumns
require(DataHydration.DataHydrationTypes)

return {
    marketplaceCatalogSortResponseItemValidator = t.interface({
        id = t.string,
        type = t.string,
        hydrationPriority = t.number,
        hydrationCount = t.number,
        content = t.table,
        previewColumns = t.optional(t.number),
        previewColumnsByScreenSize = if not FFlagAXSduiSeeAllResponsiveColumns then
            nil
        else
            t.optional(t.map(t.string, t.number)),
        title = t.optional(t.string),
        description = t.optional(t.string),
        cardStyle = t.optional(t.table),
        cardFooters = t.optional(t.table),
        tagId = t.optional(t.string),
    }),
}