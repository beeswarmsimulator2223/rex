-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.ChatSession.historyLoader
-- Decompile time: 26.82 ms

require(script.Parent.Parent.types)

local sessionHistoryMerge = require(script.Parent.Parent.sessionHistoryMerge)
local constants = require(script.Parent.constants)
local historyPageUtils = require(script.Parent.historyPageUtils)

require(script.Parent.sessionDeps)

return {
    createHistoryLoader = function(a1, a2)
        -- Line: 47
        -- upvalues: historyPageUtils (val), sessionHistoryMerge (val), constants (val)
        -- types: a1: table
        local u2 = 0
        local u3 = nil
        local u4 = nil

        local function isRefreshGenerationStale(a1_2) -- Line: 52; upvalues: a1 (val); types: a1_2: number
            return a1_2 ~= a1.getRefreshGeneration()
        end

        local function clearHistoryLoadInFlightIfOwned(a1_2)
            -- Line: 56
            -- upvalues: u3 (ref), a1 (val)
            -- types: a1_2: string
            if u3 == a1_2 then
                a1.setHistoryLoadInFlight(false)

                u3 = nil
            end
        end

        local function tryAcquireHistoryLoad(a1_2) -- Line: 63; upvalues: a1 (val), u3 (ref); types: a1_2: string
            if a1.getHistoryLoadInFlight() then
                if u3 == a1_2 then
                    return false
                end

                a1.setHistoryLoadInFlight(false)

                u3 = nil
            end

            u3 = a1_2
            a1.setHistoryLoadInFlight(true)

            return true
        end

        local function loadHistoryPage(a1_2, a2_2, a3)
            -- Line: 76
            -- upvalues: a2 (val), a1 (val), historyPageUtils (upval)
            -- types: a1_2: string, a2_2: string?, a3: function
            local v1

            if a2 == nil then
                local v2 = a1.deps.sessionLoad(
                    a1_2,
                    {historyPageToken = a2_2}
                )
                v1 = historyPageUtils.awaitRequestStateCancelled(v2.state, a3)
            else
                v1 = a2(a1_2, a2_2, a3, (1 / 0))
            end

            if not a3() and v1.status == "succeeded" then
                if a2_2 == nil and a2 == nil then
                    a1.onInitialSessionLoad(a1_2, v1.result)
                end

                return true, (historyPageUtils.getSessionLoadHistory(v1.result)),
                    historyPageUtils.getNextHistoryPageToken(v1.result)
            end

            return false, {}, nil
        end

        local function isSessionLoadStale(a1_2, a2, a3)
            -- Line: 100
            -- upvalues: a1 (val)
            -- types: a1_2: string, a2: number, a3: function
            local v1 = a3()

            if not v1 then
                v1 = true

                if a1.getCasSessionId() == a1_2 then
                    v1 = a2 ~= a1.getRefreshGeneration()
                end
            end

            return v1
        end

        local function isPrefetchStale(a1_2, a2, a3, a4)
            -- Line: 108
            -- upvalues: a1 (val), u2 (ref)
            -- types: a1_2: string, a2: number, a3: number, a4: function
            local v1 = a4()

            if not v1 then
                v1 = true

                if a1.getCasSessionId() == a1_2 then
                    v1 = a3 ~= a1.getRefreshGeneration()
                end
            end

            if not v1 then
                v1 = a2 ~= u2
            end

            return v1
        end

        local function commitRefreshedHistory(a1_2, a2, a3, a4, a5)
            -- Line: 118
            -- upvalues: a1 (val), sessionHistoryMerge (upval)
            -- types: a1_2: string, a2: number, a3: table, a4: string?, a5: function
            local v1 = a5()

            if not v1 then
                v1 = true

                if a1.getCasSessionId() == a1_2 then
                    v1 = a2 ~= a1.getRefreshGeneration()
                end
            end

            if v1 then
                return false
            end

            v1 = {}
            local v2 = {}

            sessionHistoryMerge.mergeHistoryIntoMap(v1, a3, v2)

            for i, j in a1.getOverlayBySequenceId() do
                if v1[i] == nil then
                    v2[i] = j
                end
            end

            a1.setLoadedBySequenceId(v1)
            a1.setOverlayBySequenceId(v2)
            a1.setNextHistoryPageToken(a4)
            a1.noteHistorySequenceIds(a3)
            a1.notifyMergedHistoryChanged()
            a1.markHistoryLoaded()

            return true
        end

        local function prefetchOlderHistoryPagesInBackground(a1_2, a2, a3, a4, a5)
            -- Line: 148
            -- upvalues: constants (upval), a1 (val), u2 (ref), loadHistoryPage (val)
            -- types: a1_2: string, a2: string?, a3: function, a4: number, a5: number
            task.spawn(function()
                -- Line: 155
                -- upvalues: a2 (val), constants (upval), a1_2 (val), a4 (val), a5 (val), a3 (val), a1 (upval)
                -- upvalues: u2 (upval), loadHistoryPage (upval)
                local v1, v2, v3, v4
                local v5 = a2
                local v6 = constants.getPrefetchHistoryPagesOnRefresh()

                while v6 > 0 do
                    if v5 == nil then
                        break
                    end

                    v1 = a3()

                    if not v1 then
                        v1 = true

                        if a1.getCasSessionId() == a1_2 then
                            v1 = a5 ~= a1.getRefreshGeneration()
                        end
                    end

                    if not v1 then
                        v1 = a4 ~= u2
                    end

                    if v1 then
                        return
                    end

                    v1, v2, v3 = loadHistoryPage(a1_2, v5, a3)

                    if v1 then
                        v4 = a3()

                        if not v4 then
                            v4 = true

                            if a1.getCasSessionId() == a1_2 then
                                v4 = a5 ~= a1.getRefreshGeneration()
                            end
                        end

                        if not v4 then
                            v4 = a4 ~= u2
                        end

                        if not v4 then
                            a1.mergeHistoryPage(v2, v3)

                            v5 = v3
                            v6 = v6 - 1
                            continue
                        end
                    end

                    return
                end
            end)
        end

        local function beginPrefetchGeneration() -- Line: 173; upvalues: u2 (ref)
            u2 = u2 + 1
            return u2
        end

        local u14 = nil

        local function loadOlderHistoryPage(a1_2)
            -- Line: 258
            -- upvalues: a1 (val), u3 (ref), loadHistoryPage (val)
            -- types: a1_2: function
            local v1 = a1.getCasSessionId()
            local v2 = a1.getNextHistoryPageToken()

            if v1 ~= nil and v2 ~= nil then
                local v3, v4, v5
                local v6 = a1.getRefreshGeneration()

                if not a1.getHistoryLoadInFlight() then
                    u3 = v1
                    a1.setHistoryLoadInFlight(true)

                    v3 = true
                elseif u3 ~= v1 then
                    a1.setHistoryLoadInFlight(false)

                    u3 = nil
                    u3 = v1

                    a1.setHistoryLoadInFlight(true)

                    v3 = true
                else
                    v3 = false
                end

                if not v3 then
                    return false, nil, nil, nil
                end

                v3, v4, v5 = loadHistoryPage(v1, v2, a1_2)

                if v3 then
                    local v7 = a1_2()

                    if not v7 then
                        v7 = true

                        if a1.getCasSessionId() == v1 then
                            v7 = v6 ~= a1.getRefreshGeneration()
                        end
                    end

                    if not v7 then
                        a1.mergeHistoryPage(v4, v5)

                        if u3 == v1 then
                            a1.setHistoryLoadInFlight(false)

                            u3 = nil
                        end

                        v7 = a1_2()

                        if not v7 then
                            v7 = true

                            if a1.getCasSessionId() == v1 then
                                v7 = v6 ~= a1.getRefreshGeneration()
                            end
                        end

                        if v7 then
                            return false, nil, nil, nil
                        end

                        return true, v1, v6, v5
                    end
                end

                if u3 == v1 then
                    a1.setHistoryLoadInFlight(false)

                    u3 = nil
                end

                return false, nil, nil, nil
            end

            return false, nil, nil, nil
        end

        function u14(a1_2, a2, a3)
            -- Line: 286
            -- upvalues: a1 (val), u4 (ref), loadOlderHistoryPage (val)
            -- types: a1_2: number, a2: function, a3: function?
            local v1 = a1.getCasSessionId()

            if v1 ~= nil and a1.getNextHistoryPageToken() ~= nil then
                local v2 = a1.getRefreshGeneration()
                local v3 = u4

                if v3 ~= nil and v3.sessionId == v1 and v3.refreshGeneration == v2 then
                    v3.minimumPagesRemaining = math.max(v3.minimumPagesRemaining, a1_2)
                    v3.isCancelled = a2

                    if a3 ~= nil then
                        v3.shouldContinue = a3
                    end

                    return
                end

                local u19 = {
                    sessionId = v1,
                    refreshGeneration = v2,
                    minimumPagesRemaining = a1_2,
                    isCancelled = a2,
                    shouldContinue = a3,
                }
                u4 = u19

                task.defer(function()
                    -- Line: 318
                    -- upvalues: u19 (val), a1 (upval), loadOlderHistoryPage (upval), u4 (upval)
                    local success, result = xpcall(
                        function()
                            -- Line: 319
                            -- upvalues: u19 (upval), a1 (upval), loadOlderHistoryPage (upval), u4 (upval)
                            local refreshGeneration, sessionId, v1, v2

                            while true do
                                sessionId = u19.sessionId
                                refreshGeneration = u19.refreshGeneration
                                v1 = u19.isCancelled()

                                if not v1 then
                                    v1 = true

                                    if a1.getCasSessionId() == sessionId then
                                        v1 = refreshGeneration ~= a1.getRefreshGeneration()
                                    end
                                end

                                if v1 or a1.getNextHistoryPageToken() == nil then
                                    break
                                end

                                v1 = true

                                if not (0 < u19.minimumPagesRemaining) then
                                    v1 = false

                                    if u19.shouldContinue ~= nil then
                                        v1 = u19.shouldContinue()
                                    end
                                end

                                if not v1
                                    or not loadOlderHistoryPage(function()
                                        -- Line: 330
                                        -- upvalues: u19 (upval), u4 (upval)
                                        local v1 = u19.isCancelled()

                                        if not v1 then
                                            if u4 ~= u19 then
                                                v1 = true
                                            else
                                                v1 = false
                                            end
                                        end

                                        return v1
                                    end) then
                                    break
                                end

                                if 0 < u19.minimumPagesRemaining then
                                    v2 = u19
                                    v2.minimumPagesRemaining = v2.minimumPagesRemaining - 1
                                end

                                task.wait()
                            end
                        end,
                        debug.traceback
                    )

                    if u4 == u19 then
                        u4 = nil
                    end

                    if not success then
                        error(result)
                    end
                end)
            end
        end

        return {
            refreshSession = function(a1_2, a2)
                -- Line: 179
                -- upvalues: a1 (val), u3 (ref), historyPageUtils (upval), loadHistoryPage (val), constants (upval)
                -- upvalues: commitRefreshedHistory (val), u14 (ref), u2 (ref)
                -- types: a1_2: function, a2: boolean?
                local u220 = a1.getCasSessionId()

                if u220 ~= nil and u220 ~= "" then
                    local u196, v1, v2, v3, v4, v5, v6
                    local u221 = a1.getRefreshGeneration()

                    if not a1.getHistoryLoadInFlight() then
                        u3 = u220
                        a1.setHistoryLoadInFlight(true)

                        v5 = true
                    elseif u3 ~= u220 then
                        a1.setHistoryLoadInFlight(false)

                        u3 = nil
                        u3 = u220

                        a1.setHistoryLoadInFlight(true)

                        v5 = true
                    else
                        v5 = false
                    end

                    if not v5 then
                        return false
                    end

                    v5 = a1.buildMergedHistory()
                    local v7 = historyPageUtils.collectSequenceIds(v5)
                    local v8 = not (#v5 > 0)
                    local v9 = {}
                    local v10 = {}
                    local u231 = nil
                    local v11 = 0

                    while true do
                        v11 = v11 + 1
                        v1, v2, v3 = loadHistoryPage(u220, u231, a1_2)

                        if not v1 then
                            break
                        end

                        v4 = a1_2()

                        if not v4 then
                            v4 = true

                            if a1.getCasSessionId() == u220 then
                                v4 = u221 ~= a1.getRefreshGeneration()
                            end
                        end

                        if v4 then
                            break
                        end

                        if v6 and historyPageUtils.historyOverlapsSequenceIds(v2, v7) then
                            v8 = true
                        end

                        historyPageUtils.appendUniqueHistoryBySequenceId(v9, v2, v10)

                        u231 = v3

                        if v6
                            and not v8
                            and u231 ~= nil
                            and not (constants.getMaxReconciliationHistoryPages() <= v11) then
                            continue
                        end

                        if not v6 or not v8 then
                            if v6 then
                                historyPageUtils.appendUniqueHistoryBySequenceId(v9, v5, v10)
                            end
                        elseif 0 < (historyPageUtils.appendUniqueHistoryBySequenceId(v9, v5, v10)) then
                            u231 = a1.getNextHistoryPageToken()
                        end

                        if not commitRefreshedHistory(u220, u221, v9, u231, a1_2) then
                            if u3 == u220 then
                                a1.setHistoryLoadInFlight(false)

                                u3 = nil
                            end

                            return false
                        end

                        if u3 == u220 then
                            a1.setHistoryLoadInFlight(false)

                            u3 = nil
                        end

                        if not v6 and u231 ~= nil then
                            if not a2 then
                                u2 = u2 + 1
                                u196 = u2

                                task.defer(function()
                                    -- Line: 243
                                    -- upvalues: u220 (val), u231 (ref), a1_2 (val), u196 (val), u221 (val)
                                    -- upvalues: constants (upval), a1 (upval), u2 (upval), loadHistoryPage (upval)
                                    local u0 = u220
                                    local u1 = u231
                                    local u2_2 = a1_2
                                    local u3 = u196
                                    local u4 = u221

                                    task.spawn(function()
                                        -- Line: 155
                                        -- upvalues: u1 (val), constants (upval), u0 (val), u3 (val), u4 (val)
                                        -- upvalues: u2_2 (val), a1 (upval), u2 (upval), loadHistoryPage (upval)
                                        local v1, v2, v3, v4
                                        local v5 = u1
                                        local v6 = constants.getPrefetchHistoryPagesOnRefresh()

                                        while v6 > 0 do
                                            if v5 == nil then
                                                break
                                            end

                                            v1 = u2_2()

                                            if not v1 then
                                                v1 = true

                                                if a1.getCasSessionId() == u0 then
                                                    v1 = u4 ~= a1.getRefreshGeneration()
                                                end
                                            end

                                            if not v1 then
                                                v1 = u3 ~= u2
                                            end

                                            if v1 then
                                                return
                                            end

                                            v1, v2, v3 = loadHistoryPage(u0, v5, u2_2)

                                            if v1 then
                                                v4 = u2_2()

                                                if not v4 then
                                                    v4 = true

                                                    if a1.getCasSessionId() == u0 then
                                                        v4 = u4 ~= a1.getRefreshGeneration()
                                                    end
                                                end

                                                if not v4 then
                                                    v4 = u3 ~= u2
                                                end

                                                if not v4 then
                                                    a1.mergeHistoryPage(v2, v3)

                                                    v5 = v3
                                                    v6 = v6 - 1
                                                    continue
                                                end
                                            end

                                            return
                                        end
                                    end)
                                end)
                            else
                                u14(constants.getPrefetchHistoryPagesOnRefresh(), a1_2, nil)
                            end
                        end

                        return true
                    end

                    if u3 == u220 then
                        a1.setHistoryLoadInFlight(false)

                        u3 = nil
                    end

                    return false
                end

                return false
            end,
            loadOlderHistory = function(a1_2)
                -- Line: 355
                -- upvalues: loadOlderHistoryPage (val), u2 (ref), constants (upval), a1 (val), loadHistoryPage (val)
                -- types: a1_2: function
                local v1, u4, u5, u6 = loadOlderHistoryPage(a1_2)

                if v1 and u4 ~= nil and u5 ~= nil and u6 ~= nil then
                    u2 = u2 + 1
                    local u9 = u2

                    task.defer(function()
                        -- Line: 359
                        -- upvalues: u4 (val), u6 (val), a1_2 (val), u9 (val), u5 (val), constants (upval), a1 (upval)
                        -- upvalues: u2 (upval), loadHistoryPage (upval)
                        local u0 = u4
                        local u1 = u6
                        local u2_2 = a1_2
                        local u3 = u9
                        local u4_2 = u5

                        task.spawn(function()
                            -- Line: 155
                            -- upvalues: u1 (val), constants (upval), u0 (val), u3 (val), u4_2 (val), u2_2 (val)
                            -- upvalues: a1 (upval), u2 (upval), loadHistoryPage (upval)
                            local v1, v2, v3, v4
                            local v5 = u1
                            local v6 = constants.getPrefetchHistoryPagesOnRefresh()

                            while v6 > 0 do
                                if v5 == nil then
                                    break
                                end

                                v1 = u2_2()

                                if not v1 then
                                    v1 = true

                                    if a1.getCasSessionId() == u0 then
                                        v1 = u4_2 ~= a1.getRefreshGeneration()
                                    end
                                end

                                if not v1 then
                                    v1 = u3 ~= u2
                                end

                                if v1 then
                                    return
                                end

                                v1, v2, v3 = loadHistoryPage(u0, v5, u2_2)

                                if v1 then
                                    v4 = u2_2()

                                    if not v4 then
                                        v4 = true

                                        if a1.getCasSessionId() == u0 then
                                            v4 = u4_2 ~= a1.getRefreshGeneration()
                                        end
                                    end

                                    if not v4 then
                                        v4 = u3 ~= u2
                                    end

                                    if not v4 then
                                        a1.mergeHistoryPage(v2, v3)

                                        v5 = v3
                                        v6 = v6 - 1
                                        continue
                                    end
                                end

                                return
                            end
                        end)
                    end)
                end

                return v1
            end,
            requestOlderHistoryWhile = function(a1, a2) -- Line: 351; upvalues: u14 (ref); types: a1: function, a2: function
                u14(0, a1, a2)
            end,
        }
    end,
}