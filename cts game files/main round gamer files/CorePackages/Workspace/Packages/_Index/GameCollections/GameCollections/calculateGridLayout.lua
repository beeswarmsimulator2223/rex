-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.calculateGridLayout
-- Decompile time: 12.37 ms

local Parent = script:FindFirstAncestor("GameCollections").Parent
require(Parent.DiscoveryTypes)

local reportWarning = require(Parent.DiscoveryAnalytics).Points.reportWarning
local LoggingProtocol = require(Parent.LoggingProtocol)

local function removeFromAvailableCells(a1, a2, a3) -- Line: 18; types: a1: table, a2: number, a3: number
    local v1
    local v2 = #a1
    local v3, v4, v5 = a1, a2, a3

    for i = 1, v2 do
        v1 = v3[i]

        if v1.X == v4 and v1.Y == v5 then
            table.remove(v3, i)
            return
        end
    end
end

local function markOccupiedCell(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 28
    -- upvalues: removeFromAvailableCells (val)
    -- types: a1: table, a2: number, a3: number, a4: number, a5: number, a6: number, a7: table?
    local v1 = a1[a3] or {}
    a1[a3] = v1
    a1[a3][a2] = a4
    local v2 = math.max(a5, a3)
    local v3 = math.max(a6, a2)

    if a7 then
        removeFromAvailableCells(a7, a2, a3)
    end

    return v2, v3
end

local function isCellOccupied(a1, a2, a3) -- Line: 53; types: a1: table, a2: number, a3: number
    if a1[a3] then
        return a1[a3][a2] ~= nil
    end

    return false
end

local function canInsertItem(a1, a2, a3, a4, a5, a6)
    -- Line: 60
    -- types: a1: table, a2: number, a3: number, a4: number, a5: number, a6: number
    local v1, v2, v3

    if a6 < a2 + a4 - 1 then
        return false
    end

    local v4 = a5 - 1
    local v5, v6, v7, v8 = a4, a1, a2, a3

    for i = 0, v4 do
        v3 = v5 - 1

        for j = 0, v3 do
            v1 = v7 + j
            v2 = v8 + i

            if if not v6[v2] then false else v6[v2][v1] ~= nil then
                return false
            end
        end
    end

    return true
end

local function markItemCells(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 85
    -- upvalues: removeFromAvailableCells (val)
    -- types: a1: table, a2: number, a3: number, a4: number, a5: number, a6: number, a7: number, a8: number, a9: table?
    local v1, v2, v3, v4, v5
    local v6 = a1[a3] or {}
    a1[a3] = v6
    a1[a3][a2] = a4
    local v7 = math.max(a7, a3)
    local v8 = math.max(a8, a2)

    if a9 then
        removeFromAvailableCells(a9, a2, a3)
    end

    local v9 = v7
    local v10 = v8
    local v11 = a6 - 1
    local v12, v13, v14, v15, v16 = a5, a1, a2, a3, a9

    for i = 0, v11 do
        v8 = v12 - 1

        for j = 0, v8 do
            if j ~= 0 or i ~= 0 then
                v1 = v14 + j
                v2 = v15 + i
                v5 = v13[v2] or {}
                v13[v2] = v5
                v13[v2][v1] = -1
                v3 = math.max(v9, v2)
                v4 = math.max(v10, v1)

                if v16 then
                    removeFromAvailableCells(v16, v1, v2)
                end

                v9 = v3
                v10 = v4
            end
        end
    end

    return v9, v10
end

local function findPinnedInsertionPointAndMarkOccupiedItem(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 114
    -- upvalues: reportWarning (val), LoggingProtocol (val), canInsertItem (val), markItemCells (val)
    -- types: a1: table, a2: number, a3: number, a4: number, a5: number, a6: number, a7: number, a8: table, a9: number
    -- types: a10: number, a11: number
    local v1 = a10 or 1

    if a5 < a3 then
        reportWarning(LoggingProtocol.default, "InvalidGrid", (("Item %* has colSpan %* greater than itemsPerRow %*"):format(a2, a3, a5)))
        return a6, a7, nil
    end

    if not (a9 < 1) and not (a5 < a9 + a3 - 1) then
        local lastRow, v2, v3, v4
        local v5, v6, v7, v8, v9, v10, v11, v12, v13, v14 = a11, a8, a5, a1, a9, a3, a4, a2, a6, a7

        while v1 <= v5 do
            if v6.lastRow < v1 then
                lastRow = v6.lastRow
                v6.lastRow = v1
                v4 = lastRow * v7 + 1
                v3 = v1 * v7

                for i = v4, v3 do
                    table.insert(v6.availableCells, (Vector2.new((i - 1) % v7 + 1, (math.floor((i - 1) / v7)) + 1)))
                end
            end

            if canInsertItem(v8, v9, v1, v10, v11, v7) then
                v2, v3 = markItemCells(v8, v9, v1, v12, v10, v11, v13, v14, v6.availableCells)
                return v2, v3, v1
            end

            v1 = v1 + 1
        end

        reportWarning(LoggingProtocol.default, "InvalidGrid", (("Item %* at column %* with colSpan %* could not be placed within allowed rows"):format(v12, v9, v10)))

        return v13, v14, nil
    end

    reportWarning(LoggingProtocol.default, "InvalidGrid", (("Item %* cannot be pinned at column %* with colSpan %* in grid with %* columns"):format(a2, a9, a3, a5)))

    return a6, a7, nil
end

local function findInsertionPointAndMarkOccupiedItem(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 187
    -- upvalues: reportWarning (val), LoggingProtocol (val), canInsertItem (val), markItemCells (val)
    -- types: a1: table, a2: number, a3: number, a4: number, a5: number, a6: number, a7: number, a8: table
    local X, Y, v1, v2, v3

    if a5 < a3 then
        reportWarning(LoggingProtocol.default, "InvalidGrid", (("Item %* has colSpan %* greater than itemsPerRow %*"):format(a2, a3, a5)))
        return a6, a7
    end

    if a8.lastRow < a6 + 1 then
        local lastRow = a8.lastRow
        v3 = a6 + 1
        a8.lastRow = v3
        v1 = lastRow * a5 + 1
        local v4 = v3 * a5

        for i = v1, v4 do
            table.insert(a8.availableCells, (Vector2.new((i - 1) % a5 + 1, (math.floor((i - 1) / a5)) + 1)))
        end
    end

    local v5 = 1

    while v5 <= #a8.availableCells do
        v3 = a8.availableCells[v5]
        X = v3.X
        Y = v3.Y

        if canInsertItem(a1, X, Y, a3, a4, a5) then
            v1, v2 = markItemCells(a1, X, Y, a2, a3, a4, a6, a7, a8.availableCells)
            return v1, v2
        end

        v5 = v5 + 1
    end

    return a6, a7
end

return function(a1, a2, a3)
    -- Line: 256
    -- upvalues: findPinnedInsertionPointAndMarkOccupiedItem (val), findInsertionPointAndMarkOccupiedItem (val)
    -- types: a1: number, a2: number, a3: table?
    if a2 and not (a2 <= 0) then
        local alignmentType, colSpan_2, minRowPadding, rowSpan_2, v1, v2, v3, v4, v5, v6, v7
        local v8 = {}
        local v9 = 0
        local v10 = 0
        local v11 = {lastRow = 0, availableCells = {}}
        local v12 = false
        local v13 = 1
        local v14 = 0

        for i = 1, a1 do
            v1 = a3 and a3[i]
            v14 = v14 + (v1 and v1.colSpan or 1) * (v1 and v1.rowSpan or 1)
        end

        local v15 = math.ceil(v14 / a2)
        local v16 = if v14 % a2 ~= 0 then math.max(1, v15 - 1) else v15

        for j = 1, a1 do
            colSpan_2 = a3 and a3[j] and a3[j].colSpan or 1
            rowSpan_2 = a3 and a3[j] and a3[j].rowSpan or 1
            alignmentType = a3 and a3[j] and a3[j].alignmentType or nil
            minRowPadding = a3 and a3[j] and a3[j].minRowPadding or 0

            if colSpan_2 ~= 1 or rowSpan_2 ~= 1 or alignmentType then
                v12 = true
            end

            if not v12 then
                v2 = (j - 1) % a2 + 1
                v3 = math.floor((j - 1) / a2) + 1
                v7 = v8[v3] or {}
                v8[v3] = v7
                v8[v3][v2] = j
                v9 = (math.max(v9, v3))
                v10 = math.max(v10, v2)
            elseif alignmentType == "RightPin" then
                v2 = a2 - colSpan_2 + 1
                v4, v5, v6 = findPinnedInsertionPointAndMarkOccupiedItem(v8, j, colSpan_2, rowSpan_2, a2, v9, v10, v11, v2, v13, v16)
                v9 = v4
                v10 = v5
                v3 = v6

                if v3 and minRowPadding and minRowPadding > 0 then
                    v13 = v3 + minRowPadding
                end
            elseif alignmentType ~= "LeftPin" then
                v2, v3 = findInsertionPointAndMarkOccupiedItem(v8, j, colSpan_2, rowSpan_2, a2, v9, v10, v11)
                v9 = v2
                v10 = v3
            else
                v3, v4, v5 = findPinnedInsertionPointAndMarkOccupiedItem(v8, j, colSpan_2, rowSpan_2, a2, v9, v10, v11, 1, v13, v15)
                v9 = v3
                v10 = v4
                v2 = v5

                if v2 and minRowPadding and minRowPadding > 0 then
                    v13 = v2 + minRowPadding
                end
            end
        end

        return {layout = v8, totalRows = v9, totalCols = v10}
    end

    return {totalRows = 0, totalCols = 0, layout = {}}
end