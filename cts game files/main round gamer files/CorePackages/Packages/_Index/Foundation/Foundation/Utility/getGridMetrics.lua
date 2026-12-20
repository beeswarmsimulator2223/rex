-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Utility.getGridMetrics
-- Decompile time: 2.60 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Foundation.Enums.Breakpoint)

local Dash = require(Parent.Dash)
require(Foundation.Providers.Responsive.ResponsiveContext)
require(Foundation.Components.Types)

local function getColumnMetrics(a1, a2, a3) -- Line: 29
    local v1 = a1.grid.columns[a2]
    local v2 = v1

    if a3 then
        if type(a3) == "table" then
            a3 = a3[a1.breakpoint.shortNames[a2]] or v1
        end

        v2 = math.clamp(a3, 0, v1)
    end

    return {colCount = v2, gutterCount = math.max(0, v2 - 1)}
end

return function(a1, a2, a3, a4) -- Line: 53; upvalues: getColumnMetrics (val), Dash (val); types: a3: number
    local v1 = getColumnMetrics(a1, a2)
    local v2 = if not a4 then v1 else getColumnMetrics(a1, a2, a4)
    local grid = a1.grid
    local v3 = grid.gaps[a2]
    local v4 = grid.gutters[a2]
    local v5 = grid.margins[a2]
    local v6 = math.max(0, a3 - v5 * 2)
    local v7 = v1.gutterCount * v4
    local v8 = v2.gutterCount * v4
    local v9 = math.max(0, (v6 - v7) / v1.colCount)
    local v10 = if not (v7 < v6) then 0 else math.floor(v9 * v2.colCount + v8)

    return Dash.assign(
        {
            full = Dash.assign(
                v1,
                {margin = v5}
            ),
            margin = v5,
            colWidth = v9,
            gapHeight = v3,
            gutterWidth = v4,
            gridWidth = v6,
            cellSize = UDim2.fromOffset(v10, 0),
            cellWidth = v10,
        },
        v2
    )
end