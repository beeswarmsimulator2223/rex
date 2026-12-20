-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.buildHomeFeedStats
-- Decompile time: 8.12 ms

local function readInputValue(a1) -- Line: 7
    local kind = if a1 == nil then nil else a1.kind

    if kind ~= nil then
        return kind.value
    end

    return nil
end

local function isFeed(a1) -- Line: 12
    local v1 = false

    if type(a1) == "table" then
        v1 = type(a1.entry_map) == "table"
    end

    return v1
end

local u2 = {"universe_items", "game_items", "song_items", "event_items", "user_items", "items", "cards"}

local function hasItemList(a1) -- Line: 20; upvalues: u2 (val)
    for i, j in u2 do
        if type(a1[j]) == "table" then
            return true
        end
    end

    return false
end

local function hasSortId(a1) -- Line: 29
    local sort_id = a1.sort_id
    local v1 = false

    if sort_id ~= nil then
        v1 = sort_id ~= ""
    end

    return v1
end

local function readPoolId(a1) -- Line: 34
    local pool_id = a1.pool_id

    if type(pool_id) == "string" and pool_id ~= "" then
        return pool_id
    end

    return nil
end

local function readSortId(a1, a2) -- Line: 39; types: a1: string
    local sort_id = a2.sort_id

    if sort_id ~= nil and sort_id ~= "" then
        return (tostring(sort_id))
    end

    return a1
end

local function countSortItems(a1, a2, a3, a4) -- Line: 47; upvalues: u2 (val); types: a3: table, a4: string
    local v1, v2
    local pool_id = a1.pool_id

    if (if type(pool_id) ~= "string" then nil else if pool_id == "" then nil else pool_id) == nil then
        local v3
        v2 = 0

        for i, j in u2 do
            v3 = a1[j]

            if type(v3) == "table" then
                v2 = v2 + #v3
            end
        end

        return v2
    end

    v2 = ("%*/%*"):format(a4, v1)

    if a3[v2] then
        return 0
    end

    a3[v2] = true
    local content_pools = a2.content_pools
    local v4 = if type(content_pools) ~= "table" then nil else content_pools[v1]
    local items = if type(v4) ~= "table" then nil else v4.items

    if type(items) == "table" then
        return #items
    end

    return 0
end

return function(a1) -- Line: 75; upvalues: u2 (val), countSortItems (val)
    local entry_order, input_data, input_data_2, kind, kind_2, pool_id, sort_id, sort_id_2, v1, v2, v3, v4, v5, v6,
        v7, v8, value, value_2
    local v9 = {}

    if type(a1) ~= "table" then
        return v9
    end

    local v10 = {}
    local page_entries = a1.page_entries or {}
    local v11 = nil
    local v12 = nil

    for i, j in page_entries, v11, v12 do
        input_data = j.input_data
        kind = if input_data == nil then nil else input_data.kind
        value = if kind == nil then nil else kind.value
        v8 = false

        if type(value) == "table" then
            v8 = type(value.entry_map) == "table"
        end

        if v8 then
            entry_order = value.entry_order or {}
            v1 = nil
            v2 = nil

            for k, n in entry_order, v1, v2 do
                v3 = value.entry_map[n]

                if v3 ~= nil then
                    input_data_2 = v3.input_data
                    kind_2 = if input_data_2 == nil then nil else input_data_2.kind
                    value_2 = if kind_2 == nil then nil else kind_2.value

                    if type(value_2) == "table" then
                        v4 = true
                        pool_id = value_2.pool_id
                        v5 = if type(pool_id) ~= "string" then
                            nil
                        else
                            if pool_id == "" then nil else pool_id

                        if v5 == nil then
                            v5 = u2
                            v6 = nil
                            v7 = nil

                            for m, i5 in v5, v6, v7 do
                                if type(value_2[i5]) == "table" then
                                    v4 = true

                                    if v4 then
                                        sort_id_2 = value_2.sort_id
                                        v5 = if sort_id_2 == nil then
                                            n
                                        else
                                            if sort_id_2 == "" then n else tostring(sort_id_2)
                                        v6 = if not v4 then
                                            nil
                                        else
                                            countSortItems(value_2, value, v10, v5)
                                        v7 = v9[v5]

                                        if v7 == nil then
                                            v9[v5] = {itemCount = v6, position = k}
                                        elseif v6 ~= nil then
                                            v7.itemCount = (v7.itemCount or 0) + v6
                                        end
                                    else
                                        sort_id = value_2.sort_id
                                        v5 = false

                                        if sort_id ~= nil then
                                            v5 = sort_id ~= ""
                                        end

                                        if v5 then
                                            sort_id_2 = value_2.sort_id
                                            v5 = if sort_id_2 == nil then
                                                n
                                            else
                                                if sort_id_2 == "" then n else tostring(sort_id_2)
                                            v6 = if not v4 then
                                                nil
                                            else
                                                countSortItems(value_2, value, v10, v5)
                                            v7 = v9[v5]

                                            if v7 == nil then
                                                v9[v5] = {itemCount = v6, position = k}
                                            elseif v6 ~= nil then
                                                v7.itemCount = (v7.itemCount or 0) + v6
                                            end
                                        end
                                    end

                                    break
                                end
                            end

                            v4 = false
                        end

                        if v4 then
                            sort_id_2 = value_2.sort_id
                            v5 = if sort_id_2 == nil then
                                n
                            else
                                if sort_id_2 == "" then n else tostring(sort_id_2)
                            v6 = if not v4 then nil else countSortItems(value_2, value, v10, v5)
                            v7 = v9[v5]

                            if v7 == nil then
                                v9[v5] = {itemCount = v6, position = k}
                            elseif v6 ~= nil then
                                v7.itemCount = (v7.itemCount or 0) + v6
                            end
                        else
                            sort_id = value_2.sort_id
                            v5 = false

                            if sort_id ~= nil then
                                v5 = sort_id ~= ""
                            end

                            if v5 then
                                sort_id_2 = value_2.sort_id
                                v5 = if sort_id_2 == nil then
                                    n
                                else
                                    if sort_id_2 == "" then n else tostring(sort_id_2)
                                v6 = if not v4 then nil else countSortItems(value_2, value, v10, v5)
                                v7 = v9[v5]

                                if v7 == nil then
                                    v9[v5] = {itemCount = v6, position = k}
                                elseif v6 ~= nil then
                                    v7.itemCount = (v7.itemCount or 0) + v6
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return v9
end