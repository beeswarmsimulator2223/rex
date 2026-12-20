-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useConversationSearch
-- Decompile time: 13.51 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(Parent.DataHydration)

local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local GetConversationStore = require(AppChat.Stores.GetConversationStore)
local GetConversationSearchDataHydration = require(AppChat.Stores.GetConversationSearchDataHydration)
local u27 = {query = "", status = "Idle", items = {}}
local u28 = {query = "", pages = {}}

local function normalizeQuery(a1, a2) -- Line: 69; types: a1: string?, a2: boolean
    if a2 and a1 ~= nil then
        local v1 = string.match(a1, "^%s*(.-)%s*$") or ""
        local v2 = utf8.len(v1) or #v1

        if v2 < 1 then
            return ""
        end

        if v2 > 200 then
            local v3 = utf8.offset(v1, 201)

            if v3 ~= nil then
                return (string.sub(v1, 1, v3 - 1))
            end
        end

        return v1
    end

    return ""
end

return function(a1, a2, a3)
    -- Line: 90
    -- upvalues: GetConversationSearchDataHydration (val), GetConversationStore (val), normalizeQuery (val), React (val)
    -- upvalues: u28 (val), SignalsReact (val), Signals (val), u27 (val)
    -- types: a1: string?, a2: boolean?, a3: string?
    local u7 = GetConversationSearchDataHydration(false)
    local u10 = GetConversationStore(false)
    local u16 = normalizeQuery(a1, a2 ~= false)
    local u20, u21 = React.useState("")
    local v1 = {u16}

    React.useEffect(
        function() -- Line: 99; upvalues: u16 (val), u21 (val)
            if u16 == "" then
                u21("")
                return
            end

            local u7 = task.delay(
                0.15,
                function() -- Line: 106; upvalues: u21 (upval), u16 (upval)
                    u21(u16)
                end
            )

            return function() -- Line: 110; upvalues: u7 (val)
                task.cancel(u7)
            end
        end,
        v1
    )

    local u31, u32 = React.useState(u28)
    local u36 = SignalsReact.useSignalState(u7.getInvalidationGeneration)
    local v2 = {u20, u7, a3}

    React.useEffect(
        function() -- Line: 118; upvalues: u20 (val), u32 (val), u28 (upval), u7 (val), a3 (val)
            if u20 == "" then
                u32(u28)
                return
            end

            local v1 = u7.fetchPage(u20, nil, a3)

            if v1 == nil then
                u32({query = u20, pages = {}})
                return
            end

            u32({query = u20, pages = {{result = v1}}})
        end,
        v2
    )

    local u49 = React.useRef(u36)
    local v3 = {u31, u7, u36, a3}

    React.useEffect(
        function() -- Line: 135; upvalues: u49 (val), u36 (val), u31 (val), u7 (val), a3 (val)
            if u49.current == u36 then
                return
            end

            u49.current = u36

            for i, j in u31.pages do
                u7.fetchPage(u31.query, j.cursor, a3)
            end
        end,
        v3
    )

    v3 = {u31, u7, a3}
    local v4 = React.useCallback(
        function() -- Line: 145; upvalues: u31 (val), u7 (val), a3 (val), u32 (val)
            local pages = u31.pages
            local v1 = pages[#pages]

            if v1 == nil or v1.result.status(false) ~= "Ready" then
                return
            end

            local v2 = v1.result.data(false)
            local nextCursor = if v2 == nil then nil else v2.nextCursor

            if nextCursor == nil then
                return
            end

            local u21 = u7.fetchPage(u31.query, nextCursor, a3)

            if u21 == nil then
                return
            end

            u32(function(a1) -- Line: 166; upvalues: u31 (upval), u21 (val), nextCursor (val)
                if a1.query ~= u31.query then
                    return a1
                end

                local v1 = table.clone(a1.pages)
                table.insert(
                    v1,
                    {result = u21, cursor = nextCursor}
                )

                return {query = a1.query, pages = v1}
            end)
        end,
        v3
    )
    local v5 = {u31, u10}
    v3 = SignalsReact.useSignalState(
        (React.useMemo(
            function() -- Line: 176; upvalues: Signals (upval), u10 (val), u31 (val), u27 (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 177
                    -- upvalues: u10 (upval), u31 (upval), u27 (upval)
                    local function collectItems(a1_2)
                        -- Line: 178
                        -- upvalues: a1 (val), u10 (upval)
                        -- types: a1_2: table
                        local v1, v2
                        local v3 = {}
                        local v4 = {}
                        local v5 = nil
                        local v6 = nil

                        for i, j in a1_2, v5, v6 do
                            v1 = j.result.data(a1)

                            if v1 ~= nil and v1.matchedConversationIds ~= nil then
                                for k, n in v1.matchedConversationIds do
                                    if not v4[n] then
                                        v4[n] = true
                                        table.insert(v3, n)
                                    end
                                end
                            end
                        end

                        local v7 = {}

                        for m, i5 in v3 do
                            v2 = u10.getConversation(i5, a1)

                            if v2 ~= nil then
                                table.insert(v7, v2)
                            end
                        end

                        return v7
                    end

                    local pages = u31.pages

                    if u31.query ~= "" and #pages ~= 0 then
                        local v1 = pages[#pages]
                        local v2 = v1.result.data(a1)

                        return {
                            query = u31.query,
                            items = collectItems(pages),
                            status = v1.result.status(a1),
                            nextCursor = if v2 == nil then nil else v2.nextCursor,
                        }
                    end

                    return u27
                end)
            end,
            v5
        ))
    )
    v5 = {
        items = v3.items,
        status = v3.status,
        isActive = u16 ~= "",
        debouncedQuery = u20,
        isFetching = v3.status == "NotReady",
    }
    local v6 = false

    if u16 ~= "" then
        v6 = true

        if v3.query == u16 then
            v6 = true

            if v3.status ~= "NotReady" then
                v6 = v3.status == "Idle"
            end
        end
    end

    v5.isAwaitingResults = v6
    v5.hasError = v3.status == "Failed"
    v5.hasSearched = v3.query ~= ""
    v5.nextCursor = v3.nextCursor
    v5.loadNext = v4

    return v5
end