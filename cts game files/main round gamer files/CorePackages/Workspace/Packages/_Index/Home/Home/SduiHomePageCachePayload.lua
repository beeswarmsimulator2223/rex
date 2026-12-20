-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Home.Home.SduiHomePageCachePayload
-- Decompile time: 24.15 ms

local collectReferencedKeys
local Parent = script:FindFirstAncestor("Home").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local HomeOmniFeedCache = require(Parent.DiscoveryUtils).HomeOmniFeedCache
local getSduiTemplateStore = require(Parent.SduiSharedUtilities).getSduiTemplateStore
local FFlagSduiUniverseItemConnectionsPlayed = require(Parent.SharedFlags).FFlagSduiUniverseItemConnectionsPlayed
local u22 = {universe = {"player_count"}}
local u29 = if not FFlagSduiUniverseItemConnectionsPlayed then
    nil
else
    {"connection_played_display_name", "connection_played_num_others", "connection_played_total_count"}

local function cloneMessage(a1) -- Line: 58
    return table.clone(a1)
end

local function readInputValue(a1) -- Line: 63
    local kind = if a1 == nil then nil else a1.kind

    if kind ~= nil then
        return kind.value
    end

    return nil
end

local function replaceInputValue(a1, a2) -- Line: 69
    local v1 = table.clone(a1)
    v1.kind = {type = a1.kind.type, value = a2}

    return v1
end

local function isFeed(a1) -- Line: 75
    local v1 = false

    if type(a1) == "table" then
        v1 = type(a1.entry_map) == "table"
    end

    return v1
end

local function itemListFields(a1) -- Line: 87
    local v1 = {}

    for i, j in a1 do
        if type(j) == "table" and #j > 0 and type(j[1]) == "table" then
            table.insert(v1, i)
        end
    end

    table.sort(v1)

    return v1
end

local function readPoolId(a1) -- Line: 98
    local pool_id = a1.pool_id

    if type(pool_id) == "string" and pool_id ~= "" then
        return pool_id
    end

    return nil
end

local function hasViewerScopedItemField(a1) -- Line: 104; upvalues: u29 (val)
    for i, j in u29 do
        if a1[j] ~= nil then
            return true
        end
    end

    return false
end

local function clearViewerFields(a1) -- Line: 115; upvalues: u29 (val)
    local v1

    for i, j in u29 do
        if a1[j] ~= nil then
            if false then
                return a1
            end

            v1 = table.clone(a1)

            for k, n in u29 do
                v1[n] = nil
            end

            return v1
        end
    end

    if true then
        return a1
    end

    v1 = table.clone(a1)

    for m, i5 in u29 do
        v1[i5] = nil
    end

    return v1
end

local function clearItemViewerFields(a1) -- Line: 135; upvalues: u29 (val)
    local v1

    if type(a1) ~= "table" then
        return a1
    end

    local kind = a1.kind

    if type(kind) == "table" and type(kind.value) == "table" then
        local v2, v3
        local value_2 = kind.value

        for i, j in u29 do
            if value_2[j] ~= nil then
                v3 = true

                if v3 then
                    v3 = table.clone(value_2)

                    for k, n in u29 do
                        v3[n] = nil
                    end

                    v2 = v3
                else
                    v2 = value_2
                end

                if v2 == kind.value then
                    return a1
                end

                v1 = table.clone(a1)
                v1.kind = {type = kind.type, value = v2}

                return v1
            end
        end

        v3 = false

        if v3 then
            v3 = table.clone(value_2)

            for m, i5 in u29 do
                v3[i5] = nil
            end

            v2 = v3
        else
            v2 = value_2
        end

        if v2 == kind.value then
            return a1
        end

        v1 = table.clone(a1)
        v1.kind = {type = kind.type, value = v2}

        return v1
    end

    for i6, i7 in u29 do
        if a1[i7] ~= nil then
            if false then
                return a1
            end

            v1 = table.clone(a1)

            for i8, i9 in u29 do
                v1[i9] = nil
            end

            return v1
        end
    end

    if true then
        return a1
    end

    v1 = table.clone(a1)

    for i10, i11 in u29 do
        v1[i11] = nil
    end

    return v1
end

local function takeItems(a1, a2)
    -- Line: 152
    -- upvalues: FFlagSduiUniverseItemConnectionsPlayed (val), clearItemViewerFields (val)
    -- types: a1: table?, a2: number
    local v1
    local v2 = {}

    if a1 == nil then
        return v2
    end

    local v3 = a1

    for i = 1, (math.min(#a1, a2)) do
        v1 = if not FFlagSduiUniverseItemConnectionsPlayed then
            v3[i]
        else
            clearItemViewerFields(v3[i])
        v2[i] = v1
    end

    return v2
end

local function readSortId(a1, a2) -- Line: 168; types: a1: string
    local sort_id = a2.sort_id

    if sort_id ~= nil and sort_id ~= "" then
        return (tostring(sort_id))
    end

    warn((("Home SDUI cache entry \"%*\" has no sort_id; using its identifier"):format(a1)))

    return a1
end

function collectReferencedKeys(a1, a2) -- Line: 187; upvalues: collectReferencedKeys (val); types: a2: table
    local v1 = type(a1)

    if v1 == "table" then
        for i, j in a1 do
            collectReferencedKeys(j, a2)
        end

        return
    end

    if v1 == "string" or v1 == "number" then
        a2[(tostring(a1))] = true
    end
end

local function filterOrder(a1, a2) -- Line: 198; types: a1: table?, a2: table
    local v1 = {}

    if a1 == nil then
        return v1
    end

    for i, j in a1 do
        if a2[j] ~= nil then
            table.insert(v1, j)
        end
    end

    return v1
end

local function filterOrderMap(a1, a2) -- Line: 211; upvalues: filterOrder (val); types: a1: table?, a2: table
    local v1, v2
    local v3 = {}

    if a1 == nil then
        return v3
    end

    for i, j in a1 do
        v1 = filterOrder(j.items, a2)

        if #v1 > 0 then
            v2 = table.clone(j)
            v2.items = v1
            v3[i] = v2
        end
    end

    return v3
end

local function pruneFeed(a1, a2)
    -- Line: 228
    -- upvalues: itemListFields (val), takeItems (val), filterOrder (val), filterOrderMap (val)
    -- types: a2: table
    local content_pools, input_data, input_data_2, kind, pool_id, sort_id, v1, v2, v3, v4, v5, v6, v7, v8, value
    local v9 = {}
    local v10 = {}
    local v11 = {}
    local v12 = {}

    if a1.entry_order ~= nil then
        for i, j in a1.entry_order do
            if not v12[j] then
                v12[j] = true
                table.insert(v11, j)
            end
        end
    end

    local v13 = {}

    for k in a1.entry_map do
        if not v12[k] then
            v12[k] = true
            table.insert(v13, k)
        end
    end

    table.sort(v13)

    for n, m in v13 do
        table.insert(v11, m)
    end

    local v14 = nil
    local v15 = nil

    for i5, i6 in v11, v14, v15 do
        v1 = a1.entry_map[i6]

        if v1 ~= nil then
            input_data = v1.input_data
            kind = if input_data == nil then nil else input_data.kind
            value = if kind == nil then nil else kind.value

            if type(value) == "table" then
                pool_id = value.pool_id
                v2 = if type(pool_id) ~= "string" then nil else if pool_id == "" then nil else pool_id
                v3 = itemListFields(value)

                if v2 ~= nil then
                    sort_id = value.sort_id

                    if sort_id == nil or sort_id == "" then
                        warn((("Home SDUI cache entry \"%*\" has no sort_id; using its identifier"):format(i6)))

                        v5 = i6
                    else
                        v5 = tostring(sort_id)
                    end

                    v4 = a2[v5]

                    if v4 ~= nil then
                        v5 = table.clone(value)

                        if v2 == nil then
                            for i7, i8 in v3 do
                                v8 = takeItems(value[i8], (math.max(v4.cap - v4.count, 0)))
                                v4.count = v4.count + #v8
                                v5[i8] = v8
                            end

                            v6 = table.clone(v1)
                            input_data_2 = v1.input_data
                            v7 = table.clone(input_data_2)
                            v7.kind = {type = input_data_2.kind.type, value = v5}
                            v6.input_data = v7
                            v9[i6] = v6
                        else
                            content_pools = a1.content_pools or {}
                            v6 = content_pools[v2]

                            if v6 ~= nil then
                                if v10[v2] == nil then
                                    v7 = table.clone(v6)
                                    v7.items = takeItems(v6.items, (math.max(v4.cap - v4.count, 0)))
                                    v4.count = v4.count + #v7.items
                                    v10[v2] = v7
                                end

                                v6 = table.clone(v1)
                                input_data_2 = v1.input_data
                                v7 = table.clone(input_data_2)
                                v7.kind = {type = input_data_2.kind.type, value = v5}
                                v6.input_data = v7
                                v9[i6] = v6
                            end
                        end
                    end
                elseif #v3 ~= 0 then
                    sort_id = value.sort_id

                    if sort_id == nil or sort_id == "" then
                        warn((("Home SDUI cache entry \"%*\" has no sort_id; using its identifier"):format(i6)))

                        v5 = i6
                    else
                        v5 = tostring(sort_id)
                    end

                    v4 = a2[v5]

                    if v4 ~= nil then
                        v5 = table.clone(value)

                        if v2 == nil then
                            for i9, i10 in v3 do
                                v8 = takeItems(value[i10], (math.max(v4.cap - v4.count, 0)))
                                v4.count = v4.count + #v8
                                v5[i10] = v8
                            end

                            v6 = table.clone(v1)
                            input_data_2 = v1.input_data
                            v7 = table.clone(input_data_2)
                            v7.kind = {type = input_data_2.kind.type, value = v5}
                            v6.input_data = v7
                            v9[i6] = v6
                        else
                            content_pools = a1.content_pools or {}
                            v6 = content_pools[v2]

                            if v6 ~= nil then
                                if v10[v2] == nil then
                                    v7 = table.clone(v6)
                                    v7.items = takeItems(v6.items, (math.max(v4.cap - v4.count, 0)))
                                    v4.count = v4.count + #v7.items
                                    v10[v2] = v7
                                end

                                v6 = table.clone(v1)
                                input_data_2 = v1.input_data
                                v7 = table.clone(input_data_2)
                                v7.kind = {type = input_data_2.kind.type, value = v5}
                                v6.input_data = v7
                                v9[i6] = v6
                            end
                        end
                    end
                end
            end
        end
    end

    if next(v9) == nil then
        return nil
    end

    local v16 = table.clone(a1)
    v16.entry_map = v9

    if a1.content_pools ~= nil then
        v16.content_pools = v10
    end

    if a1.entry_order ~= nil then
        v16.entry_order = filterOrder(a1.entry_order, v9)
    end

    if a1.entry_order_map ~= nil then
        v16.entry_order_map = filterOrderMap(a1.entry_order_map, v9)
    end

    return v16
end

local function pruneHydration(a1, a2) -- Line: 329; upvalues: u22 (val); types: a2: table
    local v1, v2, v3, v4, v5

    if a1 == nil then
        return nil
    end

    local v6 = table.clone(a1)
    local v7 = nil
    local v8 = nil

    for i, j in a1, v7, v8 do
        if type(j) == "table" then
            v4 = u22[i]
            v5 = {}
            v1 = nil
            v2 = nil

            for k, n in j, v1, v2 do
                if type(n) == "table" and a2[tostring(k)] then
                    v3 = table.clone(n)

                    if v4 ~= nil then
                        for m, i5 in v4 do
                            v3[i5] = nil
                        end
                    end

                    v5[k] = v3
                end
            end

            v6[i] = v5
        end
    end

    return v6
end

local function fillMissingTemplatesFromStore(a1)
    -- Line: 365
    -- upvalues: getSduiTemplateStore (val), AppPage (val), Parent (val)
    local v1
    local v2 = getSduiTemplateStore()
    local v3 = v2.getCachedRobloxComponentToTemplateId(AppPage.Home)

    if next(v3) == nil then
        return
    end

    local v4 = table.clone(
        a1.templates or {}
    )
    local TemplateEntry = require(Parent.ServiceContractsProto).apppageplatform.shared.template_entry.TemplateEntry

    for i, j in v3 do
        if v4[j] == nil then
            v1 = v2.getTemplate(j)

            if v1 ~= nil then
                v4[j] = (TemplateEntry.new({template = v1, roblox_component = i}))
            end
        end
    end

    a1.templates = v4
end

return {
    buildSduiHomePageCachePayload = function(a1)
        -- Line: 396
        -- upvalues: HomeOmniFeedCache (val), pruneFeed (val), collectReferencedKeys (val), pruneHydration (val)
        -- upvalues: fillMissingTemplatesFromStore (val)
        local input_data, input_data_2, kind, v1, v2, v3, value
        local v4 = HomeOmniFeedCache.getTopicIdToNumCacheItems()
        local v5 = {}
        local v6 = {}
        local page_entries = a1.page_entries or {}
        local v7 = nil
        local v8 = nil
        local v9 = a1

        for i, j in page_entries, v7, v8 do
            input_data = j.input_data
            kind = if input_data == nil then nil else input_data.kind
            value = if kind == nil then nil else kind.value
            v1 = false

            if type(value) == "table" then
                v1 = type(value.entry_map) == "table"
            end

            if v1 then
                v1 = pruneFeed(value, v4)

                if v1 ~= nil then
                    v2 = table.clone(j)
                    input_data_2 = j.input_data
                    v3 = table.clone(input_data_2)
                    v3.kind = {type = input_data_2.kind.type, value = v1}
                    v2.input_data = v3

                    table.insert(v6, v2)
                    collectReferencedKeys(v2, v5)
                end
            end
        end

        if #v6 == 0 then
            return nil
        end

        local v10 = table.clone(v9)
        v10.page_entries = v6
        v10.hydration_data = pruneHydration(v9.hydration_data, v5)
        v10.request_id = ""

        fillMissingTemplatesFromStore(v10)

        return v10
    end,
    serializeSduiHomePageCache = function(a1) -- Line: 441; upvalues: Parent (val)
        return require(Parent.ServiceContractsProto).proto.json.serializeBuffer(a1:encode())
    end,
    deserializeSduiHomePageCache = function(a1) -- Line: 447; upvalues: Parent (val); types: a1: string?
        if a1 == nil then
            return nil
        end

        local ServiceContractsProto = require(Parent.ServiceContractsProto)

        return ServiceContractsProto.apppageplatform.home.home_page.HomePageResponse.decode((ServiceContractsProto.proto.json.deserializeBuffer(a1)))
    end,
    getSduiHomePageItemsForSortId = function(a1)
        -- Line: 460
        -- upvalues: HomeOmniFeedCache (val), Parent (val), itemListFields (val)
        -- types: a1: string
        local content_pools, input_data, input_data_2, items, kind, kind_2, kind_3, pool_id, sort_id, v1, v2, v3, v4,
            v5, v6, v7, v8, v9, v10, v11, value, value_2, value_3
        local v12 = HomeOmniFeedCache.getCachedSduiHomePageData()

        if v12 ~= nil then
            local ServiceContractsProto = require(Parent.ServiceContractsProto)
            v2 = ServiceContractsProto.apppageplatform.home.home_page.HomePageResponse.decode((ServiceContractsProto.proto.json.deserializeBuffer(v12)))
        else
            v2 = nil
        end

        if v2 == nil then
            return nil
        end

        local v13 = nil
        local v14 = nil

        for i, j in v2.page_entries, v13, v14 do
            input_data = j.input_data
            kind = if input_data == nil then nil else input_data.kind
            value = if kind == nil then nil else kind.value
            v10 = false

            if type(value) == "table" then
                v10 = type(value.entry_map) == "table"
            end

            if v10 then
                v11 = nil
                v3 = nil

                for k, n in value.entry_map, v11, v3 do
                    input_data_2 = n.input_data
                    kind_2 = if input_data_2 == nil then nil else input_data_2.kind
                    value_2 = if kind_2 == nil then nil else kind_2.value

                    if type(value_2) == "table" then
                        pool_id = value_2.pool_id
                        v4 = if type(pool_id) ~= "string" then
                            nil
                        else
                            if pool_id == "" then nil else pool_id
                        v5 = itemListFields(value_2)

                        if v4 == nil and #v5 == 0 then
                            continue
                        end

                        sort_id = value_2.sort_id

                        if sort_id == nil or sort_id == "" then
                            warn((("Home SDUI cache entry \"%*\" has no sort_id; using its identifier"):format(k)))

                            v6 = k
                        else
                            v6 = tostring(sort_id)
                        end

                        if v6 == v1 then
                            if v4 == nil then
                                return value_2[v5[1]]
                            end

                            v6 = {}
                            content_pools = value.content_pools or {}
                            v7 = content_pools[v4] or {}
                            items = v7.items or {}
                            v8 = nil
                            v9 = nil

                            for m, i5 in items, v8, v9 do
                                kind_3 = if i5 == nil then nil else i5.kind
                                value_3 = if kind_3 == nil then nil else kind_3.value

                                if value_3 ~= nil then
                                    table.insert(v6, value_3)
                                end
                            end

                            return v6
                        end
                    end
                end
            end
        end

        return nil
    end,
}