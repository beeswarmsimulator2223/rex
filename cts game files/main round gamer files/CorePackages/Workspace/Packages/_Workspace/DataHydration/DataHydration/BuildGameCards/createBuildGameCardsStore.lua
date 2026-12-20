-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.BuildGameCards.createBuildGameCardsStore
-- Decompile time: 15.04 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(Parent.HttpClient)

local Signals = require(Parent.Signals)
local SignalsUtils = require(Parent.SignalsUtils)
local requestBuildGameCards = require(DataHydration.CreatorAgentChat.BuildGameCards.requestBuildGameCards)
local BuildGameCardsStatus = (require(script.Parent.BuildGameCardsStoreTypes)).BuildGameCardsStatus

return function(a1)
    -- Line: 34
    -- upvalues: requestBuildGameCards (val), BuildGameCardsStatus (val), SignalsUtils (val), Signals (val)
    local u2 = a1

    if not u2 then
        u2 = {}
    end

    local requestGameCards = if u2.requestGameCards == nil then
        requestBuildGameCards
    else
        u2.requestGameCards
    local u7 = 0
    local u12, u13 = SignalsUtils.createSessionScopedSignal(function()
        -- Line: 41
        -- upvalues: u7 (ref), BuildGameCardsStatus (upval)
        u7 = u7 + 1
        return {isLoadingMore = false, sessionId = u7, cards = {}, status = BuildGameCardsStatus.Idle}
    end)
    local v1 = Signals.createComputed(function(a1) -- Line: 57; upvalues: u12 (val)
        return u12(a1).cards
    end)
    local v2 = Signals.createComputed(function(a1) -- Line: 60; upvalues: u12 (val)
        return u12(a1).status
    end)
    local v3 = Signals.createComputed(function(a1) -- Line: 63; upvalues: u12 (val)
        return u12(a1).isLoadingMore
    end)
    local v4 = Signals.createComputed(function(a1) -- Line: 66; upvalues: u12 (val)
        local v1 = u12(a1)
        local v2 = false

        if v1.cursor ~= nil then
            v2 = v1.seed ~= nil
        end

        return v2
    end)
    local v5 = Signals.createComputed(function(a1) -- Line: 70; upvalues: u12 (val)
        return u12(a1).seed
    end)
    local v6 = Signals.createComputed(function(a1) -- Line: 73; upvalues: u12 (val)
        return u12(a1).cursor
    end)
    local u38 = nil
    local u39 = 0

    local function cancel() -- Line: 80; upvalues: u39 (ref), u38 (ref)
        u39 = u39 + 1

        if u38 ~= nil then
            local v1 = u38
            u38 = nil

            v1()
        end
    end

    local function startRequest(a1, a2)
        -- Line: 89
        -- upvalues: u39 (ref), u38 (ref), u12 (val), requestGameCards (val), u2 (val), Signals (upval)
        -- types: a2: function
        u39 = u39 + 1

        if u38 ~= nil then
            local v1 = u38
            u38 = nil

            v1()
        end

        local u9 = u39
        local sessionId = u12(false).sessionId
        local u26 = requestGameCards({
            limit = a1.limit,
            seed = a1.seed,
            cursor = a1.cursor,
            url = u2.url,
            network = u2.network,
            getAuthHeaders = u2.getAuthHeaders,
        })
        local u27 = false
        local u28 = nil

        local function cleanup() -- Line: 105; upvalues: u28 (ref), u26 (val)
            if u28 ~= nil then
                local v1 = u28
                u28 = nil

                v1()
            end

            u26.dispose()
        end

        local function settle(a1)
            -- Line: 114
            -- upvalues: u27 (ref), u9 (val), u39 (upval), u38 (upval), u28 (ref), u26 (val), u12 (upval)
            -- upvalues: sessionId (val), a2 (val)
            if not u27 and a1.status ~= "pending" then
                u27 = true

                if u9 == u39 then
                    u38 = nil
                end

                if u28 ~= nil then
                    local v1 = u28
                    u28 = nil

                    v1()
                end

                u26.dispose()

                if u9 == u39 and u12(false).sessionId == sessionId then
                    a2(a1)
                end
            end
        end

        local v2 = u26.state(false)

        if v2.status == "pending" then
            function u38() -- Line: 135; upvalues: u27 (ref), u28 (ref), u26 (val)
                u27 = true

                if u28 ~= nil then
                    local v1 = u28
                    u28 = nil

                    v1()
                end

                u26.dispose()
            end

            u28 = (Signals.createEffect(function(a1)
                -- Line: 139
                -- upvalues: u26 (val), u27 (ref), u9 (val), u39 (upval), u38 (upval), u28 (ref), u12 (upval)
                -- upvalues: sessionId (val), a2 (val)
                local v1 = u26.state(a1)

                if not u27 then
                    if v1.status == "pending" then
                        return
                    end

                    u27 = true

                    if u9 == u39 then
                        u38 = nil
                    end

                    if u28 ~= nil then
                        local v2 = u28
                        u28 = nil

                        v2()
                    end

                    u26.dispose()

                    if u9 == u39 then
                        if u12(false).sessionId ~= sessionId then
                            return
                        end

                        a2(v1)
                    end
                end
            end))

            return
        end

        if not u27 and v2.status ~= "pending" then
            u27 = true

            if u9 == u39 then
                u38 = nil
            end

            if u28 ~= nil then
                local v3 = u28
                u28 = nil

                v3()
            end

            u26.dispose()

            if u9 == u39 and u12(false).sessionId == sessionId then
                a2(v2)
            end
        end
    end

    local function fetchInitialPage(a1)
        -- Line: 144
        -- upvalues: u12 (val), u13 (val), BuildGameCardsStatus (upval), startRequest (val)
        local limit = if a1 == nil then nil else a1.limit
        local onSettled = if a1 == nil then nil else a1.onSettled
        local v1 = u12(false)

        u13({
            isLoadingMore = false,
            sessionId = v1.sessionId,
            cards = {},
            status = BuildGameCardsStatus.Loading,
            pageLimit = limit,
        })

        startRequest(
            {limit = limit},
            function(a1)
                -- Line: 159
                -- upvalues: u12 (upval), u13 (upval), BuildGameCardsStatus (upval), limit (val), onSettled (val)
                local v1 = u12(false)
                local result = a1.result

                if a1.status == "succeeded" and result ~= nil then
                    u13({
                        isLoadingMore = false,
                        sessionId = v1.sessionId,
                        cards = result.gameCards,
                        status = BuildGameCardsStatus.Succeeded,
                        seed = result.seed,
                        cursor = result.cursor,
                        pageLimit = limit,
                    })

                    if onSettled == nil then
                        return
                    end

                    onSettled(true, result)

                    return
                end

                u13({
                    isLoadingMore = false,
                    sessionId = v1.sessionId,
                    cards = {},
                    status = BuildGameCardsStatus.Failed,
                    pageLimit = limit,
                })

                if onSettled ~= nil then
                    onSettled(false, nil)
                end
            end
        )
    end

    local function reset()
        -- Line: 279
        -- upvalues: u39 (ref), u38 (ref), u12 (val), u13 (val), BuildGameCardsStatus (upval)
        u39 = u39 + 1

        if u38 ~= nil then
            local v1 = u38
            u38 = nil

            v1()
        end

        u13({
            isLoadingMore = false,
            sessionId = (u12(false)).sessionId,
            cards = {},
            status = BuildGameCardsStatus.Idle,
        })
    end

    return {
        getCards = v1,
        getStatus = v2,
        getIsLoadingMore = v3,
        getHasMore = v4,
        getSeed = v5,
        getCursor = v6,
        ensureLoaded = function(a1) -- Line: 192; upvalues: u12 (val), BuildGameCardsStatus (upval), fetchInitialPage (val)
            local status = u12(false).status

            if status ~= BuildGameCardsStatus.Loading and status ~= BuildGameCardsStatus.Succeeded then
                fetchInitialPage(a1)
                return true
            end

            return false
        end,
        fetchInitialPage = fetchInitialPage,
        loadNextPage = function(a1) -- Line: 201; upvalues: u12 (val), BuildGameCardsStatus (upval), u13 (val), startRequest (val)
            local v1 = u12(false)

            if v1.status == BuildGameCardsStatus.Succeeded
                and not v1.isLoadingMore
                and v1.seed ~= nil
                and v1.cursor ~= nil then
                local limit = if a1 == nil then
                    v1.pageLimit
                else
                    if a1.limit == nil then v1.pageLimit else a1.limit
                local onSettled = if a1 == nil then nil else a1.onSettled
                local seed = v1.seed
                local cursor = v1.cursor

                u13({
                    isLoadingMore = true,
                    sessionId = v1.sessionId,
                    cards = v1.cards,
                    status = BuildGameCardsStatus.Succeeded,
                    seed = seed,
                    cursor = cursor,
                    pageLimit = v1.pageLimit,
                })

                startRequest(
                    {limit = limit, seed = seed, cursor = cursor},
                    function(a1)
                        -- Line: 231
                        -- upvalues: u12 (upval), u13 (upval), BuildGameCardsStatus (upval), onSettled (val)
                        local v1 = u12(false)
                        local result = a1.result

                        if a1.status == "succeeded" and result ~= nil then
                            local cards = v1.cards

                            if #result.gameCards > 0 then
                                cards = table.clone(v1.cards)

                                for i, j in result.gameCards do
                                    table.insert(cards, j)
                                end
                            end

                            u13({
                                isLoadingMore = false,
                                sessionId = v1.sessionId,
                                cards = cards,
                                status = BuildGameCardsStatus.Succeeded,
                                seed = result.seed,
                                cursor = result.cursor,
                                pageLimit = v1.pageLimit,
                            })

                            if onSettled == nil then
                                return
                            end

                            onSettled(true, result)

                            return
                        end

                        local statusCode = if a1.response == nil then
                            nil
                        else
                            a1.response.statusCode
                        local v2 = false

                        if statusCode ~= nil then
                            v2 = false

                            if statusCode >= 400 then
                                v2 = false

                                if statusCode < 500 then
                                    v2 = false

                                    if statusCode ~= 408 then
                                        v2 = statusCode ~= 429
                                    end
                                end
                            end
                        end

                        u13({
                            isLoadingMore = false,
                            sessionId = v1.sessionId,
                            cards = v1.cards,
                            status = BuildGameCardsStatus.Succeeded,
                            seed = v1.seed,
                            cursor = if not v2 then v1.cursor else nil,
                            pageLimit = v1.pageLimit,
                        })

                        if onSettled ~= nil then
                            onSettled(false, nil)
                        end
                    end
                )

                return true
            end

            return false
        end,
        reset = reset,
        dispose = reset,
    }
end