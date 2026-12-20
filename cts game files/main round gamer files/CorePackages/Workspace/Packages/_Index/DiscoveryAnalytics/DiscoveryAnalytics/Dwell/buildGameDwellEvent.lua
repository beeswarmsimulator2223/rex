-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Dwell.buildGameDwellEvent
-- Decompile time: 3.84 ms

require(script.Parent.DwellTracker)
require(script.Parent.GameDwellItem)

local function viewArrays() -- Line: 9
    return {
        universeIds = {},
        viewUuids = {},
        absPositions = {},
        topicDataPositions = {},
        rowsOnPage = {},
        itemComponentTypes = {},
        adFlags = {},
        sampledStartTimestampsMs = {},
        precedingScanGapsMs = {},
        positionsInRows = {},
        rows = {},
    }
end

local function appendView(a1, a2) -- Line: 25; types: a1: table
    local item = a2.item
    table.insert(a1.universeIds, (tostring(item.universeId)))
    table.insert(a1.viewUuids, a2.uuid)
    table.insert(a1.absPositions, (tostring(item.cell)))
    table.insert(a1.topicDataPositions, (tostring(item.rank)))
    table.insert(a1.rowsOnPage, (tostring(item.rowOnPage)))
    table.insert(a1.itemComponentTypes, item.componentType)
    table.insert(a1.adFlags, (tostring(item.adFlag)))
    table.insert(a1.sampledStartTimestampsMs, (tostring(a2.startTimestamp)))
    table.insert(a1.precedingScanGapsMs, (tostring(a2.precedingGap)))
    table.insert(a1.positionsInRows, (tostring(item.positionInRow)))
    table.insert(a1.rows, (tostring(item.row)))
end

local function join(a1, a2) -- Line: 40; types: a1: table, a2: table
    local v1 = table.clone(a1)

    for i, j in a2 do
        v1[i] = (table.concat(j, ","))
    end

    return v1
end

return {
    starts = function(a1, a2)
        -- Line: 48
        -- upvalues: viewArrays (val), appendView (val), join (val)
        -- types: a1: table, a2: table
        local v1 = viewArrays()

        for i, j in a2 do
            appendView(v1, j)
        end

        return (join(a1, v1))
    end,
    ends = function(a1, a2)
        -- Line: 56
        -- upvalues: viewArrays (val), appendView (val), join (val)
        -- types: a1: table, a2: table
        local view
        local v1 = viewArrays()
        v1.sampledEndTimestampsMs = {}
        v1.dwellTimesMs = {}
        v1.lastPresentOffsetsMs = {}
        v1.visibleSampleCounts = {}
        v1.maxObservationGapsMs = {}
        v1.endReasons = {}

        for i, j in a2 do
            view = j.view
            appendView(v1, view)
            table.insert(v1.sampledEndTimestampsMs, (tostring(j.timestamp)))
            table.insert(v1.dwellTimesMs, (tostring(j.duration)))
            table.insert(v1.lastPresentOffsetsMs, (tostring(view.lastPresent - view.start)))
            table.insert(v1.visibleSampleCounts, (tostring(view.count)))
            table.insert(v1.maxObservationGapsMs, (tostring(view.maxGap)))
            table.insert(v1.endReasons, j.reason)
        end

        return (join(a1, v1))
    end,
}