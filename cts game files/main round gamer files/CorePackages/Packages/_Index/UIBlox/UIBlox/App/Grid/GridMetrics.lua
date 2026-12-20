-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Grid.GridMetrics
-- Decompile time: 3.22 ms

local Parent_3 = script.Parent.Parent.Parent.Parent
local t = require(Parent_3.t)

local function getItemMetrics(a1, a2, a3) -- Line: 24
    local v1 = math.max(a3.minimumItemsPerRow, (math.floor((a1 + a2) / (a3.minimumItemWidth + a2))))
    return {itemsPerRow = v1, itemWidth = math.floor((a1 - (v1 - 1) * a2) / v1)}
end

local u11 = {}
local u23 = t.strictInterface({
    minimumItemsPerRow = t.intersection(t.integer, t.numberMin(1)),
    minimumItemWidth = t.numberMin(0),
})
local u29 = t.tuple(t.numberMin(0), t.number)

function u11.makeCustomMetricsGetter(a1) -- Line: 48; upvalues: u23 (val), u29 (val)
    assert((u23(a1)))
    return function(a1_2, a2) -- Line: 51; upvalues: u29 (upval), a1 (val)
        assert((u29(a1_2, a2)))

        local v1 = math.max(a1.minimumItemsPerRow, (math.floor((a1_2 + a2) / (a1.minimumItemWidth + a2))))

        return {itemsPerRow = v1, itemWidth = math.floor((a1_2 - (v1 - 1) * a2) / v1)}
    end
end

u11.getLargeMetrics = u11.makeCustomMetricsGetter({minimumItemsPerRow = 1, minimumItemWidth = 332})
u11.getMediumMetrics = u11.makeCustomMetricsGetter({minimumItemsPerRow = 2, minimumItemWidth = 160})

function u11.getSmallMetrics(a1, a2) -- Line: 60; upvalues: u11 (val)
    local v1 = u11.getMediumMetrics(a1, a2).itemsPerRow + 1
    return {itemsPerRow = v1, itemWidth = math.floor((a1 - (v1 - 1) * a2) / v1)}
end

function u11.getMetricsForFixedColumns(a1, a2, a3) -- Line: 73
    return {itemsPerRow = a3, itemWidth = math.floor((a1 - (a3 - 1) * a2) / a3)}
end

return u11