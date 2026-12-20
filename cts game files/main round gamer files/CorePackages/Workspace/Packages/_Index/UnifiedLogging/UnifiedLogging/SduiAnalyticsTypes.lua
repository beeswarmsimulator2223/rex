-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UnifiedLogging.UnifiedLogging.SduiAnalyticsTypes
-- Decompile time: 0.99 ms

local Parent = (script:FindFirstAncestor("UnifiedLogging")).Parent
local t = require(Parent.t)

return {
    CollectionAnalyticsDataInterface = {
        collectionId = t.union(t.number, t.string),
        contentType = t.string,
        itemsPerRow = t.number,
        collectionPosition = t.number,
        startRowNumber = t.optional(t.number),
        totalNumberOfItems = t.number,
        refId = t.optional(t.string),
    },
    ItemAnalyticsDataInterface = {
        id = t.union(t.number, t.string),
        itemPosition = t.optional(t.number),
    },
}