-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Pagination.paginationSlotsUtils
-- Decompile time: 3.68 ms

local Foundation = script:FindFirstAncestor("Foundation")
local PaginationDirection = require(Foundation.Enums.PaginationDirection)
local u9 = {
    [PaginationDirection.First] = "first",
    [PaginationDirection.Backward] = "back",
    [PaginationDirection.Forward] = "forward",
    [PaginationDirection.Last] = "last",
}

return {
    NAV_SLOT_IDS = u9,
    getPageSlotId = function(a1) -- Line: 71; types: a1: number
        return (("page-%*"):format(a1))
    end,
    getPaginationSelectableSlotOrder = function(a1) -- Line: 76; upvalues: u9 (val), PaginationDirection (val); types: a1: table
        local v1 = {}

        if a1.hasFirstLastButtons and not a1.isFirstDisabled then
            table.insert(v1, u9[PaginationDirection.First])
        end

        if not a1.isBackDisabled then
            table.insert(v1, u9[PaginationDirection.Backward])
        end

        if a1.pageSlots then
            for i, j in a1.pageSlots do
                if j ~= "ellipsis" and j ~= a1.currentPage then
                    table.insert(v1, (("page-%*"):format(j)))
                end
            end
        end

        if not a1.isForwardDisabled then
            table.insert(v1, u9[PaginationDirection.Forward])
        end

        if a1.hasFirstLastButtons and not a1.isLastDisabled then
            table.insert(v1, u9[PaginationDirection.Last])
        end

        return v1
    end,
    getVisiblePageSlots = function(a1, a2) -- Line: 30; types: a1: number, a2: number
        local v1

        if a2 <= 7 then
            v1 = {}

            for k = 1, a2 do
                table.insert(v1, k)
            end

            return v1
        end

        v1 = {}

        if a1 <= 4 then
            table.insert(v1, 1)
            table.insert(v1, 2)
            table.insert(v1, 3)
            table.insert(v1, 4)
            table.insert(v1, 5)
            table.insert(v1, "ellipsis")
            table.insert(v1, a2)

            return v1
        end

        if a2 - 4 + 1 <= a1 then
            table.insert(v1, 1)
            table.insert(v1, "ellipsis")

            for j = a2 - 4, a2 do
                table.insert(v1, j)
            end

            return v1
        end

        table.insert(v1, 1)
        table.insert(v1, "ellipsis")

        local v2 = a1 - 1
        local v3 = a1 + 1

        for i = v2, v3 do
            table.insert(v1, i)
        end

        table.insert(v1, "ellipsis")
        table.insert(v1, a2)

        return v1
    end,
}