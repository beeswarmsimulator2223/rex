-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.DataStore.GameFilterModel
-- Decompile time: 2.00 ms

local Parent = script:FindFirstAncestor("GameFilters").Parent
local ArgCheck = require(Parent.ArgCheck)

require(Parent.DiscoveryTypes)

local FFlagLuaAppChartsFilterOptionTextTag = require(Parent.SharedFlags).FFlagLuaAppChartsFilterOptionTextTag
local u16 = {}

function u16.new() -- Line: 10
    return {}
end

function u16.mockFromExploreApi(a1, a2)
    -- Line: 16
    -- upvalues: u16 (val), FFlagLuaAppChartsFilterOptionTextTag (val)
    -- types: a1: string, a2: string?
    local v1 = u16.fromExploreJsonData({
        filterType = "",
        filterDisplayName = "",
        filterId = a1,
        filterOptions = {
            {
                optionDisplayName = "",
                optionId = a1 .. "_option",
                optionContextTag = if not FFlagLuaAppChartsFilterOptionTextTag then nil else a1 .. "_context",
            },
        },
        defaultOptionId = a1 .. "_option",
        selectedOptionId = a1 .. "_option",
        inactiveOptionIds = {a1 .. "_option"},
    })
    v1.selectedOptionDisplayName = a2 or ""

    return v1
end

function u16.fromExploreJsonData(a1)
    -- Line: 38
    -- upvalues: u16 (val), FFlagLuaAppChartsFilterOptionTextTag (val), ArgCheck (val)
    local v1
    local v2 = u16.new()
    v2.filterId = a1.filterId
    v2.filterType = a1.filterType
    v2.filterDisplayName = a1.filterDisplayName
    v2.defaultOptionId = a1.defaultOptionId
    v2.selectedOptionId = a1.selectedOptionId

    if a1.inactiveOptionIds then
        v1 = {}

        for i, j in a1.inactiveOptionIds do
            v1[j] = true
        end

        v2.inactiveOptionIds = v1
    end

    v1 = {}

    for i2, v in ipairs(a1.filterOptions) do
        table.insert(
            v1,
            {
                optionId = v.optionId,
                optionDisplayName = v.optionDisplayName,
                optionContextTag = if not FFlagLuaAppChartsFilterOptionTextTag then nil else v.optionContextTag,
            }
        )

        if v.optionId == a1.selectedOptionId then
            ArgCheck.assert(v2.selectedOptionDisplayName == nil, "Multiple selected options found")

            v2.selectedOptionDisplayName = v.optionDisplayName
        end
    end

    v2.filterOptions = v1

    return v2
end

return u16