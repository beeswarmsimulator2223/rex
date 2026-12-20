-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Analytics.fireImpressionEvent
-- Decompile time: 2.76 ms

local EventNames = require(script.Parent.EventNames)
local getTileRowInSort = require(script.Parent.getTileRowInSort)

return function(a1, a2)
    -- Line: 18
    -- upvalues: getTileRowInSort (val), EventNames (val)
    -- types: a1: table, a2: function
    local v1, v2
    local impressions = a1.impressions
    local entries = a1.entries
    local startRowNumber = a1.startRowNumber
    local itemsPerRow = a1.itemsPerRow

    if not entries then
        return
    end

    local v3 = {}
    local v4 = {}
    local v5 = {}
    local v6 = {}
    local v7 = #impressions

    for i = 1, v7 do
        v1 = impressions[i]
        v2 = entries[v1]

        if v2 then
            table.insert(v3, v1)
            table.insert(v4, v2.id)
            table.insert(v5, v2.name)
            table.insert(v6, (getTileRowInSort(v1, startRowNumber, itemsPerRow)))
        end
    end

    a2(
        EventNames.PlayerTileImpressions,
        {tilePos = v3, playerId = v4, playerName = v5, rowInSort = v6}
    )
end