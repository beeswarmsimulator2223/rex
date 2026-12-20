-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.HomeSortDetailPage.buildHomeSortDropDownOptions
-- Decompile time: 2.67 ms

local Home = script:FindFirstAncestor("Home")
local isHomeSortDetailSortIncluded = require(Home.HomeSortDetailPage.isHomeSortDetailSortIncluded)

local function isValidString(a1) -- Line: 12
    local v1 = false

    if typeof(a1) == "string" then
        v1 = a1 ~= ""
    end

    return v1
end

return function(a1) -- Line: 16; upvalues: isHomeSortDetailSortIncluded (val); types: a1: table?
    local v1 = {}

    if typeof(a1) ~= "table" then
        return v1
    end

    local entry_order = a1.entry_order
    local entry_map = a1.entry_map

    if typeof(entry_order) == "table" and typeof(entry_map) == "table" then
        local input_data, kind, roblox_component, sort_id, title, v2, v3, value
        local v4 = nil
        local v5 = nil

        for i, j in entry_order, v4, v5 do
            v3 = entry_map[j]
            input_data = if typeof(v3) ~= "table" then nil else v3.input_data
            kind = if typeof(input_data) ~= "table" then nil else input_data.kind
            value = if typeof(kind) ~= "table" then nil else kind.value
            sort_id = if typeof(value) ~= "table" then nil else value.sort_id
            title = if typeof(value) ~= "table" then nil else value.title
            roblox_component = if typeof(v3) ~= "table" then nil else v3.roblox_component
            v2 = false

            if typeof(j) == "string" then
                v2 = j ~= ""
            end

            if v2 then
                v2 = false

                if typeof(sort_id) == "string" then
                    v2 = sort_id ~= ""
                end

                if v2 then
                    v2 = false

                    if typeof(title) == "string" then
                        v2 = title ~= ""
                    end

                    if v2 then
                        v2 = false

                        if typeof(roblox_component) == "string" then
                            v2 = roblox_component ~= ""
                        end

                        if v2
                            and isHomeSortDetailSortIncluded(sort_id, if typeof(kind) ~= "table" then nil else kind.type) then
                            table.insert(
                                v1,
                                {
                                    topicId = tostring(sort_id),
                                    displayName = title,
                                    entryIdentifier = j,
                                    storeIndex = i,
                                }
                            )
                        end
                    end
                end
            end
        end

        return v1
    end

    return v1
end