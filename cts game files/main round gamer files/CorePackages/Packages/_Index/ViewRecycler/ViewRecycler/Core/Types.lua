-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.Types
-- Decompile time: 0.75 ms

local ViewRecycler = script:FindFirstAncestor("ViewRecycler")
require(ViewRecycler.Core.Enums.DataSourceChangeType)

return {
    EMPTY_INDEX_RANGE = table.freeze({firstIndex = 1, lastIndex = 0}),
    INDEX_RANGE_KEYS = table.freeze({"firstIndex", "lastIndex"}),
    ITEM_LAYOUT_KEYS = table.freeze({"startOffset", "length"}),
    SCROLL_STATE_KEYS = table.freeze({"scrollOffset", "viewportLength", "contentLength", "distanceFromEnd", "atStart", "atEnd"}),
    isIndexRangeEmpty = function(a1) -- Line: 84; types: a1: table
        return a1.lastIndex < a1.firstIndex
    end,
    getIndexRangeLength = function(a1) -- Line: 88; types: a1: table
        return (math.max(0, a1.lastIndex - a1.firstIndex + 1))
    end,
}