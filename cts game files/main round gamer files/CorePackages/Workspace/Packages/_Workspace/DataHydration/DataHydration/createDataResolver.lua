-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.createDataResolver
-- Decompile time: 47.64 ms

local Players = game:GetService("Players")
local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent

require(DataHydration.DataHydrationTypes)

local DataHydrationUtils = require(DataHydration.DataHydrationUtils)
local getLocalPlayerUserId = DataHydrationUtils.getLocalPlayerUserId
local observeLocalPlayerUserId = DataHydrationUtils.observeLocalPlayerUserId
local createRequestQueue = require(DataHydration.createRequestQueue)
local createMutationLayer = require(DataHydration.createMutationLayer)
local Promise = require(Parent.Promise)
local Signals = require(Parent.Signals)
local FFlagDataHydrationAccountReset = require(Parent.SharedFlags).FFlagDataHydrationAccountReset
local FFlagSduiReleaseSearchResultsPageState = require(Parent.SharedFlags).FFlagSduiReleaseSearchResultsPageState
local FFlagBuildExperienceMonetizationMultiKind = require(DataHydration.Flags.FFlagBuildExperienceMonetizationMultiKind)
local FFlagDataHydrationAccountResetGeneration_2 = require(DataHydration.Flags.FFlagDataHydrationAccountResetGeneration)
local u47 = FFlagBuildExperienceMonetizationMultiKind or FFlagDataHydrationAccountResetGeneration_2
local u53 = game:DefineFastInt("LuaAppDataHydrationDefaultBatchSize", 50)
local u59 = game:DefineFastInt("LuaAppDataHydrationQueueProcessDelaySec", 1)
local u65 = game:DefineFastInt("LuaAppDataHydrationDefaultRequestTimeoutSec", 30)

return function(a1)
    -- Line: 32
    -- upvalues: u53 (val), u59 (val), u65 (val), createRequestQueue (val), getLocalPlayerUserId (val)
    -- upvalues: FFlagDataHydrationAccountReset (val), Signals (val), u47 (val), createMutationLayer (val)
    -- upvalues: Promise (val), observeLocalPlayerUserId (val), Players (val)
    -- upvalues: FFlagSduiReleaseSearchResultsPageState (val)
    -- types: a1: table
    local scheduleFetch, v1, v2
    local supportsMultiGet = if a1.supportsMultiGet == nil then true else a1.supportsMultiGet
    local requestBatchSize = a1.requestBatchSize

    if not requestBatchSize then
        requestBatchSize = u53
    end

    if not supportsMultiGet and not a1.requestBatchSize then
        requestBatchSize = 1
    end

    local queueProcessDelaySec = a1.queueProcessDelaySec

    if not queueProcessDelaySec then
        queueProcessDelaySec = u59
    end

    if not supportsMultiGet and not a1.queueProcessDelaySec then
        queueProcessDelaySec = 0
    end

    local requestTimeoutSec = a1.requestTimeoutSec

    if not requestTimeoutSec then
        requestTimeoutSec = u65
    end

    local cache = a1.cache
    local u26 = createRequestQueue()
    local u27 = {}
    local u28 = {}
    local u29 = nil
    local u31 = getLocalPlayerUserId()
    local u42 = nil
    local u43 = nil
    local u50 = nil
    local u51 = nil

    if FFlagDataHydrationAccountReset then
        v1, v2 = Signals.createSignal(0)
        u42 = v1
        u43 = v2
    end

    if u47 then
        v1, v2 = Signals.createSignal(0)
        u50 = v1
        u51 = v2
    end

    local u58 = nil

    if a1.supportsMutations then
        u58 = createMutationLayer()
    end

    local function FORCE_FETCH() -- Line: 87
        return true
    end

    local function logError(a1_2) -- Line: 91; upvalues: a1 (val)
        if a1.logError then
            a1.logError(a1_2)
        end
    end

    local function snapshotEpochs(a1) -- Line: 107; upvalues: u28 (val); types: a1: table
        local v1 = {}

        for i, j in a1 do
            v1[j] = u28[j] or 0
        end

        return v1
    end

    local function filterCurrentIds(a1, a2) -- Line: 116; upvalues: u28 (val); types: a1: table, a2: table
        local v1 = {}

        for i, j in a1 do
            if a2[j] == (u28[j] or 0) then
                table.insert(v1, j)
            end
        end

        return v1
    end

    local function handleFailure(a1_2, a2, a3, a4, a5)
        -- Line: 126
        -- upvalues: FFlagDataHydrationAccountReset (upval), u42 (ref), getLocalPlayerUserId (upval), u31 (ref)
        -- upvalues: filterCurrentIds (val), a1 (val), u27 (ref), cache (val), u58 (ref)
        -- types: a1_2: string, a2: table, a3: number?, a4: number?, a5: table
        local v1

        if not FFlagDataHydrationAccountReset then
            if a3 ~= u31 then
                return
            end

            v1 = filterCurrentIds(a2, a5)

            if #v1 == 0 then
                return
            end

            if a1.logError then
                a1.logError(a1_2)
            end

            for i, j in v1 do
                u27[j] = nil
            end

            cache.markItemsAsFailed(v1)

            if u58 then
                u58.drainCommitted(v1, cache.updateItem)
            end

            return
        end

        v1 = false

        if a4 == u42(false) then
            v1 = a3 == getLocalPlayerUserId()
        end

        if not v1 then
            return
        end

        v1 = filterCurrentIds(a2, a5)

        if #v1 == 0 then
            return
        end

        if a1.logError then
            a1.logError(a1_2)
        end

        for k, n in v1 do
            u27[n] = nil
        end

        cache.markItemsAsFailed(v1)

        if u58 then
            u58.drainCommitted(v1, cache.updateItem)
        end
    end

    local function handleSuccess(a1_2, a2, a3, a4, a5)
        -- Line: 161
        -- upvalues: FFlagDataHydrationAccountReset (upval), u42 (ref), getLocalPlayerUserId (upval), u31 (ref)
        -- upvalues: filterCurrentIds (val), u28 (val), u27 (ref), a1 (val), cache (val), u58 (ref), handleFailure (val)
        -- types: a1_2: table, a2: table, a3: number?, a4: number?, a5: table
        local v1, v2, v3, v4, v5, v6

        if not FFlagDataHydrationAccountReset then
            if a3 ~= u31 then
                return
            end

            v2 = filterCurrentIds(a2, a5)
            v3 = {}
            v5 = nil
            v6 = nil

            for i, j in a1_2, v5, v6 do
                if a5[i] == nil or a5[i] == (u28[i] or 0) then
                    v3[i] = j
                end
            end

            for k, n in v3 do
                u27[k] = nil
            end

            if not a1.replaceItems then
                cache.updateItems(v3)
            else
                cache.replaceItems(v3)
            end

            v4 = {}
            v6 = nil
            v1 = nil

            for m, i5 in v2, v6, v1 do
                if v3[i5] == nil then
                    if not u58 or not u58.isCommitted(i5) then
                        table.insert(v4, i5)
                    else
                        u27[i5] = nil
                    end
                end
            end

            if u58 then
                u58.drainCommitted(v2, cache.updateItem)
            end

            if #v4 > 0 then
                handleFailure("Items missing in response", v4, a3, a4, a5)
            end

            return
        end

        v2 = false

        if a4 == u42(false) then
            v2 = a3 == getLocalPlayerUserId()
        end

        if not v2 then
            return
        end

        v2 = filterCurrentIds(a2, a5)
        v3 = {}
        v5 = nil
        v6 = nil

        for i6, i7 in a1_2, v5, v6 do
            if a5[i6] == nil or a5[i6] == (u28[i6] or 0) then
                v3[i6] = i7
            end
        end

        for i8, i9 in v3 do
            u27[i8] = nil
        end

        if not a1.replaceItems then
            cache.updateItems(v3)
        else
            cache.replaceItems(v3)
        end

        v4 = {}
        v6 = nil
        v1 = nil

        for i10, i11 in v2, v6, v1 do
            if v3[i11] == nil then
                if not u58 or not u58.isCommitted(i11) then
                    table.insert(v4, i11)
                else
                    u27[i11] = nil
                end
            end
        end

        if u58 then
            u58.drainCommitted(v2, cache.updateItem)
        end

        if #v4 > 0 then
            handleFailure("Items missing in response", v4, a3, a4, a5)
        end
    end

    function scheduleFetch()
        -- Line: 217
        -- upvalues: u29 (ref), u26 (val), queueProcessDelaySec (ref), u31 (ref), FFlagDataHydrationAccountReset (upval)
        -- upvalues: u42 (ref), requestBatchSize (ref), u27 (ref), u28 (val), cache (val), requestTimeoutSec (val)
        -- upvalues: a1 (val), handleFailure (val), supportsMultiGet (val), Promise (upval), handleSuccess (val)
        -- upvalues: scheduleFetch (val)
        if u29 == nil and not u26.isEmpty() then
            u29 = task.delay(
                queueProcessDelaySec,
                function()
                    -- Line: 223
                    -- upvalues: u31 (upval), FFlagDataHydrationAccountReset (upval), u42 (upval), u29 (upval)
                    -- upvalues: u26 (upval), requestBatchSize (upval), u27 (upval), u28 (upval), cache (upval)
                    -- upvalues: requestTimeoutSec (upval), a1 (upval), handleFailure (upval), supportsMultiGet (upval)
                    -- upvalues: Promise (upval), handleSuccess (upval), scheduleFetch (upval)
                    local u0 = u31
                    local u5 = if not FFlagDataHydrationAccountReset then nil else u42(false)
                    u29 = nil

                    if u26.isEmpty() then
                        return
                    end

                    local u13 = u26.pop(requestBatchSize)

                    for i, j in u13 do
                        u27[j] = true
                    end

                    local u24 = {}

                    for k, n in u13 do
                        u24[n] = u28[n] or 0
                    end

                    local u40 = cache.getItems(u13)
                    local u41 = false
                    local u48 = task.delay(
                        requestTimeoutSec,
                        function()
                            -- Line: 243
                            -- upvalues: a1 (upval), u41 (ref), handleFailure (upval), requestTimeoutSec (upval)
                            -- upvalues: u13 (val), u0 (val), u5 (val), u24 (val)
                            if a1.ignoreResponsesAfterTimeout then
                                u41 = true
                            end

                            handleFailure(("No fetch response after %* sec"):format(requestTimeoutSec), u13, u0, u5, u24)
                        end
                    )
                    local success, err = pcall(function()
                        -- Line: 256
                        -- upvalues: supportsMultiGet (upval), u13 (val), u40 (val), a1 (upval), Promise (upval)
                        -- upvalues: u41 (ref), handleSuccess (upval), u0 (val), u5 (val), u24 (val), u48 (val)
                        -- upvalues: handleFailure (upval)
                        local v1

                        if supportsMultiGet then
                            ((a1.fetchFn(u40)):andThen(function(a1)
                                -- Line: 285
                                -- upvalues: u41 (upval), handleSuccess (upval), u13 (upval), u0 (upval), u5 (upval)
                                -- upvalues: u24 (upval), u48 (upval)
                                -- types: a1: table
                                if u41 then
                                    return
                                end

                                handleSuccess(a1, u13, u0, u5, u24)
                                task.cancel(u48)
                            end)):catch(function(a1)
                                -- Line: 292
                                -- upvalues: u41 (upval), handleFailure (upval), u13 (upval), u0 (upval), u5 (upval)
                                -- upvalues: u24 (upval), u48 (upval)
                                if u41 then
                                    return
                                end

                                handleFailure(a1, u13, u0, u5, u24)
                                task.cancel(u48)
                            end)
                            return
                        end

                        local v2 = {}

                        for i, j in u13 do
                            v1 = u40[j]
                            table.insert(v2, (a1.fetchFn(j, v1)))
                        end

                        ;((Promise.all(v2)):andThen(function(a1)
                            -- Line: 265
                            -- upvalues: u41 (upval), u13 (upval), handleSuccess (upval), u0 (upval), u5 (upval)
                            -- upvalues: u24 (upval), u48 (upval)
                            if u41 then
                                return
                            end

                            local v1 = {}

                            for i, j in u13 do
                                v1[j] = a1[i]
                            end

                            handleSuccess(v1, u13, u0, u5, u24)
                            task.cancel(u48)
                        end)):catch(function(a1)
                            -- Line: 276
                            -- upvalues: u41 (upval), handleFailure (upval), u13 (upval), u0 (upval), u5 (upval)
                            -- upvalues: u24 (upval), u48 (upval)
                            if u41 then
                                return
                            end

                            handleFailure(a1, u13, u0, u5, u24)
                            task.cancel(u48)
                        end)
                    end)

                    if not success then
                        handleFailure(err, u13, u0, u5, u24)
                        task.cancel(u48)
                    end

                    scheduleFetch()
                end
            )
        end
    end

    local function getAndFetchItems(a1_2, a2, a3)
        -- Line: 321
        -- upvalues: cache (val), u26 (val), u27 (ref), u29 (ref), queueProcessDelaySec (ref), u31 (ref)
        -- upvalues: FFlagDataHydrationAccountReset (upval), u42 (ref), requestBatchSize (ref), u28 (val)
        -- upvalues: requestTimeoutSec (val), a1 (val), handleFailure (val), supportsMultiGet (val), Promise (upval)
        -- upvalues: handleSuccess (val), scheduleFetch (val)
        -- types: a1_2: table, a2: function?, a3: number?
        local v1, v2 = cache.getItems(a1_2, a2, a3)
        local v3 = {}
        local v4 = {}
        local v5 = nil
        local v6 = nil

        for i, j in v1, v5, v6 do
            v3[i] = j

            if v2[i] and not (if not u26.hasItem(i) then not (u27[i] == nil) else true) then
                u26.push(i)
                table.insert(v4, i)
            end
        end

        if #v4 > 0 then
            cache.resetFailedItems(v4)
        end

        if not u26.isEmpty() and u29 == nil then
            if u26.isEmpty() then
                return v3
            end

            u29 = task.delay(
                queueProcessDelaySec,
                function()
                    -- Line: 223
                    -- upvalues: u31 (upval), FFlagDataHydrationAccountReset (upval), u42 (upval), u29 (upval)
                    -- upvalues: u26 (upval), requestBatchSize (upval), u27 (upval), u28 (upval), cache (upval)
                    -- upvalues: requestTimeoutSec (upval), a1 (upval), handleFailure (upval), supportsMultiGet (upval)
                    -- upvalues: Promise (upval), handleSuccess (upval), scheduleFetch (upval)
                    local u0 = u31
                    local u5 = if not FFlagDataHydrationAccountReset then nil else u42(false)
                    u29 = nil

                    if u26.isEmpty() then
                        return
                    end

                    local u13 = u26.pop(requestBatchSize)

                    for i, j in u13 do
                        u27[j] = true
                    end

                    local u24 = {}

                    for k, n in u13 do
                        u24[n] = u28[n] or 0
                    end

                    local u40 = cache.getItems(u13)
                    local u41 = false
                    local u48 = task.delay(
                        requestTimeoutSec,
                        function()
                            -- Line: 243
                            -- upvalues: a1 (upval), u41 (ref), handleFailure (upval), requestTimeoutSec (upval)
                            -- upvalues: u13 (val), u0 (val), u5 (val), u24 (val)
                            if a1.ignoreResponsesAfterTimeout then
                                u41 = true
                            end

                            handleFailure(("No fetch response after %* sec"):format(requestTimeoutSec), u13, u0, u5, u24)
                        end
                    )
                    local success, err = pcall(function()
                        -- Line: 256
                        -- upvalues: supportsMultiGet (upval), u13 (val), u40 (val), a1 (upval), Promise (upval)
                        -- upvalues: u41 (ref), handleSuccess (upval), u0 (val), u5 (val), u24 (val), u48 (val)
                        -- upvalues: handleFailure (upval)
                        local v1

                        if supportsMultiGet then
                            ((a1.fetchFn(u40)):andThen(function(a1)
                                -- Line: 285
                                -- upvalues: u41 (upval), handleSuccess (upval), u13 (upval), u0 (upval), u5 (upval)
                                -- upvalues: u24 (upval), u48 (upval)
                                -- types: a1: table
                                if u41 then
                                    return
                                end

                                handleSuccess(a1, u13, u0, u5, u24)
                                task.cancel(u48)
                            end)):catch(function(a1)
                                -- Line: 292
                                -- upvalues: u41 (upval), handleFailure (upval), u13 (upval), u0 (upval), u5 (upval)
                                -- upvalues: u24 (upval), u48 (upval)
                                if u41 then
                                    return
                                end

                                handleFailure(a1, u13, u0, u5, u24)
                                task.cancel(u48)
                            end)
                            return
                        end

                        local v2 = {}

                        for i, j in u13 do
                            v1 = u40[j]
                            table.insert(v2, (a1.fetchFn(j, v1)))
                        end

                        ;((Promise.all(v2)):andThen(function(a1)
                            -- Line: 265
                            -- upvalues: u41 (upval), u13 (upval), handleSuccess (upval), u0 (upval), u5 (upval)
                            -- upvalues: u24 (upval), u48 (upval)
                            if u41 then
                                return
                            end

                            local v1 = {}

                            for i, j in u13 do
                                v1[j] = a1[i]
                            end

                            handleSuccess(v1, u13, u0, u5, u24)
                            task.cancel(u48)
                        end)):catch(function(a1)
                            -- Line: 276
                            -- upvalues: u41 (upval), handleFailure (upval), u13 (upval), u0 (upval), u5 (upval)
                            -- upvalues: u24 (upval), u48 (upval)
                            if u41 then
                                return
                            end

                            handleFailure(a1, u13, u0, u5, u24)
                            task.cancel(u48)
                        end)
                    end)

                    if not success then
                        handleFailure(err, u13, u0, u5, u24)
                        task.cancel(u48)
                    end

                    scheduleFetch()
                end
            )
        end

        return v3
    end

    local function getAndFetchItem(a1_2, a2, a3)
        -- Line: 343
        -- upvalues: cache (val), u26 (val), u27 (ref), u29 (ref), queueProcessDelaySec (ref), u31 (ref)
        -- upvalues: FFlagDataHydrationAccountReset (upval), u42 (ref), requestBatchSize (ref), u28 (val)
        -- upvalues: requestTimeoutSec (val), a1 (val), handleFailure (val), supportsMultiGet (val), Promise (upval)
        -- upvalues: handleSuccess (val), scheduleFetch (val)
        -- types: a1_2: string, a2: function?, a3: number?
        local v1, v2 = cache.getItem(a1_2, a2, a3)

        if v2 and not (if not u26.hasItem(a1_2) then not (u27[a1_2] == nil) else true) then
            cache.resetFailedItem(a1_2)
            u26.push(a1_2)
        end

        if not u26.isEmpty() and u29 == nil then
            if u26.isEmpty() then
                return v1, v2
            end

            u29 = task.delay(
                queueProcessDelaySec,
                function()
                    -- Line: 223
                    -- upvalues: u31 (upval), FFlagDataHydrationAccountReset (upval), u42 (upval), u29 (upval)
                    -- upvalues: u26 (upval), requestBatchSize (upval), u27 (upval), u28 (upval), cache (upval)
                    -- upvalues: requestTimeoutSec (upval), a1 (upval), handleFailure (upval), supportsMultiGet (upval)
                    -- upvalues: Promise (upval), handleSuccess (upval), scheduleFetch (upval)
                    local u0 = u31
                    local u5 = if not FFlagDataHydrationAccountReset then nil else u42(false)
                    u29 = nil

                    if u26.isEmpty() then
                        return
                    end

                    local u13 = u26.pop(requestBatchSize)

                    for i, j in u13 do
                        u27[j] = true
                    end

                    local u24 = {}

                    for k, n in u13 do
                        u24[n] = u28[n] or 0
                    end

                    local u40 = cache.getItems(u13)
                    local u41 = false
                    local u48 = task.delay(
                        requestTimeoutSec,
                        function()
                            -- Line: 243
                            -- upvalues: a1 (upval), u41 (ref), handleFailure (upval), requestTimeoutSec (upval)
                            -- upvalues: u13 (val), u0 (val), u5 (val), u24 (val)
                            if a1.ignoreResponsesAfterTimeout then
                                u41 = true
                            end

                            handleFailure(("No fetch response after %* sec"):format(requestTimeoutSec), u13, u0, u5, u24)
                        end
                    )
                    local success, err = pcall(function()
                        -- Line: 256
                        -- upvalues: supportsMultiGet (upval), u13 (val), u40 (val), a1 (upval), Promise (upval)
                        -- upvalues: u41 (ref), handleSuccess (upval), u0 (val), u5 (val), u24 (val), u48 (val)
                        -- upvalues: handleFailure (upval)
                        local v1

                        if supportsMultiGet then
                            ((a1.fetchFn(u40)):andThen(function(a1)
                                -- Line: 285
                                -- upvalues: u41 (upval), handleSuccess (upval), u13 (upval), u0 (upval), u5 (upval)
                                -- upvalues: u24 (upval), u48 (upval)
                                -- types: a1: table
                                if u41 then
                                    return
                                end

                                handleSuccess(a1, u13, u0, u5, u24)
                                task.cancel(u48)
                            end)):catch(function(a1)
                                -- Line: 292
                                -- upvalues: u41 (upval), handleFailure (upval), u13 (upval), u0 (upval), u5 (upval)
                                -- upvalues: u24 (upval), u48 (upval)
                                if u41 then
                                    return
                                end

                                handleFailure(a1, u13, u0, u5, u24)
                                task.cancel(u48)
                            end)
                            return
                        end

                        local v2 = {}

                        for i, j in u13 do
                            v1 = u40[j]
                            table.insert(v2, (a1.fetchFn(j, v1)))
                        end

                        ;((Promise.all(v2)):andThen(function(a1)
                            -- Line: 265
                            -- upvalues: u41 (upval), u13 (upval), handleSuccess (upval), u0 (upval), u5 (upval)
                            -- upvalues: u24 (upval), u48 (upval)
                            if u41 then
                                return
                            end

                            local v1 = {}

                            for i, j in u13 do
                                v1[j] = a1[i]
                            end

                            handleSuccess(v1, u13, u0, u5, u24)
                            task.cancel(u48)
                        end)):catch(function(a1)
                            -- Line: 276
                            -- upvalues: u41 (upval), handleFailure (upval), u13 (upval), u0 (upval), u5 (upval)
                            -- upvalues: u24 (upval), u48 (upval)
                            if u41 then
                                return
                            end

                            handleFailure(a1, u13, u0, u5, u24)
                            task.cancel(u48)
                        end)
                    end)

                    if not success then
                        handleFailure(err, u13, u0, u5, u24)
                        task.cancel(u48)
                    end

                    scheduleFetch()
                end
            )
        end

        return v1, v2
    end

    local function clearResolverState(a1_2)
        -- Line: 398
        -- upvalues: FFlagDataHydrationAccountReset (upval), u43 (ref), u42 (ref), u29 (ref), u27 (ref), u26 (val)
        -- upvalues: u58 (ref), a1 (val), cache (val)
        -- types: a1_2: boolean
        if FFlagDataHydrationAccountReset then
            u43(u42(false) + 1)
        end

        if u29 then
            task.cancel(u29)

            u29 = nil
        end

        u27 = {}

        if not FFlagDataHydrationAccountReset then
            cache.clear()
            u26.clear()

            if u58 then
                u58.clearAll()
            end

            if a1.onClear then
                a1.onClear()
            end

            return
        end

        u26.clear()

        if u58 then
            u58.clearAll()
        end

        if a1.onBeforeClear then
            a1.onBeforeClear()
        end

        if not a1_2 then
            cache.clear()
        end

        if not a1.onClear then
            return
        end

        a1.onClear()
    end

    local u149 = nil
    local u128 = nil

    if not FFlagDataHydrationAccountReset then
        u149 = (Players:GetPropertyChangedSignal("LocalPlayer")):Connect(function()
            -- Line: 450
            -- upvalues: getLocalPlayerUserId (upval), u31 (ref), clearResolverState (val), u47 (upval), u51 (ref)
            -- upvalues: u50 (ref)
            local v1 = getLocalPlayerUserId()

            if v1 ~= u31 then
                u31 = v1
                clearResolverState(false)

                if u47 then
                    u51(u50(false) + 1)
                end
            end
        end)
    else
        u128 = observeLocalPlayerUserId(function(a1_2)
            -- Line: 442
            -- upvalues: u31 (ref), clearResolverState (val), a1 (val), u47 (upval), u51 (ref), u50 (ref)
            u31 = a1_2
            clearResolverState(a1.keepCacheOnAccountReset == true)

            if u47 then
                u51(u50(false) + 1)
            end
        end)
    end

    local v3 = {
        getAndFetchItems = getAndFetchItems,
        getAndFetchItem = getAndFetchItem,
        getCachedItem = function(a1) -- Line: 355; upvalues: cache (val); types: a1: string
            return cache.getItem(a1)
        end,
        getCachedItems = function(a1) -- Line: 359; upvalues: cache (val); types: a1: table
            return cache.getItems(a1)
        end,
        fetchItem = function(a1, a2)
            -- Line: 363
            -- upvalues: getAndFetchItem (val), FORCE_FETCH (val)
            -- types: a1: string, a2: function?
            return getAndFetchItem(a1, a2 or FORCE_FETCH)
        end,
        fetchItems = function(a1, a2)
            -- Line: 367
            -- upvalues: getAndFetchItems (val), FORCE_FETCH (val)
            -- types: a1: table, a2: function?
            return (getAndFetchItems(a1, a2 or FORCE_FETCH))
        end,
        refetchItem = function(a1_2)
            -- Line: 375
            -- upvalues: u28 (val), u27 (ref), cache (val), u26 (val), u29 (ref), queueProcessDelaySec (ref), u31 (ref)
            -- upvalues: FFlagDataHydrationAccountReset (upval), u42 (ref), requestBatchSize (ref)
            -- upvalues: requestTimeoutSec (val), a1 (val), handleFailure (val), supportsMultiGet (val), Promise (upval)
            -- upvalues: handleSuccess (val), scheduleFetch (val)
            -- types: a1_2: string
            u28[a1_2] = (u28[a1_2] or 0) + 1
            u27[a1_2] = nil

            cache.resetFailedItem(a1_2)

            if not u26.hasItem(a1_2) then
                u26.push(a1_2)
            end

            if u29 == nil and not u26.isEmpty() then
                u29 = task.delay(
                    queueProcessDelaySec,
                    function()
                        -- Line: 223
                        -- upvalues: u31 (upval), FFlagDataHydrationAccountReset (upval), u42 (upval), u29 (upval)
                        -- upvalues: u26 (upval), requestBatchSize (upval), u27 (upval), u28 (upval), cache (upval)
                        -- upvalues: requestTimeoutSec (upval), a1 (upval), handleFailure (upval)
                        -- upvalues: supportsMultiGet (upval), Promise (upval), handleSuccess (upval)
                        -- upvalues: scheduleFetch (upval)
                        local u0 = u31
                        local u5 = if not FFlagDataHydrationAccountReset then nil else u42(false)
                        u29 = nil

                        if u26.isEmpty() then
                            return
                        end

                        local u13 = u26.pop(requestBatchSize)

                        for i, j in u13 do
                            u27[j] = true
                        end

                        local u24 = {}

                        for k, n in u13 do
                            u24[n] = u28[n] or 0
                        end

                        local u40 = cache.getItems(u13)
                        local u41 = false
                        local u48 = task.delay(
                            requestTimeoutSec,
                            function()
                                -- Line: 243
                                -- upvalues: a1 (upval), u41 (ref), handleFailure (upval), requestTimeoutSec (upval)
                                -- upvalues: u13 (val), u0 (val), u5 (val), u24 (val)
                                if a1.ignoreResponsesAfterTimeout then
                                    u41 = true
                                end

                                handleFailure(("No fetch response after %* sec"):format(requestTimeoutSec), u13, u0, u5, u24)
                            end
                        )
                        local success, err = pcall(function()
                            -- Line: 256
                            -- upvalues: supportsMultiGet (upval), u13 (val), u40 (val), a1 (upval), Promise (upval)
                            -- upvalues: u41 (ref), handleSuccess (upval), u0 (val), u5 (val), u24 (val), u48 (val)
                            -- upvalues: handleFailure (upval)
                            local v1

                            if supportsMultiGet then
                                ((a1.fetchFn(u40)):andThen(function(a1)
                                    -- Line: 285
                                    -- upvalues: u41 (upval), handleSuccess (upval), u13 (upval), u0 (upval), u5 (upval)
                                    -- upvalues: u24 (upval), u48 (upval)
                                    -- types: a1: table
                                    if u41 then
                                        return
                                    end

                                    handleSuccess(a1, u13, u0, u5, u24)
                                    task.cancel(u48)
                                end)):catch(function(a1)
                                    -- Line: 292
                                    -- upvalues: u41 (upval), handleFailure (upval), u13 (upval), u0 (upval), u5 (upval)
                                    -- upvalues: u24 (upval), u48 (upval)
                                    if u41 then
                                        return
                                    end

                                    handleFailure(a1, u13, u0, u5, u24)
                                    task.cancel(u48)
                                end)
                                return
                            end

                            local v2 = {}

                            for i, j in u13 do
                                v1 = u40[j]
                                table.insert(v2, (a1.fetchFn(j, v1)))
                            end

                            ;((Promise.all(v2)):andThen(function(a1)
                                -- Line: 265
                                -- upvalues: u41 (upval), u13 (upval), handleSuccess (upval), u0 (upval), u5 (upval)
                                -- upvalues: u24 (upval), u48 (upval)
                                if u41 then
                                    return
                                end

                                local v1 = {}

                                for i, j in u13 do
                                    v1[j] = a1[i]
                                end

                                handleSuccess(v1, u13, u0, u5, u24)
                                task.cancel(u48)
                            end)):catch(function(a1)
                                -- Line: 276
                                -- upvalues: u41 (upval), handleFailure (upval), u13 (upval), u0 (upval), u5 (upval)
                                -- upvalues: u24 (upval), u48 (upval)
                                if u41 then
                                    return
                                end

                                handleFailure(a1, u13, u0, u5, u24)
                                task.cancel(u48)
                            end)
                        end)

                        if not success then
                            handleFailure(err, u13, u0, u5, u24)
                            task.cancel(u48)
                        end

                        scheduleFetch()
                    end
                )
            end

            return cache.getItem(a1_2)
        end,
        isRequestInQueueOrInFlight = function(a1) -- Line: 311; upvalues: u26 (val), u27 (ref); types: a1: string
            if u26.hasItem(a1) or u27[a1] ~= nil then
                return true
            end

            return false
        end,
        releaseItem = if not FFlagSduiReleaseSearchResultsPageState then
            nil
        else
            function(a1) -- Line: 386; upvalues: u26 (val), u27 (ref), u28 (val), cache (val); types: a1: string
                u26.remove(a1)

                if u27[a1] then
                    u27[a1] = nil
                    u28[a1] = (u28[a1] or 0) + 1
                end

                if cache.removeItem then
                    cache.removeItem(a1)
                end
            end,
        dispose = function()
            -- Line: 462
            -- upvalues: u128 (ref), u149 (ref), FFlagDataHydrationAccountReset (upval), clearResolverState (val)
            -- upvalues: cache (val)
            if u128 then
                u128()

                u128 = nil
            end

            if u149 then
                u149:Disconnect()

                u149 = nil
            end

            if FFlagDataHydrationAccountReset then
                clearResolverState(false)
            end

            cache.dispose()
        end,
        clear = function() -- Line: 435; upvalues: clearResolverState (val)
            clearResolverState(false)
        end,
        getAccountGeneration = if not FFlagDataHydrationAccountReset then nil else u42,
        getAccountResetGeneration = if not u47 then nil else u50,
        isCurrentRequest = if not FFlagDataHydrationAccountReset then
            nil
        else
            function(a1, a2)
                -- Line: 98
                -- upvalues: u42 (ref), getLocalPlayerUserId (upval)
                -- types: a1: number?, a2: number?
                local v1 = false

                if a2 == u42(false) then
                    v1 = a1 == getLocalPlayerUserId()
                end

                return v1
            end,
    }

    if u58 then
        function v3.getOptimisticCachedItem(a1) -- Line: 500; upvalues: cache (val), u58 (ref); types: a1: string
            local v1, v2 = cache.getItem(a1)
            v1 = u58.getMergedResult(a1, v1)

            return v1, v2
        end

        function v3.getOptimisticCachedItems(a1) -- Line: 505; upvalues: cache (val), u58 (ref); types: a1: table
            local v1, v2 = cache.getItems(a1)
            local v3 = v1
            v1 = {}

            for i, j in v3 do
                v1[i] = (u58.getMergedResult(i, j))
            end

            return v1, v2
        end

        function v3.getOptimisticAndFetchItem(a1, a2, a3)
            -- Line: 515
            -- upvalues: getAndFetchItem (val), u58 (ref)
            -- types: a1: string, a2: function?, a3: number?
            local v1, v2 = getAndFetchItem(a1, a2, a3)
            return (u58.getMergedResult(a1, v1)), v2
        end

        function v3.getOptimisticAndFetchItems(a1, a2, a3)
            -- Line: 524
            -- upvalues: getAndFetchItems (val), u58 (ref)
            -- types: a1: table, a2: function?, a3: number?
            local v1 = {}

            for i, j in (getAndFetchItems(a1, a2, a3)) do
                v1[i] = (u58.getMergedResult(i, j))
            end

            return v1
        end

        function v3.setMutation(a1, a2) -- Line: 538; upvalues: u58 (ref); types: a1: string, a2: userdata
            u58.set(a1, a2)
        end

        function v3.clearMutation(a1) -- Line: 543; upvalues: u58 (ref); types: a1: string
            u58.clear(a1)
        end

        function v3.commitMutation(a1)
            -- Line: 548
            -- upvalues: u26 (val), u27 (ref), u58 (ref), cache (val)
            -- types: a1: string
            if if not u26.hasItem(a1) then not (u27[a1] == nil) else true then
                u58.markCommitted(a1)
                return
            end

            local v1 = u58.get(a1)

            if v1 ~= nil then
                cache.updateItem(a1, v1)
            end

            u58.clear(a1)
        end
    end

    return v3
end