-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.getCollectionSlotsLayout
-- Decompile time: 3.74 ms

return function(a1, a2) -- Line: 33; types: a1: number, a2: table
    local u5 = math.max(a1, 1)
    local sideMargin = a2.sideMargin
    local columnGap = a2.columnGap

    local function getColumnStep(a1)
        -- Line: 37
        -- upvalues: u5 (val), sideMargin (val), a2 (val), columnGap (val)
        -- types: a1: number
        return (u5 - sideMargin * 2 - a2.carouselPeek
            + (a2.fractionalItemAmount + 1) * columnGap)
            / (a1 + a2.fractionalItemAmount)
    end

    local function getSlotLayout(a1, a2, a3, a4, a5)
        -- Line: 42
        -- upvalues: u5 (val)
        -- types: a1: number, a2: number, a3: number, a4: number, a5: number
        local v1 = math.max(a2 - a1, 1)
        return {
            clipPosition = UDim2.fromScale(a1 / u5, 0),
            clipSize = UDim2.fromScale(v1 / u5, a5),
            position = UDim2.fromScale((a3 - a1) / v1, 0),
            size = UDim2.fromScale(math.max(a4, 0) / v1, a5),
        }
    end

    local leadingColumns = a2.leadingColumns
    local leadingNumColumns = a2.leadingNumColumns
    local v1 = leadingColumns
        * ((u5 - sideMargin * 2 - a2.carouselPeek
            + (a2.fractionalItemAmount + 1) * columnGap)
            / (leadingNumColumns + a2.fractionalItemAmount))
    local trailingColumns = a2.trailingColumns
    local trailingNumColumns = a2.trailingNumColumns
    local v2 = trailingColumns
        * ((u5 - sideMargin * 2 - a2.carouselPeek
            + (a2.fractionalItemAmount + 1) * columnGap)
            / (trailingNumColumns + a2.fractionalItemAmount))
    local v3 = sideMargin + v1
    local v4 = u5 - sideMargin - v2
    local v5 = nil

    if 0 < a2.leadingColumns then
        v5 = getSlotLayout(sideMargin - columnGap / 2, v3 - columnGap / 2, sideMargin, v1 - columnGap, 1)
    end

    local v6 = nil

    if 0 < a2.trailingColumns then
        v6 = getSlotLayout(v4 + columnGap / 2, u5 - sideMargin + columnGap / 2, v4 + columnGap, v2 - columnGap, 1)
    end

    return {
        leading = v5,
        content = getSlotLayout(if not v5 then -a2.bleed else v3 - a2.hoverOverflow, if not v6 then u5 + a2.bleed else v4 + a2.hoverOverflow, v3, v4 - v3, 0),
        trailing = v6,
    }
end