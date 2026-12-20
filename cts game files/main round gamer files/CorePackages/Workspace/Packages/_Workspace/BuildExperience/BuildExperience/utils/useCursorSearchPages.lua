-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.useCursorSearchPages
-- Decompile time: 21.94 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local DataHydration = require(Parent.DataHydration)
local Promise = require(Parent.Promise)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)

require(Parent.DataHydration.UniverseSearch)

local DataStatus = DataHydration.DataStatus
local useSignalState = SignalsReact.useSignalState
local u27 = {}

local function keyForSources(a1) -- Line: 69; types: a1: table?
    if a1 == nil then
        return nil
    end

    local v1 = table.create(#a1)

    for i, j in a1 do
        v1[i] = j.key
    end

    return table.concat(v1, ";")
end

local function firstPages(a1) -- Line: 81; types: a1: table?
    local v1 = {}

    for i in a1 or {} do
        table.insert(
            v1,
            {cursor = "", sourceIndex = i}
        )
    end

    return v1
end

local function isPageRequested(a1, a2) -- Line: 93; types: a1: table, a2: table
    for i, j in a1 do
        if j.sourceIndex == a2.sourceIndex and j.cursor == a2.cursor then
            return true
        end
    end

    return false
end

local function paramsForPage(a1, a2) -- Line: 102; types: a1: table, a2: string
    local v1 = table.clone(a1.params)
    v1.cursor = if a2 ~= "" then a2 else nil

    return v1
end

local function refreshFirstPages(a1, a2) -- Line: 108; upvalues: Promise (val); types: a2: table
    local refreshSearch, v1
    local v2 = table.create(#a2)

    for i, j in a2 do
        refreshSearch = a1.refreshSearch
        v1 = table.clone(j.params)
        v1.cursor = nil

        table.insert(v2, (refreshSearch(v1)))
    end

    return Promise.all(v2)
end

local function ignorePromiseRejection() -- Line: 116
end

return function(a1)
    -- Line: 118
    -- upvalues: React (val), firstPages (val), refreshFirstPages (val), ignorePromiseRejection (val), Signals (val)
    -- upvalues: DataStatus (val), u27 (val), useSignalState (val), Promise (val)
    -- types: a1: table
    local u22, u33, v1
    local searchStore = a1.searchStore
    local sources = a1.sources

    if sources ~= nil then
        v1 = table.create(#sources)

        for i, j in sources do
            v1[i] = j.key
        end

        u22 = table.concat(v1, ";")
    else
        u22 = nil
    end

    v1, u33 = React.useState({sourcesKey = u22, pages = firstPages(sources)})
    local u40 = v1

    if v1.sourcesKey ~= u22 then
        u40 = {sourcesKey = u22, pages = firstPages(sources)}
        u33(u40)
    end

    local v2 = {u40, searchStore, sources}
    local u56 = React.useMemo(
        function() -- Line: 137; upvalues: sources (val), u40 (ref), searchStore (val)
            local v1 = {}

            if sources ~= nil then
                local cursor, v2, v3
                local v4 = nil
                local v5 = nil

                for i, j in u40.pages, v4, v5 do
                    v3 = sources[j.sourceIndex]
                    cursor = j.cursor
                    v2 = table.clone(v3.params)
                    v2.cursor = if cursor ~= "" then cursor else nil

                    table.insert(v1, (searchStore.getSearch(v2)))
                end
            end

            return v1
        end,
        v2
    )
    local u61 = React.useRef({sources = sources, sourcesKey = u22})
    u61.current = {sources = sources, sourcesKey = u22}
    local u66 = React.useRef(u22)
    local u70 = React.useRef(nil)
    local v3 = {searchStore, u22}

    React.useEffect(
        function()
            -- Line: 157
            -- upvalues: u61 (val), u66 (val), u22 (val), refreshFirstPages (upval), searchStore (val), u70 (val)
            -- upvalues: ignorePromiseRejection (upval)
            local sources = u61.current.sources

            if sources == nil then
                u66.current = nil
                return
            end

            if u66.current == u22 then
                return
            end

            u66.current = u22
            local u10 = {sourcesKey = u22}
            u10.load = refreshFirstPages(searchStore, sources)
            u70.current = u10

            ;(u10.load:catch(ignorePromiseRejection)):finally(function() -- Line: 172; upvalues: u70 (upval), u10 (val)
                if u70.current == u10 then
                    u70.current = nil
                end
            end)
        end,
        v3
    )

    v3 = {u56, u40, sources}
    local u88 = useSignalState(
        (React.useMemo(
            function()
                -- Line: 179
                -- upvalues: Signals (upval), u40 (ref), sources (val), DataStatus (upval), u56 (val), u27 (upval)
                return Signals.createComputed(function(a1)
                    -- Line: 180
                    -- upvalues: u40 (upval), sources (upval), DataStatus (upval), u56 (upval), u27 (upval)
                    local data, lastPageIndex, lastResponse, nextCursor, v1, v2, v3, v4, v5, v6, v7, v8, v9
                    local pages = u40.pages
                    local v10 = {}
                    local v11 = {}

                    for i, j in sources or {} do
                        v11[i] = {newItemCount = 0, items = {}, seen = {}}
                    end

                    local v12 = false
                    local v13 = nil
                    local Ready = if #pages ~= 0 then DataStatus.NotReady else DataStatus.Ready
                    local v14 = 0
                    local v15 = nil
                    local v16 = nil
                    local v17 = a1

                    for k, n in u56, v15, v16 do
                        v1 = pages[k]
                        v2 = n.status(v17)
                        v3 = v1.cursor == ""

                        if v2 == DataStatus.NotReady then
                            v12 = v12 or not v3
                        elseif v2 ~= DataStatus.Failed then
                            if v3 then
                                v14 = v14 + 1
                            end
                        elseif not v3 then
                            v13 = v1
                        else
                            Ready = DataStatus.Failed
                        end

                        v4 = n.data(v17)

                        if v4 ~= nil then
                            v5 = v11[v1.sourceIndex]
                            v5.lastResponse = v4
                            v5.lastPageIndex = k
                            v6 = 0
                            data = v4.data or u27
                            v8 = nil
                            v9 = nil

                            for m, i5 in data, v8, v9 do
                                if not v5.seen[i5.id] then
                                    v5.seen[i5.id] = true
                                    v6 = v6 + 1
                                end

                                if not v10[i5.id] then
                                    v10[i5.id] = true
                                    table.insert(v5.items, i5)
                                end
                            end

                            v5.newItemCount = v6
                        end
                    end

                    if Ready ~= DataStatus.Failed and #pages > 0 and v14 == #(sources or {}) then
                        Ready = DataStatus.Ready
                    end

                    local v18 = {}
                    v15 = nil
                    local v19 = nil
                    local v20 = nil

                    for i6, i7 in v11, v19, v20 do
                        for i8, i9 in i7.items do
                            table.insert(v18, i9)
                        end

                        lastPageIndex = i7.lastPageIndex
                        lastResponse = i7.lastResponse
                        nextCursor = if lastResponse == nil then nil else lastResponse.nextCursor

                        if v15 == nil and lastPageIndex ~= nil then
                            if (u56[lastPageIndex].status(v17)) == DataStatus.Ready
                                and nextCursor ~= nil
                                and nextCursor ~= ""
                                and 0 < i7.newItemCount then
                                v7 = {sourceIndex = i6, cursor = nextCursor}

                                for i10, i11 in pages do
                                    if i11.sourceIndex == v7.sourceIndex
                                        and i11.cursor == v7.cursor then
                                        if false then
                                            v15 = {sourceIndex = i6, cursor = nextCursor}
                                        end

                                        break
                                    end
                                end

                                if true then
                                    v15 = {sourceIndex = i6, cursor = nextCursor}
                                end
                            end
                        end
                    end

                    return {
                        sourcesKey = u40.sourcesKey,
                        items = v18,
                        status = Ready,
                        nextPage = v15,
                        isLoadingMore = v12,
                        failedPage = v13,
                    }
                end)
            end,
            v3
        ))
    )
    local u92 = false

    if sources ~= nil then
        u92 = u88.sourcesKey ~= u22
    end

    local u96 = React.useRef({})
    local v4 = {u92, u88, searchStore, sources, u22}
    local v5 = React.useCallback(
        function()
            -- Line: 286
            -- upvalues: sources (val), u92 (val), u61 (val), u22 (val), u96 (val), searchStore (val)
            -- upvalues: ignorePromiseRejection (upval), u88 (val), u33 (val)
            if sources ~= nil and not u92 and u61.current.sourcesKey == u22 then
                local function loadPage(a1)
                    -- Line: 291
                    -- upvalues: u22 (upval), u96 (upval), sources (upval), searchStore (upval)
                    -- upvalues: ignorePromiseRejection (upval)
                    -- types: a1: table
                    local u7 = ("%*|%*|%*"):format(a1.sourceIndex, a1.cursor, u22)

                    if u96.current[u7] then
                        return
                    end

                    u96.current[u7] = true
                    local v1 = sources[a1.sourceIndex]
                    local cursor_2 = a1.cursor
                    local v2 = table.clone(v1.params)
                    v2.cursor = if cursor_2 ~= "" then cursor_2 else nil

                    searchStore.getSearch(v2)

                    ;((searchStore.refreshSearch(v2)):catch(ignorePromiseRejection)):finally(function()
                        -- Line: 300
                        -- upvalues: u96 (upval), u7 (val)
                        u96.current[u7] = nil
                    end)
                end

                local failedPage = u88.failedPage

                if failedPage ~= nil then
                    loadPage(failedPage)
                    return
                end

                local nextPage = u88.nextPage

                if not u88.isLoadingMore and nextPage ~= nil then
                    loadPage(nextPage)

                    u33(function(a1) -- Line: 317; upvalues: u22 (upval), nextPage (val)
                        if a1.sourcesKey == u22 then
                            local v1
                            local v2 = nextPage

                            for i, j in a1.pages do
                                if j.sourceIndex == v2.sourceIndex
                                    and j.cursor == v2.cursor then
                                    if true then
                                        return a1
                                    end

                                    v1 = table.clone(a1.pages)
                                    table.insert(v1, nextPage)

                                    return {sourcesKey = u22, pages = v1}
                                end
                            end

                            v1 = false

                            if not v1 then
                                v1 = table.clone(a1.pages)
                                table.insert(v1, nextPage)

                                return {sourcesKey = u22, pages = v1}
                            end
                        end

                        return a1
                    end)
                end
            end
        end,
        v4
    )
    local v6 = {searchStore}
    local v7 = React.useCallback(
        function()
            -- Line: 332
            -- upvalues: u61 (val), Promise (upval), u33 (val), firstPages (upval), u70 (val), refreshFirstPages (upval)
            -- upvalues: searchStore (val)
            local current = u61.current
            local sources = current.sources

            if sources == nil then
                return Promise.resolve()
            end

            u33({sourcesKey = current.sourcesKey, pages = firstPages(sources)})

            local current_2 = u70.current

            if current_2 ~= nil and current_2.sourcesKey == current.sourcesKey then
                return current_2.load
            end

            return refreshFirstPages(searchStore, sources)
        end,
        v6
    )
    v4 = {items = if not u92 then u88.items else u27}
    local NotReady = if sources ~= nil then
        if not u92 then u88.status else DataStatus.NotReady
    else
        DataStatus.NotReady
    v4.status = NotReady
    v4.isLoadingMore = u88.isLoadingMore
    v4.failedLoadMore = u88.failedPage ~= nil
    v4.refresh = v7
    v4.loadMore = v5

    return v4
end