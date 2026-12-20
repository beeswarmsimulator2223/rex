-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.HomeSortDetailPage.buildHomeSortDetailPageEntry
-- Decompile time: 8.74 ms

local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local HomeConstants = require(Home.HomeConstants)
local HomeSortDetailConstants = require(Home.HomeSortDetailPage.HomeSortDetailConstants)
local isHomeSortDetailSortIncluded = require(Home.HomeSortDetailPage.isHomeSortDetailSortIncluded)

local function readSortInputData(a1) -- Line: 18
    if typeof(a1) ~= "table" then
        return nil
    end

    local input_data = a1.input_data
    local kind = if typeof(input_data) ~= "table" then nil else input_data.kind

    if typeof(kind) == "table" and typeof(kind.value) == "table" then
        return kind.value
    end

    return nil
end

local function readSortInputDataType(a1) -- Line: 30
    local input_data = if typeof(a1) ~= "table" then nil else a1.input_data
    local kind = if typeof(input_data) ~= "table" then nil else input_data.kind

    if typeof(kind) == "table" and typeof(kind.type) == "string" then
        return kind.type
    end

    return nil
end

local function matchesSort(a1, a2) -- Line: 36; upvalues: isHomeSortDetailSortIncluded (val); types: a2: string
    local value_2

    if typeof(a1) == "table" then
        local input_data = a1.input_data
        local kind = if typeof(input_data) ~= "table" then nil else input_data.kind
        value_2 = if typeof(kind) ~= "table" then
            nil
        else
            if typeof(kind.value) == "table" then kind.value else nil
    else
        value_2 = nil
    end

    local v1 = if not value_2 then nil else tostring(value_2.sort_id)
    local v2 = false

    if v1 ~= nil then
        v2 = false

        if v1 ~= "" then
            local input_data_2 = if typeof(a1) ~= "table" then nil else a1.input_data
            local kind_2 = if typeof(input_data_2) ~= "table" then nil else input_data_2.kind
            v2 = isHomeSortDetailSortIncluded(v1, if typeof(kind_2) ~= "table" then nil else if typeof(kind_2.type) ~= "string" then nil else kind_2.type)
                and v1 == a2
        end
    end

    return v2
end

local function findFeedEntry(a1, a2, a3, a4)
    -- Line: 45
    -- upvalues: isHomeSortDetailSortIncluded (val)
    -- types: a1: table, a2: table, a3: string, a4: number?
    local input_data_3, input_data_4, kind_3, kind_4, v1, v2, v3, v4, v5, value_4

    if a4 ~= nil and a4 >= 1 and a4 % 1 == 0 then
        local value_2
        local v6 = a1[a4]
        v3 = if v6 == nil then nil else a2[v6]

        if typeof(v3) == "table" then
            local input_data = v3.input_data
            local kind = if typeof(input_data) ~= "table" then nil else input_data.kind
            value_2 = if typeof(kind) ~= "table" then
                nil
            else
                if typeof(kind.value) == "table" then kind.value else nil
        else
            value_2 = nil
        end

        local v7 = if not value_2 then nil else tostring(value_2.sort_id)
        v4 = false

        if v7 ~= nil then
            v4 = false

            if v7 ~= "" then
                local input_data_2 = if typeof(v3) ~= "table" then nil else v3.input_data
                local kind_2 = if typeof(input_data_2) ~= "table" then nil else input_data_2.kind
                v4 = isHomeSortDetailSortIncluded(v7, if typeof(kind_2) ~= "table" then nil else if typeof(kind_2.type) ~= "string" then nil else kind_2.type)
                    and v7 == a3
            end
        end

        if v4 then
            return v6, v3
        end
    end

    v3 = nil
    v4 = nil

    for i, j in a1, v3, v4 do
        v5 = a2[j]

        if typeof(v5) == "table" then
            input_data_3 = v5.input_data
            kind_3 = if typeof(input_data_3) ~= "table" then nil else input_data_3.kind
            value_4 = if typeof(kind_3) ~= "table" then
                nil
            else
                if typeof(kind_3.value) == "table" then kind_3.value else nil
        else
            value_4 = nil
        end

        v2 = if not value_4 then nil else tostring(value_4.sort_id)
        v1 = false

        if v2 ~= nil then
            v1 = false

            if v2 ~= "" then
                input_data_4 = if typeof(v5) ~= "table" then nil else v5.input_data
                kind_4 = if typeof(input_data_4) ~= "table" then nil else input_data_4.kind
                v1 = isHomeSortDetailSortIncluded(v2, if typeof(kind_4) ~= "table" then nil else if typeof(kind_4.type) ~= "string" then nil else kind_4.type)
                    and v2 == a3
            end
        end

        if v1 then
            return j, v5
        end
    end

    return nil
end

local function selectHomeSortDetailFeedEntry(a1, a2, a3)
    -- Line: 68
    -- upvalues: findFeedEntry (val)
    -- types: a1: table?, a2: string, a3: number?
    if typeof(a1) ~= "table" then
        return nil
    end

    local entry_order = a1.entry_order
    local entry_map = a1.entry_map

    if typeof(entry_order) == "table" and typeof(entry_map) == "table" then
        local v1, v2 = findFeedEntry(entry_order, entry_map, a2, a3)

        if v1 ~= nil and v2 ~= nil then
            local roblox_component = v2.roblox_component

            if typeof(roblox_component) == "string" and roblox_component ~= "" then
                local value_2

                if typeof(v2) == "table" then
                    local input_data = v2.input_data
                    local kind = if typeof(input_data) ~= "table" then nil else input_data.kind
                    value_2 = if typeof(kind) ~= "table" then
                        nil
                    else
                        if typeof(kind.value) == "table" then kind.value else nil
                else
                    value_2 = nil
                end

                if value_2 == nil then
                    return nil
                end

                local v3 = {identifier = v1, feedEntry = v2, inputData = value_2}
                local content_pools = a1.content_pools or {}
                v3.contentPools = content_pools

                return v3
            end

            return nil
        end

        return nil
    end

    return nil
end

local function buildVerticalFeedInputData(a1)
    -- Line: 103
    -- upvalues: HomeSortDetailConstants (val)
    -- types: a1: table
    local v1 = table.clone(a1.inputData)
    v1.entry_order = {HomeSortDetailConstants.DropDownIdentifier, a1.identifier}
    local v2 = {}
    v2[HomeSortDetailConstants.DropDownIdentifier] = {roblox_component = HomeSortDetailConstants.DropDownRobloxComponent}
    v2[a1.identifier] = a1.feedEntry
    v1.entry_map = v2
    v1.content_pools = a1.contentPools

    return v1
end

local function getHomeInputData(a1, a2) -- Line: 119; upvalues: HomeConstants (val)
    local v1 = a1.getInputData(HomeConstants.ConfigKey, HomeConstants.ContentIdentifier, a2)

    if v1 ~= nil then
        return v1
    end

    return a1.getInputData(HomeConstants.ConfigKey, nil, a2)
end

return function(a1, a2)
    -- Line: 127
    -- upvalues: SduiSharedUtilities (val), selectHomeSortDetailFeedEntry (val), HomeConstants (val)
    -- upvalues: HomeSortDetailConstants (val), buildVerticalFeedInputData (val)
    -- types: a1: string, a2: number?
    if a1 == "" then
        return nil
    end

    local u5 = SduiSharedUtilities.getSduiApiStore()
    local v1 = selectHomeSortDetailFeedEntry
    local v2 = u5.getInputData(HomeConstants.ConfigKey, HomeConstants.ContentIdentifier, nil)

    if v1(if v2 == nil then u5.getInputData(HomeConstants.ConfigKey, nil, nil) else v2, a1, a2)
        == nil then
        return nil
    end

    return {
        robloxComponentType = HomeSortDetailConstants.RobloxComponent,
        identifier = HomeSortDetailConstants.Identifier,
        componentInputDataGetter = function(a1_2)
            -- Line: 141
            -- upvalues: selectHomeSortDetailFeedEntry (upval), u5 (val), HomeConstants (upval), a1 (val), a2 (val)
            -- upvalues: buildVerticalFeedInputData (upval)
            local v1 = selectHomeSortDetailFeedEntry
            local v2 = u5.getInputData(HomeConstants.ConfigKey, HomeConstants.ContentIdentifier, a1_2)
            v1 = v1(if v2 == nil then u5.getInputData(HomeConstants.ConfigKey, nil, a1_2) else v2, a1, a2)

            if v1 then
                return (buildVerticalFeedInputData(v1))
            end

            return {}
        end,
    }
end