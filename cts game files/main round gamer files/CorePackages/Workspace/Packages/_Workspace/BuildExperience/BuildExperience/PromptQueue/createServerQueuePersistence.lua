-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.PromptQueue.createServerQueuePersistence
-- Decompile time: 36.99 ms

local v1
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local HttpService = game:GetService("HttpService")

require(Parent.DataHydration.CreatorAgentChat)

local BuildAppStorage = require(BuildExperience.Storage.BuildAppStorage)
require(script.Parent.PromptQueueTypes)

local function entryKey(a1, a2) -- Line: 61; types: a1: number, a2: string
    return (("%*:%*"):format(a1, a2))
end

local function isFiniteNumber(a1) -- Line: 65
    local v1 = false

    if type(a1) == "number" then
        v1 = false

        if a1 == a1 then
            v1 = false

            if a1 > (-1 / 0) then
                v1 = a1 < (1 / 0)
            end
        end
    end

    return v1
end

local function isValidId(a1) -- Line: 69
    local v1 = false

    if type(a1) == "string" then
        v1 = false

        if #a1 >= 1 then
            v1 = false

            if #a1 <= 64 then
                v1 = string.match(a1, "^[%w_%-]+$") ~= nil
            end
        end
    end

    return v1
end

local function validString(a1, a2) -- Line: 76; types: a2: number
    if type(a1) == "string" and utf8.len(a1) ~= nil and utf8.len(a1) <= a2 then
        return a1
    end

    return nil
end

local function sanitizeImages(a1) -- Line: 83
    local uri, v1

    if type(a1) ~= "table" then
        return nil
    end

    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        if type(j) ~= "table" then
            v1 = nil
        else
            uri = j.uri
            v1 = if type(uri) ~= "string" or utf8.len(uri) == nil then
                nil
            else
                if not ((utf8.len(uri)) <= 20000) then nil else uri
        end

        if v1 ~= nil and v1 ~= "" and #v2 < 8 then
            table.insert(
                v2,
                {uri = v1}
            )
        end
    end

    if #v2 > 0 then
        return v2
    end

    return nil
end

local function sanitizeResources(a1) -- Line: 98
    local mimeType, mimeType_2, name, resource_2, text, type_2, uri, uri_2, v1, v2, v3, v4, v5, v6, v7

    if type(a1) ~= "table" then
        return nil
    end

    local v8 = {}
    local v9 = nil
    local v10 = nil

    for i, j in a1, v9, v10 do
        if type(j) == "table" and not (#v8 >= 16) then
            type_2 = j.type
            v5 = if type(type_2) ~= "string" or utf8.len(type_2) == nil then
                nil
            else
                if not ((utf8.len(type_2)) <= 100) then nil else type_2

            if v5 == "resource_link" then
                uri = j.uri
                v6 = if type(uri) ~= "string" or utf8.len(uri) == nil then
                    nil
                else
                    if not ((utf8.len(uri)) <= 20000) then nil else uri

                if v6 ~= nil then
                    v2 = {type = v5, uri = v6}
                    name = j.name
                    v2.name = (if type(name) ~= "string" or utf8.len(name) == nil then
                        nil
                    else
                        if not ((utf8.len(name)) <= 20000) then nil else name)
                        or v6
                    mimeType = j.mimeType
                    v2.mimeType = if type(mimeType) ~= "string" or utf8.len(mimeType) == nil then
                        nil
                    else
                        if not ((utf8.len(mimeType)) <= 200) then nil else mimeType

                    table.insert(v8, v2)
                end
            elseif v5 == "resource" and type(j.resource) == "table" then
                resource_2 = j.resource
                uri_2 = resource_2.uri
                v7 = if type(uri_2) ~= "string" or utf8.len(uri_2) == nil then
                    nil
                else
                    if not ((utf8.len(uri_2)) <= 20000) then nil else uri_2
                text = resource_2.text
                v1 = if type(text) ~= "string" or utf8.len(text) == nil then
                    nil
                else
                    if not ((utf8.len(text)) <= 40000) then nil else text

                if v7 ~= nil and v1 ~= nil then
                    v3 = {type = v5}
                    v4 = {uri = v7, text = v1}
                    mimeType_2 = resource_2.mimeType
                    v4.mimeType = if type(mimeType_2) ~= "string"
                        or utf8.len(mimeType_2) == nil then
                        nil
                    else
                        if not ((utf8.len(mimeType_2)) <= 200) then nil else mimeType_2
                    v3.resource = v4

                    table.insert(v8, v3)
                end
            end
        end
    end

    if #v8 > 0 then
        return v8
    end

    return nil
end

local function sanitizeOp(a1) -- Line: 135; upvalues: sanitizeImages (val), sanitizeResources (val)
    local v1

    if type(a1) ~= "table" then
        return nil
    end

    local op = a1.op

    if op == "add" then
        local item = a1.item

        if type(item) == "table" then
            local id = item.id
            local v2 = false

            if type(id) == "string" then
                v2 = false

                if #id >= 1 then
                    v2 = false

                    if #id <= 64 then
                        v2 = string.match(id, "^[%w_%-]+$") ~= nil
                    end
                end
            end

            if v2 then
                if item.text == nil then
                    v2 = nil
                else
                    local text = item.text
                    v2 = if type(text) ~= "string" or utf8.len(text) == nil then
                        nil
                    else
                        if not ((utf8.len(text)) <= 100000) then nil else text
                end

                if item.text ~= nil and v2 == nil then
                    return nil
                end

                local v3 = sanitizeImages(item.images)
                local v4 = sanitizeResources(item.resources)

                if v2 ~= nil and v2 ~= "" then
                    if v3 ~= nil then
                        for i, j in v3 do
                            table.insert(
                                {},
                                {uri = j.uri}
                            )
                        end
                    end

                    return {
                        op = "add",
                        item = {id = item.id, text = v2, resources = v4, images = nil},
                    }
                end

                if v3 == nil and v4 == nil then
                    return nil
                end

                if v3 ~= nil then
                    for k, n in v3 do
                        table.insert(
                            {},
                            {uri = n.uri}
                        )
                    end
                end

                return {op = "add", item = {id = item.id, text = v2, resources = v4, images = nil}}
            end
        end

        return nil
    end

    if op == "remove" then
        local id_2 = a1.id
        v1 = false

        if type(id_2) == "string" then
            v1 = false

            if #id_2 >= 1 then
                v1 = false

                if #id_2 <= 64 then
                    v1 = string.match(id_2, "^[%w_%-]+$") ~= nil
                end
            end
        end

        if v1 then
            return {op = "remove", id = a1.id}
        end

        return nil
    end

    if op ~= "move" then
        if op == "pause" then
            if a1.reason ~= "failed" and a1.reason ~= "stopped" then
                return nil
            end

            return {op = "pause", reason = a1.reason}
        end

        if op == "resume" then
            return {op = "resume"}
        end

        return nil
    end

    local id_3 = a1.id
    v1 = false

    if type(id_3) == "string" then
        v1 = false

        if #id_3 >= 1 then
            v1 = false

            if #id_3 <= 64 then
                v1 = string.match(id_3, "^[%w_%-]+$") ~= nil
            end
        end
    end

    if v1 then
        local toIndex = a1.toIndex
        v1 = false

        if type(toIndex) == "number" then
            v1 = false

            if toIndex == toIndex then
                v1 = false

                if toIndex > (-1 / 0) then
                    v1 = toIndex < (1 / 0)
                end
            end
        end

        if v1 and 1 <= a1.toIndex and a1.toIndex <= 1000 then
            return {op = "move", id = a1.id, toIndex = math.floor(a1.toIndex)}
        end
    end

    return nil
end

local function sanitizeOutbox(a1, a2, a3) -- Line: 182; upvalues: sanitizeOp (val); types: a2: number, a3: number
    local addedAtMs, v1, v2, v3, v4, v5
    local v6 = {}

    if type(a1) ~= "table" then
        return v6, 0
    end

    local v7 = math.min(#a1, 200)
    local v8 = 0 + (#a1 - v7)
    local v9 = {}

    for i = 1, v7 do
        v2 = a1[i]
        v3 = if type(v2) ~= "table" then nil else sanitizeOp(v2.op)

        if v3 == nil or type(v2.key) ~= "string" or v2.key == "" then
            v8 = v8 + 1
        else
            v4 = #v2.key

            if v4 > 100 or v9[v2.key] then
                v8 = v8 + 1
            else
                addedAtMs = v2.addedAtMs
                v4 = false

                if type(addedAtMs) == "number" then
                    v4 = false

                    if addedAtMs == addedAtMs then
                        v4 = false

                        if addedAtMs > (-1 / 0) then
                            v4 = addedAtMs < (1 / 0)
                        end
                    end
                end

                if not v4 then
                    v8 = v8 + 1
                elseif not (v5 < v1 - v2.addedAtMs) then
                    v9[v2.key] = true
                    table.insert(
                        v6,
                        {
                            key = v2.key,
                            op = v3,
                            optimistic = v2.optimistic == true,
                            addedAtMs = v2.addedAtMs,
                            attempted = if v2.attempted ~= true then nil else true,
                        }
                    )
                else
                    v8 = v8 + 1
                end
            end
        end
    end

    return v6, v8
end

local function dropNewest(a1) -- Line: 223; types: a1: table
    local id, op, op_2, v1, v2

    for i = #a1, 1, -1 do
        op = a1[i].op

        if op.op == "add" then
            id = op.item.id
            v2 = 0

            for j = #a1, 1, -1 do
                op_2 = a1[j].op

                if op_2.op == "add" then
                    v1 = true

                    if op_2.item.id ~= id then
                        if op_2.op == "remove" then
                            v1 = op_2.id == id
                        else
                            v1 = false

                            if op_2.op == "move" then
                                v1 = op_2.id == id
                            end
                        end
                    end
                elseif op_2.op == "remove" then
                    v1 = op_2.id == id
                else
                    v1 = false

                    if op_2.op == "move" then
                        v1 = op_2.id == id
                    end
                end

                if v1 then
                    table.remove(a1, j)

                    v2 = v2 + 1
                end
            end

            return v2
        end
    end

    table.remove(a1)

    return 1
end

return function(a1)
    -- Line: 245
    -- upvalues: HttpService (val), BuildAppStorage (val), sanitizeOutbox (val), dropNewest (val)
    -- types: a1: table
    local v1
    local appStorageService = a1.appStorageService

    if not appStorageService then
        appStorageService = game:GetService("AppStorageService")
    end

    local enabled = if a1.enabled == nil then
        game:GetEngineFeature("BuildAppStorageKey")
    else
        a1.enabled
    local nowMs = a1.nowMs

    if not nowMs then
        function nowMs() -- Line: 248
            return DateTime.now().UnixTimestampMillis
        end
    end

    local u20 = a1.expiryMs or 86400000
    local u22 = a1.maxEntries or 8
    local u24 = a1.maxEntryBytes or 48000
    local encode = a1.encode

    if not encode then
        function encode(a1) -- Line: 254; upvalues: HttpService (upval)
            return HttpService:JSONEncode(a1)
        end
    end

    local decode = a1.decode

    if not decode then
        function decode(a1) -- Line: 257; upvalues: HttpService (upval); types: a1: string
            return HttpService:JSONDecode(a1)
        end
    end

    local log = a1.log

    if not log then
        function log(a1) -- Line: 260; types: a1: string
        end
    end

    local u42 = ("%*:%*"):format(a1.userId, a1.sessionId)

    local function readAll() -- Line: 264; upvalues: appStorageService (val), BuildAppStorage (upval), decode (val)
        local success, err = pcall(function()
            -- Line: 265
            -- upvalues: appStorageService (upval), BuildAppStorage (upval)
            return appStorageService:GetItem(BuildAppStorage.STORAGE_KEY)
        end)

        if not success then
            return nil, "read_error"
        end

        if type(err) == "string" and err ~= "" then
            local success_2, err_2 = pcall(decode, err)

            if success_2 and type(err_2) == "table" then
                return err_2, nil
            end

            return nil, "malformed"
        end

        return {}, nil
    end

    local function readEntry() -- Line: 281; upvalues: enabled (val), readAll (val), u42 (val)
        if not enabled then
            return nil
        end

        local v1 = readAll()

        if v1 == nil then
            return nil
        end

        local serverPromptQueues = v1.serverPromptQueues
        local v2 = if type(serverPromptQueues) ~= "table" then nil else serverPromptQueues[u42]

        if type(v2) == "table" then
            return v2
        end

        return nil
    end

    local function pruneEntries(a1, a2) -- Line: 294; upvalues: u20 (val), u22 (val); types: a1: table, a2: number
        local savedAtMs, v1
        local v2 = {}
        local v3 = nil
        local v4 = nil

        for i, j in a1, v3, v4 do
            savedAtMs = if type(j) ~= "table" then nil else j.savedAtMs
            v1 = false

            if type(savedAtMs) == "number" then
                v1 = false

                if savedAtMs == savedAtMs then
                    v1 = false

                    if savedAtMs > (-1 / 0) then
                        v1 = savedAtMs < (1 / 0)
                    end
                end
            end

            if not v1 then
                v5[i] = nil
            elseif not (u20 < v6 - savedAtMs) then
                table.insert(
                    v2,
                    {key = i, savedAtMs = savedAtMs}
                )
            else
                v5[i] = nil
            end
        end

        table.sort(
            v2,
            function(a1, a2) -- Line: 304
                return a2.savedAtMs < a1.savedAtMs
            end
        )

        v4 = u22 + 1
        local v7 = #v2

        for k = v4, v7 do
            v5[v2[k].key] = nil
        end
    end

    local function update(a1)
        -- Line: 314
        -- upvalues: enabled (val), readAll (val), log (val), u42 (val), nowMs (val), pruneEntries (val), encode (val)
        -- upvalues: appStorageService (val), BuildAppStorage (upval)
        -- types: a1: function
        local serverPromptQueues_2, v1

        if not enabled then
            return false
        end

        local v2, v3 = readAll()

        if v2 == nil then
            log((("[ServerQueue] save failed reason=%*"):format(v3 or "read_error")))
            return false
        end

        local v4 = (if type(v2.serverPromptQueues) ~= "table" then {} else v2.serverPromptQueues)[u42]

        if not a1(
            if type(v4) ~= "table" then {} else v4
        ) then
            return true
        end

        local v5 = nowMs()
        v1.savedAtMs = v5
        local v6 = false

        if type(v1.outbox) == "table" then
            v6 = #v1.outbox > 0
        end

        serverPromptQueues_2[u42] = if not v6 then nil else v1
        pruneEntries(serverPromptQueues_2, v5)

        v2.serverPromptQueues = if next(serverPromptQueues_2) == nil then nil else serverPromptQueues_2
        local success, err = pcall(encode, v2)

        if success and type(err) == "string" then
            if pcall(function() -- Line: 340; upvalues: appStorageService (upval), BuildAppStorage (upval), err (val)
                appStorageService:SetItem(BuildAppStorage.STORAGE_KEY, err)
                appStorageService:Flush()
            end) then
                return true
            end

            log("[ServerQueue] save failed reason=write_error")

            return false
        end

        log("[ServerQueue] save failed reason=encode")

        return false
    end

    local function entrySize(a1) -- Line: 351; upvalues: encode (val); types: a1: table
        local success, err = pcall(encode, a1)

        if success and type(err) == "string" then
            return #err
        end

        return (1 / 0)
    end

    local u75 = {}

    return {
        load = function()
            -- Line: 365
            -- upvalues: enabled (val), readAll (val), u42 (val), sanitizeOutbox (upval), nowMs (val), u20 (val)
            -- upvalues: log (val), u75 (val)
            local v1, v2, v3

            if enabled then
                v2 = readAll()

                if v2 ~= nil then
                    local serverPromptQueues = v2.serverPromptQueues
                    local v4 = if type(serverPromptQueues) ~= "table" then
                        nil
                    else
                        serverPromptQueues[u42]
                    v1 = if type(v4) ~= "table" then nil else v4
                else
                    v1 = nil
                end
            else
                v1 = nil
            end

            if v1 == nil then
                return {}
            end

            v2, v3 = sanitizeOutbox(v1.outbox, nowMs(), u20)

            if v3 > 0 then
                log((("[ServerQueue] outbox restore dropped=%*"):format(v3)))
            end

            for i, j in v2 do
                u75[j.key] = true
            end

            return v2
        end,
        save = function(a1)
            -- Line: 379
            -- upvalues: update (val), sanitizeOutbox (upval), nowMs (val), u20 (val), u75 (val), encode (val)
            -- upvalues: u24 (val), dropNewest (upval), log (val)
            -- types: a1: table
            update(function(a1_2)
                -- Line: 380
                -- upvalues: a1 (val), sanitizeOutbox (upval), nowMs (upval), u20 (upval), u75 (upval), encode (upval)
                -- upvalues: u24 (upval), dropNewest (upval), log (upval)
                local err, success
                local v1 = table.clone(a1)

                for i, j in (sanitizeOutbox(a1_2.outbox, nowMs(), u20)) do
                    if not u75[j.key] then
                        table.insert(v1, j)
                    end
                end

                for k, n in a1 do
                    u75[n.key] = true
                end

                local u30 = {}

                for m, i5 in v1 do
                    u30[i5] = m
                end

                table.sort(
                    v1,
                    function(a1, a2) -- Line: 396; upvalues: u30 (val)
                        if a1.addedAtMs ~= a2.addedAtMs then
                            return a1.addedAtMs < a2.addedAtMs
                        end

                        return u30[a1] < u30[a2]
                    end
                )

                local v2 = {}
                local v3 = nil

                for i6, i7 in v1, v3 do
                    table.insert(
                        v2,
                        {
                            key = i7.key,
                            op = i7.op,
                            optimistic = i7.optimistic,
                            addedAtMs = i7.addedAtMs,
                            attempted = i7.attempted,
                        }
                    )
                end

                a1_2.outbox = v2
                local v4 = 0
                local v5 = a1_2

                while #v2 > 0 do
                    success, err = pcall(encode, v5)
                    v3 = if not success then (1 / 0) else if type(err) ~= "string" then (1 / 0) else #err

                    if not (u24 < v3) then
                        break
                    end

                    v4 = v4 + dropNewest(v2)
                end

                if v4 > 0 then
                    log((("[ServerQueue] outbox too large for storage, not saved=%*"):format(v4)))
                end

                if #v2 == 0 then
                    v5.outbox = nil
                end

                return true
            end)
        end,
    }
end