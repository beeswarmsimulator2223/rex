-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.Analytics.sendFilterImpressions
-- Decompile time: 2.52 ms

local GameFilters = script:FindFirstAncestor("GameFilters")
local Parent = GameFilters.Parent
local ArgCheck = require(Parent.ArgCheck)

require(Parent.DiscoveryTypes)

local filterImpressionsEvent = require(GameFilters.Analytics.filterImpressionsEvent)
local getOptionContextTag = require(GameFilters.Analytics.getOptionContextTag)
local FFlagLuaAppChartsFilterOptionTextTag = require(Parent.SharedFlags).FFlagLuaAppChartsFilterOptionTextTag

return function(a1, a2, a3, a4, a5)
    -- Line: 12
    -- upvalues: FFlagLuaAppChartsFilterOptionTextTag (val), getOptionContextTag (val), ArgCheck (val)
    -- upvalues: filterImpressionsEvent (val)
    -- types: a2: table, a3: table, a4: string
    if not a1 then
        return
    end

    if a2 and #a2 ~= 0 then
        if a3 and #a3 ~= 0 then
            local v1
            local v2 = {
                gameSetTypeId = a5.gameSetTypeId,
                gameSetTargetId = a5.gameSetTargetId,
                sortPos = a5.sortPos,
            }
            local v3 = {}
            local v4 = {}
            local v5 = {}
            local v6 = if not FFlagLuaAppChartsFilterOptionTextTag then nil else {}

            for i, j in a2 do
                v1 = a3[j]

                if v1 then
                    table.insert(v3, j)
                    table.insert(v4, v1.filterId)
                    table.insert(v5, v1.selectedOptionId)

                    if FFlagLuaAppChartsFilterOptionTextTag then
                        table.insert(v6, (getOptionContextTag(v1, v1.selectedOptionId)) or "0")
                    end
                end
            end

            local v7 = #v4
            ArgCheck.assert(v7 == #v3)
            ArgCheck.assert(v7 == #v5)

            if FFlagLuaAppChartsFilterOptionTextTag then
                ArgCheck.assert(v7 == #v6)
            end

            v2.absPositions = table.concat(v3, ",")
            v2.filterIds = table.concat(v4, ",")
            v2.selectedOptionIds = table.concat(v5, ",")
            v2.selectedOptionContextTags = if not FFlagLuaAppChartsFilterOptionTextTag then
                nil
            else
                table.concat(v6, ",")

            filterImpressionsEvent(a1, a4, v2)
        end
    end
end