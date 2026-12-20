-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.BuildContentRating.createBuildContentRatingStore
-- Decompile time: 48.80 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local LocalizationService = game:GetService("LocalizationService")

require(Parent.HttpClient)

local Signals = require(Parent.Signals)
local FFlagBuildExperienceUnreadService = require(Parent.SharedFlags).FFlagBuildExperienceUnreadService
local SignalsUtils = require(Parent.SignalsUtils)
local createDataCache = require(DataHydration.createDataCache)
local DataHydrationTypes = require(DataHydration.DataHydrationTypes)
local DataHydrationUtils = require(DataHydration.DataHydrationUtils)
local getUnreadStore = require(DataHydration.CreatorAgentChat.getUnreadStore)
local requestBuildContentRating = require(DataHydration.CreatorAgentChat.BuildContentRating.requestBuildContentRating)

return function(a1)
    -- Line: 104
    -- upvalues: createDataCache (val), SignalsUtils (val), DataHydrationUtils (val), Signals (val)
    -- upvalues: requestBuildContentRating (val), LocalizationService (val), FFlagBuildExperienceUnreadService (val)
    -- upvalues: getUnreadStore (val), DataHydrationTypes (val)
    -- types: a1: table?
    local requestRating
    local network = if a1 == nil then nil else a1.network
    local unreadStore = if a1 == nil then nil else a1.unreadStore
    local u7 = createDataCache()
    local u11, u12 = SignalsUtils.createSessionScopedSignal({})
    local u16, u17 = SignalsUtils.createSessionScopedSignal(nil)
    local u21, u22 = SignalsUtils.createSessionScopedSignal({})
    local u23 = {}
    local u24 = 0

    ;(a1 and a1.observeLocalPlayerUserId or DataHydrationUtils.observeLocalPlayerUserId)(function()
        -- Line: 120
        -- upvalues: u24 (ref)
        u24 = u24 + 1
    end)

    local u35 = {}

    local function isRatingListedAsUnread(a1, a2) -- Line: 128; types: a1: table, a2: number
        local v1 = a1.getCategory("game").data(false)

        if v1 == nil then
            return false
        end

        local v2 = tostring(a2)

        for i, j in v1.entries do
            if j.universeId == v2
                and j.reasons ~= nil
                and table.find(j.reasons, "content_rating") ~= nil then
                return true
            end
        end

        return false
    end

    local function observe(a1, a2) -- Line: 148; upvalues: u35 (val), Signals (upval); types: a2: function
        local u5
        local u2 = false
        local u3 = nil

        function u5() -- Line: 152; upvalues: u2 (ref), u35 (upval), u5 (ref), u3 (ref), a1 (val)
            u2 = true
            u35[u5] = nil

            if u3 ~= nil then
                u3()
            end

            a1.dispose()
        end

        local function settle(a1) -- Line: 160; upvalues: u2 (ref), u5 (ref), a2 (val)
            if not u2 and a1.status ~= "pending" then
                u5()
                a2(a1)
            end
        end

        local v1 = a1.state(false)

        if v1.status == "pending" then
            u35[u5] = true
            u3 = (Signals.createEffect(function(a1_2) -- Line: 173; upvalues: a1 (val), u2 (ref), u5 (ref), a2 (val)
                local v1 = a1.state(a1_2)

                if not u2 then
                    if v1.status == "pending" then
                        return
                    end

                    u5()
                    a2(v1)
                end
            end))

            return u5
        end

        if not u2 and v1.status ~= "pending" then
            u5()
            a2(v1)
        end

        return u5
    end

    local function getTrack(a1) -- Line: 179; upvalues: u23 (val); types: a1: number
        local v1 = u23[a1]

        if v1 == nil then
            u23[a1] = {
                issuedSeq = 0,
                appliedSeq = 0,
                watchers = 0,
                chatObservers = 0,
                isPollCapped = false,
                isExpecting = false,
                isApplyPending = false,
                isAppliedUnconsumed = false,
                pollGeneration = 0,
                hasReadUnreadWithoutList = false,
                watchRequests = {},
            }
        end

        return v1
    end

    local function setAccepting(a1, a2) -- Line: 204; upvalues: u11 (val), u12 (val); types: a1: number, a2: boolean
        local v1 = table.clone(u11(false))

        if not a2 then
            v1[a1] = nil
        else
            v1[a1] = true
        end

        u12(v1)
    end

    local function getLatestRating(a1) -- Line: 216; upvalues: u7 (val); types: a1: number
        return u7.getItem((tostring(a1))).data(false)
    end

    function requestRating(a1, a2, a3)
        -- Line: 224
        -- upvalues: getTrack (val), u24 (ref), requestBuildContentRating (upval), LocalizationService (upval)
        -- upvalues: network (val), FFlagBuildExperienceUnreadService (upval), observe (val), unreadStore (val)
        -- upvalues: getUnreadStore (upval), isRatingListedAsUnread (val), requestRating (val), u7 (val)
        -- types: a1: number, a2: boolean, a3: function?
        local u5 = getTrack(a1)
        u5.issuedSeq = u5.issuedSeq + 1
        local issuedSeq = u5.issuedSeq
        local u9 = u24
        local u12 = tostring(a1)
        local v1 = requestBuildContentRating.requestGet({
            universeId = a1,
            localeCode = LocalizationService.RobloxLocaleId,
            markViewed = a2,
            network = network,
        })
        local u21 = FFlagBuildExperienceUnreadService and a2
        local u22 = false
        local v2 = observe(
            v1,
            function(a1_2)
                -- Line: 246
                -- upvalues: u21 (val), unreadStore (upval), getUnreadStore (upval), u5 (val)
                -- upvalues: isRatingListedAsUnread (upval), a1 (val), u22 (ref), getTrack (upval)
                -- upvalues: requestRating (upval), u9 (val), u24 (upval), issuedSeq (val), u7 (upval), u12 (val)
                -- upvalues: a3 (val)
                local v1
                local v2 = false

                if a1_2.status == "succeeded" then
                    v2 = false

                    if a1_2.result ~= nil then
                        v2 = a1_2.result.state == "rating"
                    end
                end

                if u21 and not v2 then
                    local v3 = unreadStore or getUnreadStore(false)
                    v1 = false

                    if v3.getCategory("game").data(false) == nil then
                        v1 = not u5.hasReadUnreadWithoutList
                    end

                    if v1 then
                        u5.hasReadUnreadWithoutList = true
                    end

                    if v1 or isRatingListedAsUnread(v3, a1) then
                        v3.refreshCategory("game", "Rating")
                        v3.refreshSummary("Rating")
                    end
                end

                if u22 then
                    if not v2 and getTrack(a1).watchers == 0 then
                        requestRating(a1, false, nil)
                    end

                    return
                end

                if u9 == u24 and u5.appliedSeq <= issuedSeq then
                    if a1_2.status ~= "succeeded" or a1_2.result == nil then
                        u7.markItemsAsFailed({u12})
                    else
                        u5.appliedSeq = issuedSeq

                        if u5.isApplyPending and a1_2.result.state == "applied" then
                            u5.isApplyPending = false
                            u5.isAppliedUnconsumed = true
                        end

                        u7.replaceItem(u12, a1_2.result)
                    end
                end

                if a3 ~= nil then
                    local statusCode = if a1_2.response == nil then
                        nil
                    else
                        a1_2.response.statusCode
                    v1 = false

                    if a1_2.status ~= "succeeded" then
                        v1 = false

                        if statusCode ~= nil then
                            v1 = false

                            if statusCode >= 400 then
                                v1 = false

                                if statusCode < 500 then
                                    v1 = false

                                    if statusCode ~= 408 then
                                        v1 = statusCode ~= 429
                                    end
                                end
                            end
                        end
                    end

                    a3(u7.getItem((tostring(a1))).data(false), v1)
                end
            end
        )

        if not u21 then
            return v2
        end

        return function() -- Line: 306; upvalues: u22 (ref)
            u22 = true
        end
    end

    local function cancelPollTimers(a1) -- Line: 311; types: a1: table
        if a1.pollThread ~= nil then
            task.cancel(a1.pollThread)

            a1.pollThread = nil
        end

        if a1.capThread ~= nil then
            task.cancel(a1.capThread)

            a1.capThread = nil
        end
    end

    local function stopPolling(a1) -- Line: 323; types: a1: table
        if a1.pollThread ~= nil then
            task.cancel(a1.pollThread)

            a1.pollThread = nil
        end

        if a1.capThread ~= nil then
            task.cancel(a1.capThread)

            a1.capThread = nil
        end

        a1.pollGeneration = a1.pollGeneration + 1

        for i in a1.watchRequests do
            i()
        end

        table.clear(a1.watchRequests)
    end

    local u59 = nil

    local function isAwaitingNewRun(a1, a2) -- Line: 335; types: a1: table
        if not a1.isExpecting then
            return false
        end

        if a2.state == "none" then
            return true
        end

        local v1 = false

        if a2.runId ~= nil then
            v1 = a2.runId == a1.staleRunId
        end

        return v1
    end

    local function isObserved(a1) -- Line: 345; types: a1: table
        local v1 = true

        if not (0 < a1.watchers) then
            v1 = 0 < a1.chatObservers
        end

        return v1
    end

    local function scheduleNextPoll(a1, a2) -- Line: 349; upvalues: getTrack (val), u59 (ref); types: a1: number
        local v1, v2
        local u4 = getTrack(a1)

        if a2 ~= nil then
            if not u4.isExpecting then
                v1 = false
            elseif a2.state ~= "none" then
                v1 = false

                if a2.runId ~= nil then
                    v1 = a2.runId == u4.staleRunId
                end
            else
                v1 = true
            end

            if not v1 then
                u4.isExpecting = false
            end
        end

        v1 = 0 < u4.watchers
        local v3 = false

        if a2 ~= nil then
            v3 = false

            if a2.state == "ready" then
                v3 = false

                if a2.runId ~= nil then
                    v3 = a2.runId == u4.rejectedRunId
                end
            end
        end

        if a2 ~= nil and not v3 then
            u4.rejectedRunId = nil
        end

        if a2 ~= nil then
            v2 = true

            if a2.state ~= "rating" then
                v2 = true

                if a2.state ~= "applying" then
                    if not v1 or a2.state ~= "ready" then
                        if not u4.isExpecting then
                            v2 = false
                        elseif a2.state ~= "none" then
                            v2 = false

                            if a2.runId ~= nil then
                                v2 = a2.runId == u4.staleRunId
                            end
                        else
                            v2 = true
                        end

                        if not v2 then
                            v2 = v1 and v3
                        end
                    else
                        v2 = not a2.viewed

                        if not v2 then
                            if not u4.isExpecting then
                                v2 = false
                            elseif a2.state ~= "none" then
                                v2 = false

                                if a2.runId ~= nil then
                                    v2 = a2.runId == u4.staleRunId
                                end
                            else
                                v2 = true
                            end

                            if not v2 then
                                v2 = v1 and v3
                            end
                        end
                    end
                end
            end
        else
            v2 = true
        end

        local v4 = true

        if not (0 < u4.watchers) then
            v4 = 0 < u4.chatObservers
        end

        if v4 and not u4.isPollCapped and v2 then
            u4.pollThread = task.delay(
                5,
                function() -- Line: 376; upvalues: u4 (val), u59 (upval), a1 (val)
                    u4.pollThread = nil
                    u59(a1)
                end
            )
            return
        end

        if u4.pollThread ~= nil then
            task.cancel(u4.pollThread)

            u4.pollThread = nil
        end

        if u4.capThread ~= nil then
            task.cancel(u4.capThread)

            u4.capThread = nil
        end
    end

    function u59(a1)
        -- Line: 382
        -- upvalues: getTrack (val), requestRating (val), scheduleNextPoll (val)
        -- types: a1: number
        local u3 = getTrack(a1)
        local pollGeneration = u3.pollGeneration
        local u5 = nil
        local u6 = false
        u5 = requestRating(
            a1,
            0 < u3.watchers,
            function(a1_2, a2)
                -- Line: 387
                -- upvalues: u6 (ref), u5 (ref), u3 (val), pollGeneration (val), scheduleNextPoll (upval), a1 (val)
                u6 = true

                if u5 ~= nil then
                    u3.watchRequests[u5] = nil
                end

                if pollGeneration ~= u3.pollGeneration then
                    return
                end

                if not a2 then
                    scheduleNextPoll(a1, a1_2)
                    return
                end

                local v1 = u3

                if v1.pollThread ~= nil then
                    task.cancel(v1.pollThread)

                    v1.pollThread = nil
                end

                if v1.capThread == nil then
                    return
                end

                task.cancel(v1.capThread)

                v1.capThread = nil
            end
        )

        if not u6 and u5 ~= nil then
            u3.watchRequests[u5] = true
        end
    end

    local function startPolling(a1, a2)
        -- Line: 408
        -- upvalues: getTrack (val), scheduleNextPoll (val), u59 (ref)
        -- types: a1: number
        local u4 = getTrack(a1)
        local v1 = true

        if not (0 < u4.watchers) then
            v1 = 0 < u4.chatObservers
        end

        if not v1 then
            return
        end

        if u4.pollThread ~= nil then
            task.cancel(u4.pollThread)

            u4.pollThread = nil
        end

        if u4.capThread ~= nil then
            task.cancel(u4.capThread)

            u4.capThread = nil
        end

        u4.pollGeneration = u4.pollGeneration + 1
        u4.isPollCapped = false
        u4.capThread = task.delay(
            180,
            function() -- Line: 416; upvalues: u4 (val)
                u4.capThread = nil
                u4.isPollCapped = true
                u4.isExpecting = false
                u4.rejectedRunId = nil

                if u4.pollThread ~= nil then
                    task.cancel(u4.pollThread)

                    u4.pollThread = nil
                end
            end
        )

        if a2 ~= nil then
            scheduleNextPoll(a1, a2)
            return
        end

        u59(a1)
    end

    return {
        getRating = function(a1) -- Line: 607; upvalues: u7 (val); types: a1: number
            return (u7.getItem((tostring(a1))))
        end,
        getIsAccepting = u11,
        getAcceptFailure = u16,
        clearAcceptFailure = function() -- Line: 612; upvalues: u17 (val)
            u17(nil)
        end,
        getIsForbidden = u21,
        refresh = function(a1, a2)
            -- Line: 475
            -- upvalues: requestRating (val), getTrack (val), startPolling (val)
            -- types: a1: number, a2: function?
            return (requestRating(
                a1,
                false,
                function(a1_2, a2_2)
                    -- Line: 476
                    -- upvalues: getTrack (upval), a1 (val), startPolling (upval), a2 (val)
                    local v1 = getTrack(a1)
                    local isExpecting = true

                    if a1_2 == nil then
                        isExpecting = v1.isExpecting
                    end

                    if isExpecting and not a2_2 then
                        local v2 = true

                        if not (0 < v1.watchers) then
                            v2 = 0 < v1.chatObservers
                        end

                        if v2 and v1.pollThread == nil and next(v1.watchRequests) == nil then
                            v2 = false

                            if 0 < v1.watchers then
                                v2 = false

                                if a1_2 ~= nil then
                                    v2 = false

                                    if a1_2.state == "ready" then
                                        v2 = not a1_2.viewed
                                    end
                                end
                            end

                            startPolling(a1, if not v2 then a1_2 else nil)
                        end
                    end

                    if a2 ~= nil then
                        a2()
                    end
                end
            ))
        end,
        expectRating = function(a1) -- Line: 501; upvalues: getTrack (val), u7 (val), startPolling (val); types: a1: number
            local v1 = getTrack(a1)
            local v2 = u7.getItem((tostring(a1))).data(false)
            v1.isExpecting = true
            v1.staleRunId = if v2 == nil then nil else v2.runId

            startPolling(a1, nil)
        end,
        takeAppliedAfterAccept = function(a1) -- Line: 618; upvalues: getTrack (val); types: a1: number
            local v1 = getTrack(a1)
            local isAppliedUnconsumed = v1.isAppliedUnconsumed
            v1.isAppliedUnconsumed = false

            return isAppliedUnconsumed
        end,
        watch = function(a1)
            -- Line: 433
            -- upvalues: getTrack (val), startPolling (val), u16 (val), u17 (val)
            -- types: a1: number
            local u3 = getTrack(a1)
            u3.watchers = u3.watchers + 1

            if u3.watchers == 1 then
                startPolling(a1, nil)
            end

            local u11 = false

            return function() -- Line: 440; upvalues: u11 (ref), u3 (val), u16 (upval), a1 (val), u17 (upval)
                if u11 then
                    return
                end

                u11 = true
                u3.watchers = u3.watchers - 1

                if 0 < u3.watchers then
                    return
                end

                local v1 = u3

                if v1.pollThread ~= nil then
                    task.cancel(v1.pollThread)

                    v1.pollThread = nil
                end

                if v1.capThread ~= nil then
                    task.cancel(v1.capThread)

                    v1.capThread = nil
                end

                v1.pollGeneration = v1.pollGeneration + 1

                for i in v1.watchRequests do
                    i()
                end

                table.clear(v1.watchRequests)

                v1 = u16(false)

                if v1 ~= nil and v1.universeId == a1 then
                    u17(nil)
                end
            end
        end,
        observeInChat = function(a1) -- Line: 458; upvalues: getTrack (val); types: a1: number
            local u3 = getTrack(a1)
            u3.chatObservers = u3.chatObservers + 1
            local u6 = false

            return function() -- Line: 462; upvalues: u6 (ref), u3 (val)
                if u6 then
                    return
                end

                u6 = true
                u3.chatObservers = u3.chatObservers - 1
                local v1 = true

                if not (0 < u3.watchers) then
                    v1 = 0 < u3.chatObservers
                end

                if v1 then
                    return
                end

                v1 = u3

                if v1.pollThread ~= nil then
                    task.cancel(v1.pollThread)

                    v1.pollThread = nil
                end

                if v1.capThread ~= nil then
                    task.cancel(v1.capThread)

                    v1.capThread = nil
                end

                v1.pollGeneration = v1.pollGeneration + 1

                for i in v1.watchRequests do
                    i()
                end

                table.clear(v1.watchRequests)
            end
        end,
        accept = function(a1, a2)
            -- Line: 510
            -- upvalues: u7 (val), u11 (val), u12 (val), getTrack (val), u17 (val), startPolling (val), u24 (ref)
            -- upvalues: requestBuildContentRating (upval), network (val), observe (val), requestRating (val)
            -- upvalues: DataHydrationTypes (upval), u21 (val), u22 (val)
            -- types: a1: number, a2: function?
            local u10 = u7.getItem((tostring(a1))).data(false)

            if not u11(false)[a1] and u10 ~= nil and u10.state == "ready" then
                local v1 = table.clone(u11(false))
                v1[a1] = true

                u12(v1)

                v1 = getTrack(a1)
                v1.isExpecting = false

                local function settle(a1_2, a2_2, a3)
                    -- Line: 518
                    -- upvalues: a1 (val), u11 (upval), u12 (upval), getTrack (upval), u17 (upval), a2 (val)
                    -- upvalues: startPolling (upval)
                    -- types: a1_2: string, a2_2: number?
                    local v1 = table.clone(u11(false))
                    v1[a1] = nil

                    u12(v1)

                    if a1_2 ~= "accepted" and 0 < getTrack(a1).watchers then
                        u17({universeId = a1, outcome = a1_2})
                    end

                    if a2 ~= nil then
                        a2(a1_2, a2_2)
                    end

                    if a3 ~= nil then
                        startPolling(a1, a3)
                    end
                end

                local u30 = u24

                observe(
                    requestBuildContentRating.requestApply({universeId = a1, runId = u10.runId, network = network}),
                    function(a1_2)
                        -- Line: 538
                        -- upvalues: u30 (val), u24 (upval), u10 (val), getTrack (upval), a1 (val), u7 (upval)
                        -- upvalues: u11 (upval), u12 (upval), a2 (val), startPolling (upval), requestRating (upval)
                        -- upvalues: DataHydrationTypes (upval), u17 (upval), u21 (upval), u22 (upval)
                        local reconcile, v1, v2, v3

                        if u30 ~= u24 then
                            return
                        end

                        if a1_2.status == "succeeded" then
                            local v4 = {
                                state = "applying",
                                viewed = true,
                                runId = u10.runId,
                                displayName = u10.displayName,
                            }
                            v1 = getTrack(a1)
                            v1.issuedSeq = v1.issuedSeq + 1
                            v1.appliedSeq = v1.issuedSeq
                            v1.isApplyPending = true

                            u7.replaceItem(tostring(a1), v4)

                            v2 = a1
                            v3 = table.clone(u11(false))
                            v3[v2] = nil

                            u12(v3)

                            if a2 ~= nil then
                                a2("accepted", nil)
                            end

                            if v4 ~= nil then
                                startPolling(a1, v4)
                            end

                            return
                        end

                        local statusCode = if a1_2.response == nil then
                            nil
                        else
                            a1_2.response.statusCode

                        if statusCode ~= 504 and statusCode ~= nil then
                            if statusCode == 409 then
                                v1 = getTrack(a1)
                                v1.rejectedRunId = u10.runId
                                v1 = a1
                                v2 = table.clone(u11(false))
                                v2[v1] = nil

                                u12(v2)

                                if 0 < getTrack(a1).watchers then
                                    u17({outcome = "stale", universeId = a1})
                                end

                                if a2 ~= nil then
                                    a2("stale", statusCode)
                                end

                                startPolling(a1, nil)

                                return
                            end

                            if statusCode ~= 403 then
                                v1 = a1
                                v2 = table.clone(u11(false))
                                v2[v1] = nil

                                u12(v2)

                                if 0 < getTrack(a1).watchers then
                                    u17({outcome = "error", universeId = a1})
                                end

                                if a2 ~= nil then
                                    a2("error", statusCode)
                                end

                                return
                            end

                            v1 = table.clone(u21(false))
                            v1[a1] = true

                            u22(v1)

                            v2 = a1
                            v3 = table.clone(u11(false))
                            v3[v2] = nil

                            u12(v3)

                            if 0 < getTrack(a1).watchers then
                                u17({outcome = "forbidden", universeId = a1})
                            end

                            if a2 == nil then
                                return
                            end

                            a2("forbidden", statusCode)

                            return
                        end

                        function reconcile(a1_2)
                            -- Line: 562
                            -- upvalues: requestRating (upval), a1 (upval), getTrack (upval), u30 (upval), u24 (upval)
                            -- upvalues: u7 (upval), DataHydrationTypes (upval), statusCode (val), u11 (upval)
                            -- upvalues: u12 (upval), a2 (upval), startPolling (upval), reconcile (val), u17 (upval)
                            -- types: a1_2: number
                            local v1 = requestRating
                            local v2 = 0 < getTrack(a1).watchers

                            v1(
                                a1,
                                v2,
                                function(a1_3)
                                    -- Line: 563
                                    -- upvalues: u30 (upval), u24 (upval), u7 (upval), a1 (upval)
                                    -- upvalues: DataHydrationTypes (upval), statusCode (upval), u11 (upval)
                                    -- upvalues: u12 (upval), a2 (upval), startPolling (upval), a1_2 (val)
                                    -- upvalues: reconcile (upval), getTrack (upval), u17 (upval)
                                    local v1, v2

                                    if u30 ~= u24 then
                                        return
                                    end

                                    local v3 = a1
                                    local v4 = (u7.getItem((tostring(v3))).status(false))
                                        == DataHydrationTypes.DataStatus.Ready

                                    if v4 and a1_3 ~= nil then
                                        if a1_3.state ~= "applying" and a1_3.state ~= "applied" then
                                            if not v4 and a1_2 < 3 then
                                                task.delay(
                                                    5,
                                                    function()
                                                        -- Line: 572
                                                        -- upvalues: u30 (upval), u24 (upval), reconcile (upval)
                                                        -- upvalues: a1_2 (upval)
                                                        if u30 ~= u24 then
                                                            return
                                                        end

                                                        reconcile(a1_2 + 1)
                                                    end
                                                )
                                                return
                                            end

                                            if v4 then
                                                v1 = getTrack(a1)
                                                v1.isApplyPending = false
                                            end

                                            v1 = statusCode
                                            v2 = a1
                                            v3 = table.clone(u11(false))
                                            v3[v2] = nil

                                            u12(v3)

                                            if 0 < getTrack(a1).watchers then
                                                u17({outcome = "error", universeId = a1})
                                            end

                                            if a2 ~= nil then
                                                a2("error", v1)
                                            end

                                            return
                                        end

                                        v1 = statusCode
                                        v2 = a1
                                        v3 = table.clone(u11(false))
                                        v3[v2] = nil

                                        u12(v3)

                                        if a2 ~= nil then
                                            a2("accepted", v1)
                                        end

                                        if a1_3 == nil then
                                            return
                                        end

                                        startPolling(a1, a1_3)

                                        return
                                    end

                                    if not v4 and a1_2 < 3 then
                                        task.delay(
                                            5,
                                            function()
                                                -- Line: 572
                                                -- upvalues: u30 (upval), u24 (upval), reconcile (upval), a1_2 (upval)
                                                if u30 ~= u24 then
                                                    return
                                                end

                                                reconcile(a1_2 + 1)
                                            end
                                        )
                                        return
                                    end

                                    if v4 then
                                        v1 = getTrack(a1)
                                        v1.isApplyPending = false
                                    end

                                    v1 = statusCode
                                    v2 = a1
                                    v3 = table.clone(u11(false))
                                    v3[v2] = nil

                                    u12(v3)

                                    if 0 < getTrack(a1).watchers then
                                        u17({outcome = "error", universeId = a1})
                                    end

                                    if a2 ~= nil then
                                        a2("error", v1)
                                    end
                                end
                            )
                        end

                        v2 = getTrack(a1)
                        v2.isApplyPending = true
                        v2 = requestRating
                        local v5 = 0 < getTrack(a1).watchers
                        local u157 = 1

                        v2(
                            a1,
                            v5,
                            function(a1_2)
                                -- Line: 563
                                -- upvalues: u30 (upval), u24 (upval), u7 (upval), a1 (upval)
                                -- upvalues: DataHydrationTypes (upval), statusCode (val), u11 (upval), u12 (upval)
                                -- upvalues: a2 (upval), startPolling (upval), u157 (val), reconcile (val)
                                -- upvalues: getTrack (upval), u17 (upval)
                                local v1, v2

                                if u30 ~= u24 then
                                    return
                                end

                                local v3 = a1
                                local v4 = (u7.getItem((tostring(v3))).status(false))
                                    == DataHydrationTypes.DataStatus.Ready

                                if v4 and a1_2 ~= nil then
                                    if a1_2.state ~= "applying" and a1_2.state ~= "applied" then
                                        if not v4 and u157 < 3 then
                                            task.delay(
                                                5,
                                                function()
                                                    -- Line: 572
                                                    -- upvalues: u30 (upval), u24 (upval), reconcile (upval)
                                                    -- upvalues: u157 (upval)
                                                    if u30 ~= u24 then
                                                        return
                                                    end

                                                    reconcile(u157 + 1)
                                                end
                                            )
                                            return
                                        end

                                        if v4 then
                                            v1 = getTrack(a1)
                                            v1.isApplyPending = false
                                        end

                                        v2 = a1
                                        v3 = table.clone(u11(false))
                                        v3[v2] = nil

                                        u12(v3)

                                        if 0 < getTrack(a1).watchers then
                                            u17({outcome = "error", universeId = a1})
                                        end

                                        if a2 ~= nil then
                                            a2("error", statusCode)
                                        end

                                        return
                                    end

                                    v2 = a1
                                    v3 = table.clone(u11(false))
                                    v3[v2] = nil

                                    u12(v3)

                                    if a2 ~= nil then
                                        a2("accepted", statusCode)
                                    end

                                    if a1_2 == nil then
                                        return
                                    end

                                    startPolling(a1, a1_2)

                                    return
                                end

                                if not v4 and u157 < 3 then
                                    task.delay(
                                        5,
                                        function()
                                            -- Line: 572
                                            -- upvalues: u30 (upval), u24 (upval), reconcile (upval), u157 (upval)
                                            if u30 ~= u24 then
                                                return
                                            end

                                            reconcile(u157 + 1)
                                        end
                                    )
                                    return
                                end

                                if v4 then
                                    v1 = getTrack(a1)
                                    v1.isApplyPending = false
                                end

                                v2 = a1
                                v3 = table.clone(u11(false))
                                v3[v2] = nil

                                u12(v3)

                                if 0 < getTrack(a1).watchers then
                                    u17({outcome = "error", universeId = a1})
                                end

                                if a2 ~= nil then
                                    a2("error", statusCode)
                                end
                            end
                        )
                    end
                )
            end
        end,
    }
end