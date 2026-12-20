-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Pagination.paginationUtils
-- Decompile time: 1.70 ms

local Foundation = script:FindFirstAncestor("Foundation")
local PaginationSize = require(Foundation.Enums.PaginationSize)

require(Foundation.Providers.Style.Tokens)

local u14 = {
    [PaginationSize.Small] = "row align-x-center align-y-center radius-circle size-600-600",
    [PaginationSize.Medium] = "row align-x-center align-y-center radius-circle size-800-800",
}
local u19 = {
    [PaginationSize.Small] = "text-label-small",
    [PaginationSize.Medium] = "text-label-medium",
}

return {
    getCircularSlotTag = function(a1) -- Line: 21; upvalues: u14 (val)
        return u14[a1]
    end,
    getPageLabelTag = function(a1) -- Line: 25; upvalues: u19 (val)
        return (("auto-xy %* content-default text-align-x-center text-align-y-center"):format(u19[a1]))
    end,
    getPageLabelTextTag = function(a1) -- Line: 29; upvalues: u19 (val)
        return (("auto-xy %* text-align-x-center text-align-y-center"):format(u19[a1]))
    end,
    getSlotCursor = function(a1) -- Line: 37
        local v1 = math.floor(a1.Stroke.Thicker)
        return {
            radius = UDim.new(0, a1.Radius.Circle),
            offset = a1.Size.Size_150,
            borderWidth = v1,
        }
    end,
    needsWidePageSlot = function(a1) -- Line: 33; types: a1: number
        return a1 > 999
    end,
}