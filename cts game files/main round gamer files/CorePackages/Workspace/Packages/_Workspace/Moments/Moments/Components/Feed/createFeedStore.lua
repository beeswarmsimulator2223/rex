-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.createFeedStore
-- Decompile time: 230.44 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local MomentsCommon = require(Parent.MomentsCommon)
local Signals = require(Parent.Signals)
local SignalsExperimental = require(Parent.SignalsExperimental)
local SharedFlags = require(Parent.SharedFlags)
local FFlagMomentsOptimisticProfilePending = SharedFlags.FFlagMomentsOptimisticProfilePending
local FFlagMomentsDeferAvatarPostsHydration = SharedFlags.FFlagMomentsDeferAvatarPostsHydration
local FFlagMomentsStatsDeepLink = SharedFlags.FFlagMomentsStatsDeepLink
local createPendingFeedOverlay = require(script.Parent.createPendingFeedOverlay)
local GetDeletedMomentsStore = require(Moments.Stores.GetDeletedMomentsStore)
local FFlagMomentsParentTimeLimit = MomentsCommon.Flags.FFlagMomentsParentTimeLimit
local Analytics = MomentsCommon.Analytics
local RecommendationSource = MomentsCommon.Analytics.RecommendationSource
local MomentsSurfaceLoadManager = MomentsCommon.Performance.MomentsSurfaceLoadManager

require(script.Parent.FeedTypes)

local createPagerStore = require(Moments.Components.VerticalPager.createPagerStore)
local FFlagMomentsModeratedMomentPage = require(Moments.Flags.FFlagMomentsModeratedMomentPage)
local FFlagMomentsFixTappedMomentIndex = require(Moments.Flags.FFlagMomentsFixTappedMomentIndex)
local createSignal = Signals.createSignal
local u56 = {kind = "skeleton"}
local u57 = {kind = "endState"}
local u58 = {kind = "caughtUp"}

local function isTerminalPage(a1) -- Line: 64
    local v1 = true

    if a1.kind ~= "endState" then
        v1 = a1.kind == "caughtUp"
    end

    return v1
end

local function isSentinel(a1) -- Line: 68
    local v1 = true

    if a1.kind ~= "skeleton" then
        v1 = true

        if a1.kind ~= "endState" then
            v1 = a1.kind == "caughtUp"
        end
    end

    return v1
end

return function(a1, a2, a3, a4, a5)
    -- Line: 132
    -- upvalues: createPagerStore (val), FFlagMomentsOptimisticProfilePending (val), createPendingFeedOverlay (val)
    -- upvalues: createSignal (val), Analytics (val), FFlagMomentsParentTimeLimit (val), u57 (val), u58 (val)
    -- upvalues: SignalsExperimental (val), FFlagMomentsStatsDeepLink (val), FFlagMomentsFixTappedMomentIndex (val)
    -- upvalues: u56 (val), MomentsSurfaceLoadManager (val), Parent (val), RecommendationSource (val)
    -- upvalues: FFlagMomentsModeratedMomentPage (val), isTerminalPage (val), Signals (val)
    -- upvalues: GetDeletedMomentsStore (val), FFlagMomentsDeferAvatarPostsHydration (val)
    -- types: a2: function?, a3: boolean?, a4: number?, a5: table?
    local u7 = a1.endsWithCaughtUp == true
    local u9 = createPagerStore()
    local u15 = if not FFlagMomentsOptimisticProfilePending then
        nil
    else
        if a1.getPendingItems == nil then nil else createPendingFeedOverlay()
    local u16 = nil
    local u17 = false
    local u18 = nil
    local v1, u22 = createSignal(nil)
    local Loading, Loading_2 = createSignal("Loading")
    local u27 = "Loading"
    local u30, u31 = createSignal(nil)
    local u34, u35 = createSignal(true)
    local u38, u39 = createSignal(false)
    local u43 = a1.recommendationSource or "Unknown"
    local u44 = nil
    local u45 = false
    local u46 = false
    local u47 = false
    local u48 = nil
    local u49 = nil
    local u50 = 0
    local u51 = 0
    local u52 = {}
    local u56_2 = a4
    local u59, u60 = createSignal(false)
    local v2, v3 = createSignal(false)
    local u68 = v3
    local u69 = {}

    local function stripTrailingSkeleton() -- Line: 195; upvalues: u9 (val)
        local v1 = u9.getItems(false)
        local v2 = v1[#v1]

        if v2 ~= nil and v2.kind == "skeleton" then
            u9.removeItem(#v1)
        end
    end

    local function dedupeAndTrack(a1)
        -- Line: 215
        -- upvalues: a2 (val), u52 (ref), Analytics (upval), u43 (val)
        -- types: a1: table
        local err, success

        if a2 == nil then
            return a1
        end

        local v1 = {}
        local v2 = nil
        local v3 = nil

        for i, j in a1, v2, v3 do
            success, err = pcall(a2, j)

            if not success then
                Analytics.reportMomentsFeedItemFiltered("malformed", u43)
            elseif err == nil or err == "" then
                table.insert(v1, j)
            elseif u52[err] then
                Analytics.reportMomentsFeedItemFiltered("duplicate", u43)
            else
                u52[err] = true
                table.insert(v1, j)
            end
        end

        return v1
    end

    local function countRealItems(a1) -- Line: 242; types: a1: table
        local v1
        local v2 = 0
        local v3 = nil
        local v4 = nil

        for i, j in a1, v3, v4 do
            v1 = true

            if j.kind ~= "skeleton" then
                v1 = true

                if j.kind ~= "endState" then
                    v1 = j.kind == "caughtUp"
                end
            end

            if not v1 then
                v2 = v2 + 1
            end
        end

        return v2
    end

    local function publishStatus()
        -- Line: 252
        -- upvalues: u27 (ref), FFlagMomentsParentTimeLimit (upval), u47 (ref), u15 (val), u9 (val), Loading_2 (val)
        local v1, v2, v3, v4, v5
        local v6 = u27

        if not FFlagMomentsParentTimeLimit then
            if u15 ~= nil then
                v1 = 0
                v2 = u9.getItems(false)
                v3 = nil
                v4 = nil

                for i, j in v2, v3, v4 do
                    v5 = true

                    if j.kind ~= "skeleton" then
                        v5 = true

                        if j.kind ~= "endState" then
                            v5 = j.kind == "caughtUp"
                        end
                    end

                    if not v5 then
                        v1 = v1 + 1
                    end
                end

                if v1 > 0 then
                    v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                elseif u27 == "Loaded" then
                    v6 = "Empty"
                end
            end
        elseif u47 then
            v6 = "LimitReached"
        elseif u15 ~= nil then
            v1 = 0
            v2 = u9.getItems(false)
            v3 = nil
            v4 = nil

            for k, n in v2, v3, v4 do
                v5 = true

                if n.kind ~= "skeleton" then
                    v5 = true

                    if n.kind ~= "endState" then
                        v5 = n.kind == "caughtUp"
                    end
                end

                if not v5 then
                    v1 = v1 + 1
                end
            end

            if v1 > 0 then
                v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
            elseif u27 == "Loaded" then
                v6 = "Empty"
            end
        end

        Loading_2(v6)
    end

    local function setStatus(a1)
        -- Line: 266
        -- upvalues: u27 (ref), FFlagMomentsParentTimeLimit (upval), u47 (ref), u15 (val), u9 (val), Loading_2 (val)
        local v1, v2, v3, v4, v5
        u27 = a1
        local v6 = u27

        if not FFlagMomentsParentTimeLimit then
            if u15 ~= nil then
                v1 = 0
                v2 = u9.getItems(false)
                v3 = nil
                v4 = nil

                for i, j in v2, v3, v4 do
                    v5 = true

                    if j.kind ~= "skeleton" then
                        v5 = true

                        if j.kind ~= "endState" then
                            v5 = j.kind == "caughtUp"
                        end
                    end

                    if not v5 then
                        v1 = v1 + 1
                    end
                end

                if v1 > 0 then
                    v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                elseif u27 == "Loaded" then
                    v6 = "Empty"
                end
            end
        elseif u47 then
            v6 = "LimitReached"
        elseif u15 ~= nil then
            v1 = 0
            v2 = u9.getItems(false)
            v3 = nil
            v4 = nil

            for k, n in v2, v3, v4 do
                v5 = true

                if n.kind ~= "skeleton" then
                    v5 = true

                    if n.kind ~= "endState" then
                        v5 = n.kind == "caughtUp"
                    end
                end

                if not v5 then
                    v1 = v1 + 1
                end
            end

            if v1 > 0 then
                v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
            elseif u27 == "Loaded" then
                v6 = "Empty"
            end
        end

        Loading_2(v6)
    end

    local function getRetainedItems() -- Line: 271; upvalues: u9 (val), u69 (val)
        local v1 = table.clone(u9.getItems(false))

        for i, j in u69 do
            table.insert(v1, j)
        end

        return v1
    end

    local function maybeAppendEndState()
        -- Line: 282
        -- upvalues: u56_2 (ref), u59 (val), u9 (val), u69 (val), u68 (ref), u34 (val), u60 (val), u57 (upval)
        if u56_2 ~= nil and not u59(false) then
            local v1
            local v2 = u9.getItems(false)
            local v3 = 0
            local v4 = nil
            local v5 = nil

            for i, j in v2, v4, v5 do
                v1 = true

                if j.kind ~= "skeleton" then
                    v1 = true

                    if j.kind ~= "endState" then
                        v1 = j.kind == "caughtUp"
                    end
                end

                if not v1 then
                    v3 = v3 + 1
                end
            end

            if v3 < u56_2 then
                return
            end

            v3 = 0
            local v6 = v2
            v4 = nil
            v5 = nil

            for k, n in v6, v4, v5 do
                v1 = true

                if n.kind ~= "skeleton" then
                    v1 = true

                    if n.kind ~= "endState" then
                        v1 = n.kind == "caughtUp"
                    end
                end

                if not v1 then
                    v3 = v3 + 1
                end
            end

            if u56_2 < v3 then
                local v7
                v3 = {}
                v6 = 0
                v5 = nil
                local v8 = nil

                for m, i5 in v2, v5, v8 do
                    v7 = true

                    if i5.kind ~= "skeleton" then
                        v7 = true

                        if i5.kind ~= "endState" then
                            v7 = i5.kind == "caughtUp"
                        end
                    end

                    if not v7 then
                        if not (v6 < u56_2) then
                            table.insert(u69, i5)
                        else
                            v6 = v6 + 1
                            table.insert(v3, i5)
                        end
                    end
                end

                u9.setItems(v3)
            end

            assert(u68, "end-state fixes require the eligibility signal")(u34(false) or #u69 > 0)
            u60(true)
            u9.addItems({u57})
        end
    end

    local function appendTerminalPage()
        -- Line: 319
        -- upvalues: u9 (val), u7 (val), u34 (val), u69 (val), u56_2 (ref), u58 (upval), maybeAppendEndState (val)
        local v1
        local v2 = u9.getItems(false)

        if not u7 or u34(false) or not (#u69 == 0) then
            maybeAppendEndState()
            return
        end

        if u56_2 ~= nil then
            local v3
            v1 = 0
            local v4 = nil
            local v5 = nil

            for i, j in v2, v4, v5 do
                v3 = true

                if j.kind ~= "skeleton" then
                    v3 = true

                    if j.kind ~= "endState" then
                        v3 = j.kind == "caughtUp"
                    end
                end

                if not v3 then
                    v1 = v1 + 1
                end
            end

            if not (v1 <= u56_2) then
                maybeAppendEndState()
                return
            end
        end

        v1 = v2[#v2]

        if v1 ~= nil then
            local v6 = true

            if v1.kind ~= "skeleton" then
                v6 = true

                if v1.kind ~= "endState" then
                    v6 = v1.kind == "caughtUp"
                end
            end

            if not v6 then
                u9.addItems({u58})
            end
        end
    end

    local function commitItems(a1)
        -- Line: 332
        -- upvalues: u15 (val), u9 (val), u69 (val), SignalsExperimental (upval), a2 (val), u52 (ref)
        -- types: a1: table
        if u15 == nil then
            u9.setItems(a1)
            return
        end

        local v1 = u9.getCurrentItem(false)
        local u14 = if v1 == nil then nil else u15.identity(v1)
        local retireMissing = u15.retireMissing
        local v2 = table.clone(u9.getItems(false))

        for i, j in u69 do
            table.insert(v2, j)
        end

        retireMissing(v2)

        local u40 = u15.merge(a1)
        SignalsExperimental.batch(function() -- Line: 341; upvalues: u9 (upval), u40 (val), u15 (upval), u14 (val)
            local v1
            u9.setItems(u40)

            for i, j in u40 do
                v1 = u15.identity(j)

                if u14 ~= nil and v1 == u14 then
                    u9.goToItem(i)
                end
            end
        end)

        if a2 ~= nil then
            local v3

            for k, n in u40 do
                if n.kind == "moment" then
                    v3 = a2(n)

                    if v3 ~= nil then
                        u52[v3] = true
                    end
                end
            end
        end
    end

    local function findMomentIndex(a1) -- Line: 363; upvalues: u15 (val), u9 (val); types: a1: string?
        if a1 == nil then
            return nil
        end

        local v1 = assert(u15, "initial identity resolution requires the pending overlay")
        local v2 = a1

        for i, j in u9.getItems(false) do
            if j.kind == "moment" then
                if v1.identity(j) ~= v2 and j.moment.momentId ~= v2 then
                    if j.kind == "unavailableMoment" and j.targetId == v2 then
                        return i
                    end

                    continue
                end

                return i
            end

            if j.kind == "unavailableMoment" and j.targetId == v2 then
                return i
            end
        end

        return nil
    end

    local function isInitialMoment(a1_2)
        -- Line: 381
        -- upvalues: FFlagMomentsStatsDeepLink (upval), u18 (ref), a1 (val), u15 (val)
        local initialMomentId, v1

        if FFlagMomentsStatsDeepLink and u18 ~= nil then
            if a1_2.kind ~= "moment" and a1_2.kind ~= "avatarMoment" then
                initialMomentId = a1.initialMomentId

                if initialMomentId == nil then
                    return false
                end

                if a1_2.kind ~= "moment" and a1_2.kind ~= "avatarMoment" then
                    return false
                end

                if a1_2.moment.momentId == initialMomentId then
                    return true
                end

                v1 = false

                if u15 ~= nil then
                    v1 = u15.identity(a1_2) == initialMomentId
                end

                return v1
            end

            if a1_2.moment.momentId == u18 then
                return true
            end
        end

        initialMomentId = a1.initialMomentId

        if initialMomentId == nil then
            return false
        end

        if a1_2.kind ~= "moment" and a1_2.kind ~= "avatarMoment" then
            return false
        end

        if a1_2.moment.momentId == initialMomentId then
            return true
        end

        v1 = false

        if u15 ~= nil then
            v1 = u15.identity(a1_2) == initialMomentId
        end

        return v1
    end

    local function resolveInitialIndex(a1_2)
        -- Line: 400
        -- upvalues: findMomentIndex (val), a1 (val), u22 (val), FFlagMomentsFixTappedMomentIndex (upval), u17 (ref)
        -- upvalues: u9 (val)
        -- types: a1_2: boolean
        local v1 = findMomentIndex(a1.initialMomentId)

        if v1 ~= nil or a1_2 then
            u22(v1)

            if FFlagMomentsFixTappedMomentIndex and v1 ~= nil and not u17 then
                u17 = true
                u9.goToItem(v1)
            end
        end
    end

    local function runFetch(a1_2, a2)
        -- Line: 416
        -- upvalues: u46 (ref), u34 (val), FFlagMomentsParentTimeLimit (upval), u47 (ref), u51 (ref), u45 (ref)
        -- upvalues: u39 (val), Analytics (upval), u43 (val), u31 (val), commitItems (val), u56 (upval), u15 (val)
        -- upvalues: findMomentIndex (val), a1 (val), u22 (val), FFlagMomentsFixTappedMomentIndex (upval), u17 (ref)
        -- upvalues: u9 (val), u27 (ref), Loading_2 (val), u56_2 (ref), a4 (val), u60 (val), u68 (ref), u69 (val)
        -- upvalues: a3 (val), MomentsSurfaceLoadManager (upval), u49 (ref), u44 (ref), a5 (val), Parent (upval)
        -- upvalues: u52 (ref), dedupeAndTrack (val), FFlagMomentsStatsDeepLink (upval), RecommendationSource (upval)
        -- upvalues: u18 (ref), SignalsExperimental (upval), u50 (ref), u35 (val)
        -- upvalues: FFlagMomentsModeratedMomentPage (upval), u7 (val), appendTerminalPage (val)
        -- types: a1_2: boolean, a2: boolean?
        local v1, v2, v3, v4, v5, v6

        if u46 then
            return
        end

        if not a1_2 and not u34(false) then
            return
        end

        if FFlagMomentsParentTimeLimit and u47 then
            return
        end

        u51 = u51 + 1
        local u207 = u51
        u45 = true

        u39(false)

        local u220 = nil

        if not a1_2 then
            Analytics.reportMomentsFeedLoadMore("attempted", u43)

            if not a2 then
                u9.addItems({u56})
            end

            u27 = "LoadingMore"
            v2 = u27

            if not FFlagMomentsParentTimeLimit then
                if u15 ~= nil then
                    v3 = 0
                    v4 = u9.getItems(false)
                    v5 = nil
                    v6 = nil

                    for i, j in v4, v5, v6 do
                        v1 = true

                        if j.kind ~= "skeleton" then
                            v1 = true

                            if j.kind ~= "endState" then
                                v1 = j.kind == "caughtUp"
                            end
                        end

                        if not v1 then
                            v3 = v3 + 1
                        end
                    end

                    if v3 > 0 then
                        v2 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                    elseif u27 == "Loaded" then
                        v2 = "Empty"
                    end
                end
            elseif u47 then
                v2 = "LimitReached"
            elseif u15 ~= nil then
                v3 = 0
                v4 = u9.getItems(false)
                v5 = nil
                v6 = nil

                for k, n in v4, v5, v6 do
                    v1 = true

                    if n.kind ~= "skeleton" then
                        v1 = true

                        if n.kind ~= "endState" then
                            v1 = n.kind == "caughtUp"
                        end
                    end

                    if not v1 then
                        v3 = v3 + 1
                    end
                end

                if v3 > 0 then
                    v2 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                elseif u27 == "Loaded" then
                    v2 = "Empty"
                end
            end

            Loading_2(v2)
        else
            Analytics.reportMomentsFeedLoadAttempt(u43)
            u31(nil)

            v3 = {u56}
            commitItems(v3)

            if u15 ~= nil then
                v2 = findMomentIndex(a1.initialMomentId)

                if v2 ~= nil then
                    u22(v2)

                    if FFlagMomentsFixTappedMomentIndex and v2 ~= nil and not u17 then
                        u17 = true
                        u9.goToItem(v2)
                    end
                end
            end

            u27 = "Loading"
            v2 = u27

            if not FFlagMomentsParentTimeLimit then
                if u15 ~= nil then
                    v3 = 0
                    v4 = u9.getItems(false)
                    v5 = nil
                    v6 = nil

                    for m, i5 in v4, v5, v6 do
                        v1 = true

                        if i5.kind ~= "skeleton" then
                            v1 = true

                            if i5.kind ~= "endState" then
                                v1 = i5.kind == "caughtUp"
                            end
                        end

                        if not v1 then
                            v3 = v3 + 1
                        end
                    end

                    if v3 > 0 then
                        v2 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                    elseif u27 == "Loaded" then
                        v2 = "Empty"
                    end
                end
            elseif u47 then
                v2 = "LimitReached"
            elseif u15 ~= nil then
                v3 = 0
                v4 = u9.getItems(false)
                v5 = nil
                v6 = nil

                for i6, i7 in v4, v5, v6 do
                    v1 = true

                    if i7.kind ~= "skeleton" then
                        v1 = true

                        if i7.kind ~= "endState" then
                            v1 = i7.kind == "caughtUp"
                        end
                    end

                    if not v1 then
                        v3 = v3 + 1
                    end
                end

                if v3 > 0 then
                    v2 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                elseif u27 == "Loaded" then
                    v2 = "Empty"
                end
            end

            Loading_2(v2)

            u56_2 = a4
            u60(false)
            assert(u68, "end-state fixes require the eligibility signal")(false)
            table.clear(u69)

            if a3 then
                MomentsSurfaceLoadManager.start()
                MomentsSurfaceLoadManager.primaryDataStarted()
                MomentsSurfaceLoadManager.primaryDataNetworkFetch()

                u220 = MomentsSurfaceLoadManager.getSessionGeneration()

                if FFlagMomentsParentTimeLimit then
                    u49 = u220
                end
            end
        end

        local u192 = if not a1_2 then u44 else nil
        task.spawn(function()
            -- Line: 483
            -- upvalues: a1 (upval), u192 (val), u46 (upval), u207 (val), u51 (upval), u45 (upval), a3 (upval)
            -- upvalues: a1_2 (val), u220 (ref), MomentsSurfaceLoadManager (upval), FFlagMomentsParentTimeLimit (upval)
            -- upvalues: a5 (upval), Parent (upval), u15 (upval), commitItems (upval), findMomentIndex (upval)
            -- upvalues: u22 (upval), FFlagMomentsFixTappedMomentIndex (upval), u17 (upval), u9 (upval), u47 (upval)
            -- upvalues: u27 (upval), Loading_2 (upval), Analytics (upval), u43 (upval), u52 (upval)
            -- upvalues: dedupeAndTrack (upval), FFlagMomentsStatsDeepLink (upval), RecommendationSource (upval)
            -- upvalues: u18 (upval), SignalsExperimental (upval), u44 (upval), u50 (upval), u35 (upval)
            -- upvalues: FFlagMomentsModeratedMomentPage (upval), a4 (upval), u7 (upval), appendTerminalPage (upval)
            -- upvalues: u31 (upval), u39 (upval)
            local success, err = pcall(a1.fetchAsync, u192)

            if not u46 and u207 == u51 then
                local v1, v2, v3, v4, v5, v6, v7, v8, v9
                u45 = false
                local v10 = a3

                if v10 then
                    v10 = a1_2

                    if v10 then
                        v10 = false

                        if u220 ~= nil then
                            v10 = MomentsSurfaceLoadManager.getSessionGeneration() == u220
                        end
                    end
                end

                if v10 then
                    MomentsSurfaceLoadManager.primaryDataResponseReceived()
                end

                local v11 = if not FFlagMomentsParentTimeLimit or success or a5 == nil then
                    nil
                else
                    require(Parent.DataHydration.MomentsParseMomentsLimitError)(err)

                if v11 ~= nil then
                    local v12

                    if not a1_2 or u15 == nil then
                        v12 = u9.getItems(false)
                        v5 = v12[#v12]

                        if v5 ~= nil and v5.kind == "skeleton" then
                            u9.removeItem(#v12)
                        end
                    else
                        commitItems({})

                        v12 = findMomentIndex(a1.initialMomentId)
                        u22(v12)

                        if FFlagMomentsFixTappedMomentIndex and v12 ~= nil and not u17 then
                            u17 = true
                            u9.goToItem(v12)
                        end
                    end

                    u47 = true
                    a5.markLimitReached(v11.limitSeconds)

                    u27 = if u9.getCount(false) ~= 0 then "Loaded" else "Empty"
                    v6 = u27

                    if not FFlagMomentsParentTimeLimit then
                        if u15 ~= nil then
                            v7 = 0
                            v9 = u9.getItems(false)
                            v1 = nil
                            v2 = nil

                            for i14, i15 in v9, v1, v2 do
                                v4 = true

                                if i15.kind ~= "skeleton" then
                                    v4 = true

                                    if i15.kind ~= "endState" then
                                        v4 = i15.kind == "caughtUp"
                                    end
                                end

                                if not v4 then
                                    v7 = v7 + 1
                                end
                            end

                            if v7 > 0 then
                                v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                            elseif u27 == "Loaded" then
                                v6 = "Empty"
                            end
                        end
                    elseif u47 then
                        v6 = "LimitReached"
                    elseif u15 ~= nil then
                        v7 = 0
                        v9 = u9.getItems(false)
                        v1 = nil
                        v2 = nil

                        for i16, i17 in v9, v1, v2 do
                            v4 = true

                            if i17.kind ~= "skeleton" then
                                v4 = true

                                if i17.kind ~= "endState" then
                                    v4 = i17.kind == "caughtUp"
                                end
                            end

                            if not v4 then
                                v7 = v7 + 1
                            end
                        end

                        if v7 > 0 then
                            v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                        elseif u27 == "Loaded" then
                            v6 = "Empty"
                        end
                    end

                    Loading_2(v6)

                    if not a1_2 then
                        Analytics.reportMomentsFeedLoadMore("failed", u43, "parentalTimeLimitReached")
                    else
                        Analytics.reportMomentsFeedState("failed", u43, "parentalTimeLimitReached")
                    end

                    if v10 then
                        MomentsSurfaceLoadManager.abort("parentalTimeLimitReached")
                    end

                    return
                end

                local u349 = if not success or type(err) ~= "table" then
                    nil
                else
                    if type(err.items) ~= "table" then nil else err

                if u349 ~= nil then
                    local u189, v13, v14

                    if not a1_2 then
                        u189 = dedupeAndTrack(u349.items)
                        v6 = table.clone(u9.getItems(false))
                        v7 = v6[#v6]

                        if v7 ~= nil and v7.kind == "skeleton" then
                            table.remove(v6)
                        end

                        for i8, i9 in u189 do
                            table.insert(v6, i9)
                        end

                        commitItems(v6)
                    else
                        u52 = {}
                        u189 = dedupeAndTrack(u349.items)

                        local function commitFirstPage()
                            -- Line: 548
                            -- upvalues: commitItems (upval), u189 (ref), u15 (upval), findMomentIndex (upval)
                            -- upvalues: a1 (upval), u22 (upval), FFlagMomentsFixTappedMomentIndex (upval), u17 (upval)
                            -- upvalues: u9 (upval), u349 (val), FFlagMomentsStatsDeepLink (upval)
                            -- upvalues: RecommendationSource (upval), u18 (upval)
                            commitItems(u189)

                            if u15 ~= nil then
                                local v1 = findMomentIndex(a1.initialMomentId)
                                u22(v1)

                                if FFlagMomentsFixTappedMomentIndex and v1 ~= nil and not u17 then
                                    u17 = true
                                    u9.goToItem(v1)
                                end

                                if FFlagMomentsFixTappedMomentIndex then
                                    u17 = true
                                end

                                v1 = findMomentIndex(u349.initialMomentId)

                                if v1 ~= nil then
                                    u9.goToItem(v1)
                                end
                            end

                            if FFlagMomentsStatsDeepLink
                                and u349.initialMomentId ~= nil
                                and a1.recommendationSource == RecommendationSource.Profile then
                                for i, j in u9.getItems(false) do
                                    if j.kind ~= "moment" and j.kind ~= "avatarMoment" then
                                        continue
                                    end

                                    if j.moment.momentId == u349.initialMomentId then
                                        u18 = u349.initialMomentId
                                        u9.goToItem(i)

                                        return
                                    end
                                end
                            end
                        end

                        if not FFlagMomentsFixTappedMomentIndex then
                            commitFirstPage()
                        else
                            SignalsExperimental.batch(commitFirstPage)
                        end
                    end

                    u44 = u349.nextCursor
                    u50 = if a1_2 then 0 else if #u189 ~= 0 then 0 else u50 + 1
                    v6 = u35
                    v7 = false

                    if u349.nextCursor ~= nil then
                        v7 = u50 < 3
                    end

                    v6(v7)

                    u27 = if u9.getCount(false) ~= 0 then "Loaded" else "Empty"
                    v7 = u27

                    if not FFlagMomentsParentTimeLimit then
                        if u15 ~= nil then
                            v8 = 0
                            v1 = u9.getItems(false)
                            v2 = nil
                            v13 = nil

                            for i10, i11 in v1, v2, v13 do
                                v14 = true

                                if i11.kind ~= "skeleton" then
                                    v14 = true

                                    if i11.kind ~= "endState" then
                                        v14 = i11.kind == "caughtUp"
                                    end
                                end

                                if not v14 then
                                    v8 = v8 + 1
                                end
                            end

                            if v8 > 0 then
                                v7 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                            elseif u27 == "Loaded" then
                                v7 = "Empty"
                            end
                        end
                    elseif u47 then
                        v7 = "LimitReached"
                    elseif u15 ~= nil then
                        v8 = 0
                        v1 = u9.getItems(false)
                        v2 = nil
                        v13 = nil

                        for i12, i13 in v1, v2, v13 do
                            v14 = true

                            if i13.kind ~= "skeleton" then
                                v14 = true

                                if i13.kind ~= "endState" then
                                    v14 = i13.kind == "caughtUp"
                                end
                            end

                            if not v14 then
                                v8 = v8 + 1
                            end
                        end

                        if v8 > 0 then
                            v7 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                        elseif u27 == "Loaded" then
                            v7 = "Empty"
                        end
                    end

                    Loading_2(v7)

                    if a1_2 then
                        Analytics.reportMomentsFeedState(if v6 ~= "Loaded" then "empty" else "loaded", u43, nil)
                    end

                    if v10 then
                        v7 = u9.getCurrentItem(false)

                        if not FFlagMomentsModeratedMomentPage or v7 == nil then
                            if v6 ~= "Loaded" then
                                MomentsSurfaceLoadManager.abort("empty")
                            else
                                MomentsSurfaceLoadManager.primaryDataReady()
                            end
                        elseif v7.kind == "unavailableMoment" then
                            MomentsSurfaceLoadManager.abort("unavailable")
                        elseif v6 ~= "Loaded" then
                            MomentsSurfaceLoadManager.abort("empty")
                        else
                            MomentsSurfaceLoadManager.primaryDataReady()
                        end
                    end

                    if u349.onAccepted ~= nil then
                        u349.onAccepted()
                    end

                    if a4 ~= nil or u7 then
                        appendTerminalPage()
                    end

                    return
                end

                if not a1_2 then
                    v5 = u9.getItems(false)
                    v6 = v5[#v5]

                    if v6 ~= nil and v6.kind == "skeleton" then
                        u9.removeItem(#v5)
                    end

                    u39(true)

                    u27 = if u9.getCount(false) ~= 0 then "Loaded" else "Empty"
                    v6 = u27

                    if not FFlagMomentsParentTimeLimit then
                        if u15 ~= nil then
                            v7 = 0
                            v9 = u9.getItems(false)
                            v1 = nil
                            v2 = nil

                            for i, j in v9, v1, v2 do
                                v4 = true

                                if j.kind ~= "skeleton" then
                                    v4 = true

                                    if j.kind ~= "endState" then
                                        v4 = j.kind == "caughtUp"
                                    end
                                end

                                if not v4 then
                                    v7 = v7 + 1
                                end
                            end

                            if v7 > 0 then
                                v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                            elseif u27 == "Loaded" then
                                v6 = "Empty"
                            end
                        end
                    elseif u47 then
                        v6 = "LimitReached"
                    elseif u15 ~= nil then
                        v7 = 0
                        v9 = u9.getItems(false)
                        v1 = nil
                        v2 = nil

                        for k, n in v9, v1, v2 do
                            v4 = true

                            if n.kind ~= "skeleton" then
                                v4 = true

                                if n.kind ~= "endState" then
                                    v4 = n.kind == "caughtUp"
                                end
                            end

                            if not v4 then
                                v7 = v7 + 1
                            end
                        end

                        if v7 > 0 then
                            v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                        elseif u27 == "Loaded" then
                            v6 = "Empty"
                        end
                    end

                    Loading_2(v6)

                    v8 = if not success then "requestFailed" else "malformedResponse"
                    Analytics.reportMomentsFeedLoadMore("failed", u43, v8)

                    return
                end

                if u15 == nil then
                    u9.reset()
                else
                    commitItems({})

                    v5 = findMomentIndex(a1.initialMomentId)
                    u22(v5)

                    if FFlagMomentsFixTappedMomentIndex and v5 ~= nil and not u17 then
                        u17 = true
                        u9.goToItem(v5)
                    end
                end

                u31(if not success then tostring(err) else "Malformed feed batch")

                u27 = "Failed"
                v5 = u27

                if not FFlagMomentsParentTimeLimit then
                    if u15 ~= nil then
                        v6 = 0
                        v8 = u9.getItems(false)
                        v9 = nil
                        v1 = nil

                        for m, i5 in v8, v9, v1 do
                            v3 = true

                            if i5.kind ~= "skeleton" then
                                v3 = true

                                if i5.kind ~= "endState" then
                                    v3 = i5.kind == "caughtUp"
                                end
                            end

                            if not v3 then
                                v6 = v6 + 1
                            end
                        end

                        if v6 > 0 then
                            v5 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                        elseif u27 == "Loaded" then
                            v5 = "Empty"
                        end
                    end
                elseif u47 then
                    v5 = "LimitReached"
                elseif u15 ~= nil then
                    v6 = 0
                    v8 = u9.getItems(false)
                    v9 = nil
                    v1 = nil

                    for i6, i7 in v8, v9, v1 do
                        v3 = true

                        if i7.kind ~= "skeleton" then
                            v3 = true

                            if i7.kind ~= "endState" then
                                v3 = i7.kind == "caughtUp"
                            end
                        end

                        if not v3 then
                            v6 = v6 + 1
                        end
                    end

                    if v6 > 0 then
                        v5 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                    elseif u27 == "Loaded" then
                        v5 = "Empty"
                    end
                end

                Loading_2(v5)

                v8 = if not success then "requestFailed" else "malformedResponse"
                Analytics.reportMomentsFeedState("failed", u43, v8)

                if not v10 then
                    return
                end

                MomentsSurfaceLoadManager.abort("failed")
            end
        end)
    end

    local function loadInitial() -- Line: 679; upvalues: runFetch (val)
        runFetch(true)
    end

    local function loadMore()
        -- Line: 683
        -- upvalues: u15 (val), u51 (ref), u30 (val), a4 (val), u59 (val), u45 (ref), u38 (val), u46 (ref), u34 (val)
        -- upvalues: FFlagMomentsParentTimeLimit (upval), u47 (ref), u39 (val), Analytics (upval), u43 (val), u9 (val)
        -- upvalues: u56 (upval), u27 (ref), isTerminalPage (upval), Loading_2 (val), u44 (ref), a1 (val), a3 (val)
        -- upvalues: MomentsSurfaceLoadManager (upval), a5 (val), Parent (upval), commitItems (val)
        -- upvalues: findMomentIndex (val), u22 (val), FFlagMomentsFixTappedMomentIndex (upval), u17 (ref), u52 (ref)
        -- upvalues: dedupeAndTrack (val), FFlagMomentsStatsDeepLink (upval), RecommendationSource (upval), u18 (ref)
        -- upvalues: SignalsExperimental (upval), u50 (ref), u35 (val), FFlagMomentsModeratedMomentPage (upval)
        -- upvalues: u7 (val), appendTerminalPage (val), u31 (val)
        local spawn, u83, u85, u90, u94, v1, v2, v3, v4, v5, v6

        if u15 == nil then
            if a4 ~= nil and u59(false) then
                return
            end

            if not u45 and not u38(false) then
                if u46 or not u34(false) then
                    return
                end

                if FFlagMomentsParentTimeLimit and u47 then
                    return
                end

                u51 = u51 + 1
                u90 = u51
                u45 = true

                u39(false)

                u94 = nil
                Analytics.reportMomentsFeedLoadMore("attempted", u43)

                v3 = {u56}
                u9.addItems(v3)

                u27 = "LoadingMore"
                v2 = u27

                if not FFlagMomentsParentTimeLimit then
                    if u15 ~= nil then
                        v3 = 0
                        v4 = u9.getItems(false)
                        v5 = nil
                        v6 = nil

                        for m, i5 in v4, v5, v6 do
                            v1 = true

                            if i5.kind ~= "skeleton" then
                                v1 = isTerminalPage(i5)
                            end

                            if not v1 then
                                v3 = v3 + 1
                            end
                        end

                        if v3 > 0 then
                            v2 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                        elseif u27 == "Loaded" then
                            v2 = "Empty"
                        end
                    end
                elseif u47 then
                    v2 = "LimitReached"
                elseif u15 ~= nil then
                    v3 = 0
                    v4 = u9.getItems(false)
                    v5 = nil
                    v6 = nil

                    for i6, i7 in v4, v5, v6 do
                        v1 = true

                        if i7.kind ~= "skeleton" then
                            v1 = isTerminalPage(i7)
                        end

                        if not v1 then
                            v3 = v3 + 1
                        end
                    end

                    if v3 > 0 then
                        v2 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                    elseif u27 == "Loaded" then
                        v2 = "Empty"
                    end
                end

                Loading_2(v2)

                u83 = u44
                spawn = task.spawn
                u85 = false

                spawn(function()
                    -- Line: 483
                    -- upvalues: a1 (upval), u83 (val), u46 (upval), u90 (val), u51 (upval), u45 (upval), a3 (upval)
                    -- upvalues: u85 (val), u94 (ref), MomentsSurfaceLoadManager (upval)
                    -- upvalues: FFlagMomentsParentTimeLimit (upval), a5 (upval), Parent (upval), u15 (upval)
                    -- upvalues: commitItems (upval), findMomentIndex (upval), u22 (upval)
                    -- upvalues: FFlagMomentsFixTappedMomentIndex (upval), u17 (upval), u9 (upval), u47 (upval)
                    -- upvalues: u27 (upval), Loading_2 (upval), Analytics (upval), u43 (upval), u52 (upval)
                    -- upvalues: dedupeAndTrack (upval), FFlagMomentsStatsDeepLink (upval), RecommendationSource (upval)
                    -- upvalues: u18 (upval), SignalsExperimental (upval), u44 (upval), u50 (upval), u35 (upval)
                    -- upvalues: FFlagMomentsModeratedMomentPage (upval), a4 (upval), u7 (upval)
                    -- upvalues: appendTerminalPage (upval), u31 (upval), u39 (upval)
                    local success, err = pcall(a1.fetchAsync, u83)

                    if not u46 and u90 == u51 then
                        local v1, v2, v3, v4, v5, v6, v7, v8, v9
                        u45 = false
                        local v10 = a3

                        if v10 then
                            v10 = u85

                            if v10 then
                                v10 = false

                                if u94 ~= nil then
                                    v10 = MomentsSurfaceLoadManager.getSessionGeneration() == u94
                                end
                            end
                        end

                        if v10 then
                            MomentsSurfaceLoadManager.primaryDataResponseReceived()
                        end

                        local v11 = if not FFlagMomentsParentTimeLimit or success or a5 == nil then
                            nil
                        else
                            require(Parent.DataHydration.MomentsParseMomentsLimitError)(err)

                        if v11 ~= nil then
                            local v12

                            if not u85 or u15 == nil then
                                v12 = u9.getItems(false)
                                v5 = v12[#v12]

                                if v5 ~= nil and v5.kind == "skeleton" then
                                    u9.removeItem(#v12)
                                end
                            else
                                commitItems({})

                                v12 = findMomentIndex(a1.initialMomentId)
                                u22(v12)

                                if FFlagMomentsFixTappedMomentIndex and v12 ~= nil and not u17 then
                                    u17 = true
                                    u9.goToItem(v12)
                                end
                            end

                            u47 = true
                            a5.markLimitReached(v11.limitSeconds)

                            u27 = if u9.getCount(false) ~= 0 then "Loaded" else "Empty"
                            v6 = u27

                            if not FFlagMomentsParentTimeLimit then
                                if u15 ~= nil then
                                    v7 = 0
                                    v9 = u9.getItems(false)
                                    v1 = nil
                                    v2 = nil

                                    for i14, i15 in v9, v1, v2 do
                                        v4 = true

                                        if i15.kind ~= "skeleton" then
                                            v4 = true

                                            if i15.kind ~= "endState" then
                                                v4 = i15.kind == "caughtUp"
                                            end
                                        end

                                        if not v4 then
                                            v7 = v7 + 1
                                        end
                                    end

                                    if v7 > 0 then
                                        v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                    elseif u27 == "Loaded" then
                                        v6 = "Empty"
                                    end
                                end
                            elseif u47 then
                                v6 = "LimitReached"
                            elseif u15 ~= nil then
                                v7 = 0
                                v9 = u9.getItems(false)
                                v1 = nil
                                v2 = nil

                                for i16, i17 in v9, v1, v2 do
                                    v4 = true

                                    if i17.kind ~= "skeleton" then
                                        v4 = true

                                        if i17.kind ~= "endState" then
                                            v4 = i17.kind == "caughtUp"
                                        end
                                    end

                                    if not v4 then
                                        v7 = v7 + 1
                                    end
                                end

                                if v7 > 0 then
                                    v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                elseif u27 == "Loaded" then
                                    v6 = "Empty"
                                end
                            end

                            Loading_2(v6)

                            if not u85 then
                                Analytics.reportMomentsFeedLoadMore("failed", u43, "parentalTimeLimitReached")
                            else
                                Analytics.reportMomentsFeedState("failed", u43, "parentalTimeLimitReached")
                            end

                            if v10 then
                                MomentsSurfaceLoadManager.abort("parentalTimeLimitReached")
                            end

                            return
                        end

                        local u349 = if not success or type(err) ~= "table" then
                            nil
                        else
                            if type(err.items) ~= "table" then nil else err

                        if u349 ~= nil then
                            local u189, v13, v14

                            if not u85 then
                                u189 = dedupeAndTrack(u349.items)
                                v6 = table.clone(u9.getItems(false))
                                v7 = v6[#v6]

                                if v7 ~= nil and v7.kind == "skeleton" then
                                    table.remove(v6)
                                end

                                for i8, i9 in u189 do
                                    table.insert(v6, i9)
                                end

                                commitItems(v6)
                            else
                                u52 = {}
                                u189 = dedupeAndTrack(u349.items)

                                local function commitFirstPage()
                                    -- Line: 548
                                    -- upvalues: commitItems (upval), u189 (ref), u15 (upval), findMomentIndex (upval)
                                    -- upvalues: a1 (upval), u22 (upval), FFlagMomentsFixTappedMomentIndex (upval)
                                    -- upvalues: u17 (upval), u9 (upval), u349 (val), FFlagMomentsStatsDeepLink (upval)
                                    -- upvalues: RecommendationSource (upval), u18 (upval)
                                    commitItems(u189)

                                    if u15 ~= nil then
                                        local v1 = findMomentIndex(a1.initialMomentId)
                                        u22(v1)

                                        if FFlagMomentsFixTappedMomentIndex and v1 ~= nil and not u17 then
                                            u17 = true
                                            u9.goToItem(v1)
                                        end

                                        if FFlagMomentsFixTappedMomentIndex then
                                            u17 = true
                                        end

                                        v1 = findMomentIndex(u349.initialMomentId)

                                        if v1 ~= nil then
                                            u9.goToItem(v1)
                                        end
                                    end

                                    if FFlagMomentsStatsDeepLink
                                        and u349.initialMomentId ~= nil
                                        and a1.recommendationSource == RecommendationSource.Profile then
                                        for i, j in u9.getItems(false) do
                                            if j.kind ~= "moment" and j.kind ~= "avatarMoment" then
                                                continue
                                            end

                                            if j.moment.momentId == u349.initialMomentId then
                                                u18 = u349.initialMomentId
                                                u9.goToItem(i)

                                                return
                                            end
                                        end
                                    end
                                end

                                if not FFlagMomentsFixTappedMomentIndex then
                                    commitFirstPage()
                                else
                                    SignalsExperimental.batch(commitFirstPage)
                                end
                            end

                            u44 = u349.nextCursor
                            u50 = if u85 then 0 else if #u189 ~= 0 then 0 else u50 + 1
                            v6 = u35
                            v7 = false

                            if u349.nextCursor ~= nil then
                                v7 = u50 < 3
                            end

                            v6(v7)

                            u27 = if u9.getCount(false) ~= 0 then "Loaded" else "Empty"
                            v7 = u27

                            if not FFlagMomentsParentTimeLimit then
                                if u15 ~= nil then
                                    v8 = 0
                                    v1 = u9.getItems(false)
                                    v2 = nil
                                    v13 = nil

                                    for i10, i11 in v1, v2, v13 do
                                        v14 = true

                                        if i11.kind ~= "skeleton" then
                                            v14 = true

                                            if i11.kind ~= "endState" then
                                                v14 = i11.kind == "caughtUp"
                                            end
                                        end

                                        if not v14 then
                                            v8 = v8 + 1
                                        end
                                    end

                                    if v8 > 0 then
                                        v7 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                    elseif u27 == "Loaded" then
                                        v7 = "Empty"
                                    end
                                end
                            elseif u47 then
                                v7 = "LimitReached"
                            elseif u15 ~= nil then
                                v8 = 0
                                v1 = u9.getItems(false)
                                v2 = nil
                                v13 = nil

                                for i12, i13 in v1, v2, v13 do
                                    v14 = true

                                    if i13.kind ~= "skeleton" then
                                        v14 = true

                                        if i13.kind ~= "endState" then
                                            v14 = i13.kind == "caughtUp"
                                        end
                                    end

                                    if not v14 then
                                        v8 = v8 + 1
                                    end
                                end

                                if v8 > 0 then
                                    v7 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                elseif u27 == "Loaded" then
                                    v7 = "Empty"
                                end
                            end

                            Loading_2(v7)

                            if u85 then
                                Analytics.reportMomentsFeedState(if v6 ~= "Loaded" then "empty" else "loaded", u43, nil)
                            end

                            if v10 then
                                v7 = u9.getCurrentItem(false)

                                if not FFlagMomentsModeratedMomentPage or v7 == nil then
                                    if v6 ~= "Loaded" then
                                        MomentsSurfaceLoadManager.abort("empty")
                                    else
                                        MomentsSurfaceLoadManager.primaryDataReady()
                                    end
                                elseif v7.kind == "unavailableMoment" then
                                    MomentsSurfaceLoadManager.abort("unavailable")
                                elseif v6 ~= "Loaded" then
                                    MomentsSurfaceLoadManager.abort("empty")
                                else
                                    MomentsSurfaceLoadManager.primaryDataReady()
                                end
                            end

                            if u349.onAccepted ~= nil then
                                u349.onAccepted()
                            end

                            if a4 ~= nil or u7 then
                                appendTerminalPage()
                            end

                            return
                        end

                        if not u85 then
                            v5 = u9.getItems(false)
                            v6 = v5[#v5]

                            if v6 ~= nil and v6.kind == "skeleton" then
                                u9.removeItem(#v5)
                            end

                            u39(true)

                            u27 = if u9.getCount(false) ~= 0 then "Loaded" else "Empty"
                            v6 = u27

                            if not FFlagMomentsParentTimeLimit then
                                if u15 ~= nil then
                                    v7 = 0
                                    v9 = u9.getItems(false)
                                    v1 = nil
                                    v2 = nil

                                    for i, j in v9, v1, v2 do
                                        v4 = true

                                        if j.kind ~= "skeleton" then
                                            v4 = true

                                            if j.kind ~= "endState" then
                                                v4 = j.kind == "caughtUp"
                                            end
                                        end

                                        if not v4 then
                                            v7 = v7 + 1
                                        end
                                    end

                                    if v7 > 0 then
                                        v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                    elseif u27 == "Loaded" then
                                        v6 = "Empty"
                                    end
                                end
                            elseif u47 then
                                v6 = "LimitReached"
                            elseif u15 ~= nil then
                                v7 = 0
                                v9 = u9.getItems(false)
                                v1 = nil
                                v2 = nil

                                for k, n in v9, v1, v2 do
                                    v4 = true

                                    if n.kind ~= "skeleton" then
                                        v4 = true

                                        if n.kind ~= "endState" then
                                            v4 = n.kind == "caughtUp"
                                        end
                                    end

                                    if not v4 then
                                        v7 = v7 + 1
                                    end
                                end

                                if v7 > 0 then
                                    v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                elseif u27 == "Loaded" then
                                    v6 = "Empty"
                                end
                            end

                            Loading_2(v6)

                            v8 = if not success then "requestFailed" else "malformedResponse"
                            Analytics.reportMomentsFeedLoadMore("failed", u43, v8)

                            return
                        end

                        if u15 == nil then
                            u9.reset()
                        else
                            commitItems({})

                            v5 = findMomentIndex(a1.initialMomentId)
                            u22(v5)

                            if FFlagMomentsFixTappedMomentIndex and v5 ~= nil and not u17 then
                                u17 = true
                                u9.goToItem(v5)
                            end
                        end

                        u31(if not success then tostring(err) else "Malformed feed batch")

                        u27 = "Failed"
                        v5 = u27

                        if not FFlagMomentsParentTimeLimit then
                            if u15 ~= nil then
                                v6 = 0
                                v8 = u9.getItems(false)
                                v9 = nil
                                v1 = nil

                                for m, i5 in v8, v9, v1 do
                                    v3 = true

                                    if i5.kind ~= "skeleton" then
                                        v3 = true

                                        if i5.kind ~= "endState" then
                                            v3 = i5.kind == "caughtUp"
                                        end
                                    end

                                    if not v3 then
                                        v6 = v6 + 1
                                    end
                                end

                                if v6 > 0 then
                                    v5 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                elseif u27 == "Loaded" then
                                    v5 = "Empty"
                                end
                            end
                        elseif u47 then
                            v5 = "LimitReached"
                        elseif u15 ~= nil then
                            v6 = 0
                            v8 = u9.getItems(false)
                            v9 = nil
                            v1 = nil

                            for i6, i7 in v8, v9, v1 do
                                v3 = true

                                if i7.kind ~= "skeleton" then
                                    v3 = true

                                    if i7.kind ~= "endState" then
                                        v3 = i7.kind == "caughtUp"
                                    end
                                end

                                if not v3 then
                                    v6 = v6 + 1
                                end
                            end

                            if v6 > 0 then
                                v5 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                            elseif u27 == "Loaded" then
                                v5 = "Empty"
                            end
                        end

                        Loading_2(v5)

                        v8 = if not success then "requestFailed" else "malformedResponse"
                        Analytics.reportMomentsFeedState("failed", u43, v8)

                        if not v10 then
                            return
                        end

                        MomentsSurfaceLoadManager.abort("failed")
                    end
                end)

                return
            end

            return
        end

        if u51 ~= 0 and u30(false) == nil then
            if a4 ~= nil and u59(false) then
                return
            end

            if not u45 and not u38(false) then
                if u46 or not u34(false) then
                    return
                end

                if FFlagMomentsParentTimeLimit and u47 then
                    return
                end

                u51 = u51 + 1
                u90 = u51
                u45 = true

                u39(false)

                u94 = nil
                Analytics.reportMomentsFeedLoadMore("attempted", u43)

                v3 = {u56}
                u9.addItems(v3)

                u27 = "LoadingMore"
                v2 = u27

                if not FFlagMomentsParentTimeLimit then
                    if u15 ~= nil then
                        v3 = 0
                        v4 = u9.getItems(false)
                        v5 = nil
                        v6 = nil

                        for i, j in v4, v5, v6 do
                            v1 = true

                            if j.kind ~= "skeleton" then
                                v1 = isTerminalPage(j)
                            end

                            if not v1 then
                                v3 = v3 + 1
                            end
                        end

                        if v3 > 0 then
                            v2 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                        elseif u27 == "Loaded" then
                            v2 = "Empty"
                        end
                    end
                elseif u47 then
                    v2 = "LimitReached"
                elseif u15 ~= nil then
                    v3 = 0
                    v4 = u9.getItems(false)
                    v5 = nil
                    v6 = nil

                    for k, n in v4, v5, v6 do
                        v1 = true

                        if n.kind ~= "skeleton" then
                            v1 = isTerminalPage(n)
                        end

                        if not v1 then
                            v3 = v3 + 1
                        end
                    end

                    if v3 > 0 then
                        v2 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                    elseif u27 == "Loaded" then
                        v2 = "Empty"
                    end
                end

                Loading_2(v2)

                u83 = u44
                spawn = task.spawn
                u85 = false

                spawn(function()
                    -- Line: 483
                    -- upvalues: a1 (upval), u83 (val), u46 (upval), u90 (val), u51 (upval), u45 (upval), a3 (upval)
                    -- upvalues: u85 (val), u94 (ref), MomentsSurfaceLoadManager (upval)
                    -- upvalues: FFlagMomentsParentTimeLimit (upval), a5 (upval), Parent (upval), u15 (upval)
                    -- upvalues: commitItems (upval), findMomentIndex (upval), u22 (upval)
                    -- upvalues: FFlagMomentsFixTappedMomentIndex (upval), u17 (upval), u9 (upval), u47 (upval)
                    -- upvalues: u27 (upval), Loading_2 (upval), Analytics (upval), u43 (upval), u52 (upval)
                    -- upvalues: dedupeAndTrack (upval), FFlagMomentsStatsDeepLink (upval), RecommendationSource (upval)
                    -- upvalues: u18 (upval), SignalsExperimental (upval), u44 (upval), u50 (upval), u35 (upval)
                    -- upvalues: FFlagMomentsModeratedMomentPage (upval), a4 (upval), u7 (upval)
                    -- upvalues: appendTerminalPage (upval), u31 (upval), u39 (upval)
                    local success, err = pcall(a1.fetchAsync, u83)

                    if not u46 and u90 == u51 then
                        local v1, v2, v3, v4, v5, v6, v7, v8, v9
                        u45 = false
                        local v10 = a3

                        if v10 then
                            v10 = u85

                            if v10 then
                                v10 = false

                                if u94 ~= nil then
                                    v10 = MomentsSurfaceLoadManager.getSessionGeneration() == u94
                                end
                            end
                        end

                        if v10 then
                            MomentsSurfaceLoadManager.primaryDataResponseReceived()
                        end

                        local v11 = if not FFlagMomentsParentTimeLimit or success or a5 == nil then
                            nil
                        else
                            require(Parent.DataHydration.MomentsParseMomentsLimitError)(err)

                        if v11 ~= nil then
                            local v12

                            if not u85 or u15 == nil then
                                v12 = u9.getItems(false)
                                v5 = v12[#v12]

                                if v5 ~= nil and v5.kind == "skeleton" then
                                    u9.removeItem(#v12)
                                end
                            else
                                commitItems({})

                                v12 = findMomentIndex(a1.initialMomentId)
                                u22(v12)

                                if FFlagMomentsFixTappedMomentIndex and v12 ~= nil and not u17 then
                                    u17 = true
                                    u9.goToItem(v12)
                                end
                            end

                            u47 = true
                            a5.markLimitReached(v11.limitSeconds)

                            u27 = if u9.getCount(false) ~= 0 then "Loaded" else "Empty"
                            v6 = u27

                            if not FFlagMomentsParentTimeLimit then
                                if u15 ~= nil then
                                    v7 = 0
                                    v9 = u9.getItems(false)
                                    v1 = nil
                                    v2 = nil

                                    for i14, i15 in v9, v1, v2 do
                                        v4 = true

                                        if i15.kind ~= "skeleton" then
                                            v4 = true

                                            if i15.kind ~= "endState" then
                                                v4 = i15.kind == "caughtUp"
                                            end
                                        end

                                        if not v4 then
                                            v7 = v7 + 1
                                        end
                                    end

                                    if v7 > 0 then
                                        v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                    elseif u27 == "Loaded" then
                                        v6 = "Empty"
                                    end
                                end
                            elseif u47 then
                                v6 = "LimitReached"
                            elseif u15 ~= nil then
                                v7 = 0
                                v9 = u9.getItems(false)
                                v1 = nil
                                v2 = nil

                                for i16, i17 in v9, v1, v2 do
                                    v4 = true

                                    if i17.kind ~= "skeleton" then
                                        v4 = true

                                        if i17.kind ~= "endState" then
                                            v4 = i17.kind == "caughtUp"
                                        end
                                    end

                                    if not v4 then
                                        v7 = v7 + 1
                                    end
                                end

                                if v7 > 0 then
                                    v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                elseif u27 == "Loaded" then
                                    v6 = "Empty"
                                end
                            end

                            Loading_2(v6)

                            if not u85 then
                                Analytics.reportMomentsFeedLoadMore("failed", u43, "parentalTimeLimitReached")
                            else
                                Analytics.reportMomentsFeedState("failed", u43, "parentalTimeLimitReached")
                            end

                            if v10 then
                                MomentsSurfaceLoadManager.abort("parentalTimeLimitReached")
                            end

                            return
                        end

                        local u349 = if not success or type(err) ~= "table" then
                            nil
                        else
                            if type(err.items) ~= "table" then nil else err

                        if u349 ~= nil then
                            local u189, v13, v14

                            if not u85 then
                                u189 = dedupeAndTrack(u349.items)
                                v6 = table.clone(u9.getItems(false))
                                v7 = v6[#v6]

                                if v7 ~= nil and v7.kind == "skeleton" then
                                    table.remove(v6)
                                end

                                for i8, i9 in u189 do
                                    table.insert(v6, i9)
                                end

                                commitItems(v6)
                            else
                                u52 = {}
                                u189 = dedupeAndTrack(u349.items)

                                local function commitFirstPage()
                                    -- Line: 548
                                    -- upvalues: commitItems (upval), u189 (ref), u15 (upval), findMomentIndex (upval)
                                    -- upvalues: a1 (upval), u22 (upval), FFlagMomentsFixTappedMomentIndex (upval)
                                    -- upvalues: u17 (upval), u9 (upval), u349 (val), FFlagMomentsStatsDeepLink (upval)
                                    -- upvalues: RecommendationSource (upval), u18 (upval)
                                    commitItems(u189)

                                    if u15 ~= nil then
                                        local v1 = findMomentIndex(a1.initialMomentId)
                                        u22(v1)

                                        if FFlagMomentsFixTappedMomentIndex and v1 ~= nil and not u17 then
                                            u17 = true
                                            u9.goToItem(v1)
                                        end

                                        if FFlagMomentsFixTappedMomentIndex then
                                            u17 = true
                                        end

                                        v1 = findMomentIndex(u349.initialMomentId)

                                        if v1 ~= nil then
                                            u9.goToItem(v1)
                                        end
                                    end

                                    if FFlagMomentsStatsDeepLink
                                        and u349.initialMomentId ~= nil
                                        and a1.recommendationSource == RecommendationSource.Profile then
                                        for i, j in u9.getItems(false) do
                                            if j.kind ~= "moment" and j.kind ~= "avatarMoment" then
                                                continue
                                            end

                                            if j.moment.momentId == u349.initialMomentId then
                                                u18 = u349.initialMomentId
                                                u9.goToItem(i)

                                                return
                                            end
                                        end
                                    end
                                end

                                if not FFlagMomentsFixTappedMomentIndex then
                                    commitFirstPage()
                                else
                                    SignalsExperimental.batch(commitFirstPage)
                                end
                            end

                            u44 = u349.nextCursor
                            u50 = if u85 then 0 else if #u189 ~= 0 then 0 else u50 + 1
                            v6 = u35
                            v7 = false

                            if u349.nextCursor ~= nil then
                                v7 = u50 < 3
                            end

                            v6(v7)

                            u27 = if u9.getCount(false) ~= 0 then "Loaded" else "Empty"
                            v7 = u27

                            if not FFlagMomentsParentTimeLimit then
                                if u15 ~= nil then
                                    v8 = 0
                                    v1 = u9.getItems(false)
                                    v2 = nil
                                    v13 = nil

                                    for i10, i11 in v1, v2, v13 do
                                        v14 = true

                                        if i11.kind ~= "skeleton" then
                                            v14 = true

                                            if i11.kind ~= "endState" then
                                                v14 = i11.kind == "caughtUp"
                                            end
                                        end

                                        if not v14 then
                                            v8 = v8 + 1
                                        end
                                    end

                                    if v8 > 0 then
                                        v7 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                    elseif u27 == "Loaded" then
                                        v7 = "Empty"
                                    end
                                end
                            elseif u47 then
                                v7 = "LimitReached"
                            elseif u15 ~= nil then
                                v8 = 0
                                v1 = u9.getItems(false)
                                v2 = nil
                                v13 = nil

                                for i12, i13 in v1, v2, v13 do
                                    v14 = true

                                    if i13.kind ~= "skeleton" then
                                        v14 = true

                                        if i13.kind ~= "endState" then
                                            v14 = i13.kind == "caughtUp"
                                        end
                                    end

                                    if not v14 then
                                        v8 = v8 + 1
                                    end
                                end

                                if v8 > 0 then
                                    v7 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                elseif u27 == "Loaded" then
                                    v7 = "Empty"
                                end
                            end

                            Loading_2(v7)

                            if u85 then
                                Analytics.reportMomentsFeedState(if v6 ~= "Loaded" then "empty" else "loaded", u43, nil)
                            end

                            if v10 then
                                v7 = u9.getCurrentItem(false)

                                if not FFlagMomentsModeratedMomentPage or v7 == nil then
                                    if v6 ~= "Loaded" then
                                        MomentsSurfaceLoadManager.abort("empty")
                                    else
                                        MomentsSurfaceLoadManager.primaryDataReady()
                                    end
                                elseif v7.kind == "unavailableMoment" then
                                    MomentsSurfaceLoadManager.abort("unavailable")
                                elseif v6 ~= "Loaded" then
                                    MomentsSurfaceLoadManager.abort("empty")
                                else
                                    MomentsSurfaceLoadManager.primaryDataReady()
                                end
                            end

                            if u349.onAccepted ~= nil then
                                u349.onAccepted()
                            end

                            if a4 ~= nil or u7 then
                                appendTerminalPage()
                            end

                            return
                        end

                        if not u85 then
                            v5 = u9.getItems(false)
                            v6 = v5[#v5]

                            if v6 ~= nil and v6.kind == "skeleton" then
                                u9.removeItem(#v5)
                            end

                            u39(true)

                            u27 = if u9.getCount(false) ~= 0 then "Loaded" else "Empty"
                            v6 = u27

                            if not FFlagMomentsParentTimeLimit then
                                if u15 ~= nil then
                                    v7 = 0
                                    v9 = u9.getItems(false)
                                    v1 = nil
                                    v2 = nil

                                    for i, j in v9, v1, v2 do
                                        v4 = true

                                        if j.kind ~= "skeleton" then
                                            v4 = true

                                            if j.kind ~= "endState" then
                                                v4 = j.kind == "caughtUp"
                                            end
                                        end

                                        if not v4 then
                                            v7 = v7 + 1
                                        end
                                    end

                                    if v7 > 0 then
                                        v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                    elseif u27 == "Loaded" then
                                        v6 = "Empty"
                                    end
                                end
                            elseif u47 then
                                v6 = "LimitReached"
                            elseif u15 ~= nil then
                                v7 = 0
                                v9 = u9.getItems(false)
                                v1 = nil
                                v2 = nil

                                for k, n in v9, v1, v2 do
                                    v4 = true

                                    if n.kind ~= "skeleton" then
                                        v4 = true

                                        if n.kind ~= "endState" then
                                            v4 = n.kind == "caughtUp"
                                        end
                                    end

                                    if not v4 then
                                        v7 = v7 + 1
                                    end
                                end

                                if v7 > 0 then
                                    v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                elseif u27 == "Loaded" then
                                    v6 = "Empty"
                                end
                            end

                            Loading_2(v6)

                            v8 = if not success then "requestFailed" else "malformedResponse"
                            Analytics.reportMomentsFeedLoadMore("failed", u43, v8)

                            return
                        end

                        if u15 == nil then
                            u9.reset()
                        else
                            commitItems({})

                            v5 = findMomentIndex(a1.initialMomentId)
                            u22(v5)

                            if FFlagMomentsFixTappedMomentIndex and v5 ~= nil and not u17 then
                                u17 = true
                                u9.goToItem(v5)
                            end
                        end

                        u31(if not success then tostring(err) else "Malformed feed batch")

                        u27 = "Failed"
                        v5 = u27

                        if not FFlagMomentsParentTimeLimit then
                            if u15 ~= nil then
                                v6 = 0
                                v8 = u9.getItems(false)
                                v9 = nil
                                v1 = nil

                                for m, i5 in v8, v9, v1 do
                                    v3 = true

                                    if i5.kind ~= "skeleton" then
                                        v3 = true

                                        if i5.kind ~= "endState" then
                                            v3 = i5.kind == "caughtUp"
                                        end
                                    end

                                    if not v3 then
                                        v6 = v6 + 1
                                    end
                                end

                                if v6 > 0 then
                                    v5 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                elseif u27 == "Loaded" then
                                    v5 = "Empty"
                                end
                            end
                        elseif u47 then
                            v5 = "LimitReached"
                        elseif u15 ~= nil then
                            v6 = 0
                            v8 = u9.getItems(false)
                            v9 = nil
                            v1 = nil

                            for i6, i7 in v8, v9, v1 do
                                v3 = true

                                if i7.kind ~= "skeleton" then
                                    v3 = true

                                    if i7.kind ~= "endState" then
                                        v3 = i7.kind == "caughtUp"
                                    end
                                end

                                if not v3 then
                                    v6 = v6 + 1
                                end
                            end

                            if v6 > 0 then
                                v5 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                            elseif u27 == "Loaded" then
                                v5 = "Empty"
                            end
                        end

                        Loading_2(v5)

                        v8 = if not success then "requestFailed" else "malformedResponse"
                        Analytics.reportMomentsFeedState("failed", u43, v8)

                        if not v10 then
                            return
                        end

                        MomentsSurfaceLoadManager.abort("failed")
                    end
                end)
            end
        end
    end

    local function loadBeyondLimit()
        -- Line: 706
        -- upvalues: u46 (ref), a4 (val), u59 (val), u34 (val), u69 (val), u9 (val), u56_2 (ref), u60 (val)
        -- upvalues: appendTerminalPage (val), u56 (upval), FFlagMomentsParentTimeLimit (upval), u47 (ref), u51 (ref)
        -- upvalues: u45 (ref), u39 (val), Analytics (upval), u43 (val), u27 (ref), u15 (val), isTerminalPage (upval)
        -- upvalues: Loading_2 (val), u44 (ref), a1 (val), a3 (val), MomentsSurfaceLoadManager (upval), a5 (val)
        -- upvalues: Parent (upval), commitItems (val), findMomentIndex (val), u22 (val)
        -- upvalues: FFlagMomentsFixTappedMomentIndex (upval), u17 (ref), u52 (ref), dedupeAndTrack (val)
        -- upvalues: FFlagMomentsStatsDeepLink (upval), RecommendationSource (upval), u18 (ref)
        -- upvalues: SignalsExperimental (upval), u50 (ref), u35 (val), FFlagMomentsModeratedMomentPage (upval)
        -- upvalues: u7 (val), u31 (val)
        if not u46 and a4 ~= nil and u59(false) then
            local spawn, u167, u169, u175, u180, v1, v2, v3, v4, v5

            if not u34(false) and #u69 == 0 then
                return
            end

            local v6 = u9.getItems(false)
            local v7 = table.clone(v6)
            local v8 = v7[#v7]
            local v9 = false

            if v8 ~= nil then
                v9 = v8.kind == "endState"
            end

            if v9 then
                table.remove(v7)
            end

            if v9 then
                u9.goToItem(#v6)
            end

            local v10 = 0
            local v11 = nil
            local v12 = nil

            for i, j in v7, v11, v12 do
                v1 = true

                if j.kind ~= "skeleton" then
                    v1 = true

                    if j.kind ~= "endState" then
                        v1 = j.kind == "caughtUp"
                    end
                end

                if not v1 then
                    v10 = v10 + 1
                end
            end

            u56_2 = v10 + a4
            u60(false)

            if not (#u69 > 0) then
                table.insert(v7, u56)
                u9.setItems(v7)

                if u46 or not u34(false) then
                    return
                end

                if FFlagMomentsParentTimeLimit and u47 then
                    return
                end

                u51 = u51 + 1
                u175 = u51
                u45 = true

                u39(false)

                u180 = nil
                Analytics.reportMomentsFeedLoadMore("attempted", u43)

                if false then
                    u9.addItems({u56})
                end

                u27 = "LoadingMore"
                v12 = u27

                if not FFlagMomentsParentTimeLimit then
                    if u15 ~= nil then
                        v5 = 0
                        v1 = u9.getItems(false)
                        v2 = nil
                        v3 = nil

                        for k, n in v1, v2, v3 do
                            v4 = true

                            if n.kind ~= "skeleton" then
                                v4 = isTerminalPage(n)
                            end

                            if not v4 then
                                v5 = v5 + 1
                            end
                        end

                        if v5 > 0 then
                            v12 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                        elseif u27 == "Loaded" then
                            v12 = "Empty"
                        end
                    end
                elseif u47 then
                    v12 = "LimitReached"
                elseif u15 ~= nil then
                    v5 = 0
                    v1 = u9.getItems(false)
                    v2 = nil
                    v3 = nil

                    for m, i5 in v1, v2, v3 do
                        v4 = true

                        if i5.kind ~= "skeleton" then
                            v4 = isTerminalPage(i5)
                        end

                        if not v4 then
                            v5 = v5 + 1
                        end
                    end

                    if v5 > 0 then
                        v12 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                    elseif u27 == "Loaded" then
                        v12 = "Empty"
                    end
                end

                Loading_2(v12)

                u167 = u44
                spawn = task.spawn
                u169 = false

                spawn(function()
                    -- Line: 483
                    -- upvalues: a1 (upval), u167 (val), u46 (upval), u175 (val), u51 (upval), u45 (upval), a3 (upval)
                    -- upvalues: u169 (val), u180 (ref), MomentsSurfaceLoadManager (upval)
                    -- upvalues: FFlagMomentsParentTimeLimit (upval), a5 (upval), Parent (upval), u15 (upval)
                    -- upvalues: commitItems (upval), findMomentIndex (upval), u22 (upval)
                    -- upvalues: FFlagMomentsFixTappedMomentIndex (upval), u17 (upval), u9 (upval), u47 (upval)
                    -- upvalues: u27 (upval), Loading_2 (upval), Analytics (upval), u43 (upval), u52 (upval)
                    -- upvalues: dedupeAndTrack (upval), FFlagMomentsStatsDeepLink (upval), RecommendationSource (upval)
                    -- upvalues: u18 (upval), SignalsExperimental (upval), u44 (upval), u50 (upval), u35 (upval)
                    -- upvalues: FFlagMomentsModeratedMomentPage (upval), a4 (upval), u7 (upval)
                    -- upvalues: appendTerminalPage (upval), u31 (upval), u39 (upval)
                    local success, err = pcall(a1.fetchAsync, u167)

                    if not u46 and u175 == u51 then
                        local v1, v2, v3, v4, v5, v6, v7, v8, v9
                        u45 = false
                        local v10 = a3

                        if v10 then
                            v10 = u169

                            if v10 then
                                v10 = false

                                if u180 ~= nil then
                                    v10 = MomentsSurfaceLoadManager.getSessionGeneration() == u180
                                end
                            end
                        end

                        if v10 then
                            MomentsSurfaceLoadManager.primaryDataResponseReceived()
                        end

                        local v11 = if not FFlagMomentsParentTimeLimit or success or a5 == nil then
                            nil
                        else
                            require(Parent.DataHydration.MomentsParseMomentsLimitError)(err)

                        if v11 ~= nil then
                            local v12

                            if not u169 or u15 == nil then
                                v12 = u9.getItems(false)
                                v5 = v12[#v12]

                                if v5 ~= nil and v5.kind == "skeleton" then
                                    u9.removeItem(#v12)
                                end
                            else
                                commitItems({})

                                v12 = findMomentIndex(a1.initialMomentId)
                                u22(v12)

                                if FFlagMomentsFixTappedMomentIndex and v12 ~= nil and not u17 then
                                    u17 = true
                                    u9.goToItem(v12)
                                end
                            end

                            u47 = true
                            a5.markLimitReached(v11.limitSeconds)

                            u27 = if u9.getCount(false) ~= 0 then "Loaded" else "Empty"
                            v6 = u27

                            if not FFlagMomentsParentTimeLimit then
                                if u15 ~= nil then
                                    v7 = 0
                                    v9 = u9.getItems(false)
                                    v1 = nil
                                    v2 = nil

                                    for i14, i15 in v9, v1, v2 do
                                        v4 = true

                                        if i15.kind ~= "skeleton" then
                                            v4 = true

                                            if i15.kind ~= "endState" then
                                                v4 = i15.kind == "caughtUp"
                                            end
                                        end

                                        if not v4 then
                                            v7 = v7 + 1
                                        end
                                    end

                                    if v7 > 0 then
                                        v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                    elseif u27 == "Loaded" then
                                        v6 = "Empty"
                                    end
                                end
                            elseif u47 then
                                v6 = "LimitReached"
                            elseif u15 ~= nil then
                                v7 = 0
                                v9 = u9.getItems(false)
                                v1 = nil
                                v2 = nil

                                for i16, i17 in v9, v1, v2 do
                                    v4 = true

                                    if i17.kind ~= "skeleton" then
                                        v4 = true

                                        if i17.kind ~= "endState" then
                                            v4 = i17.kind == "caughtUp"
                                        end
                                    end

                                    if not v4 then
                                        v7 = v7 + 1
                                    end
                                end

                                if v7 > 0 then
                                    v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                elseif u27 == "Loaded" then
                                    v6 = "Empty"
                                end
                            end

                            Loading_2(v6)

                            if not u169 then
                                Analytics.reportMomentsFeedLoadMore("failed", u43, "parentalTimeLimitReached")
                            else
                                Analytics.reportMomentsFeedState("failed", u43, "parentalTimeLimitReached")
                            end

                            if v10 then
                                MomentsSurfaceLoadManager.abort("parentalTimeLimitReached")
                            end

                            return
                        end

                        local u349 = if not success or type(err) ~= "table" then
                            nil
                        else
                            if type(err.items) ~= "table" then nil else err

                        if u349 ~= nil then
                            local u189, v13, v14

                            if not u169 then
                                u189 = dedupeAndTrack(u349.items)
                                v6 = table.clone(u9.getItems(false))
                                v7 = v6[#v6]

                                if v7 ~= nil and v7.kind == "skeleton" then
                                    table.remove(v6)
                                end

                                for i8, i9 in u189 do
                                    table.insert(v6, i9)
                                end

                                commitItems(v6)
                            else
                                u52 = {}
                                u189 = dedupeAndTrack(u349.items)

                                local function commitFirstPage()
                                    -- Line: 548
                                    -- upvalues: commitItems (upval), u189 (ref), u15 (upval), findMomentIndex (upval)
                                    -- upvalues: a1 (upval), u22 (upval), FFlagMomentsFixTappedMomentIndex (upval)
                                    -- upvalues: u17 (upval), u9 (upval), u349 (val), FFlagMomentsStatsDeepLink (upval)
                                    -- upvalues: RecommendationSource (upval), u18 (upval)
                                    commitItems(u189)

                                    if u15 ~= nil then
                                        local v1 = findMomentIndex(a1.initialMomentId)
                                        u22(v1)

                                        if FFlagMomentsFixTappedMomentIndex and v1 ~= nil and not u17 then
                                            u17 = true
                                            u9.goToItem(v1)
                                        end

                                        if FFlagMomentsFixTappedMomentIndex then
                                            u17 = true
                                        end

                                        v1 = findMomentIndex(u349.initialMomentId)

                                        if v1 ~= nil then
                                            u9.goToItem(v1)
                                        end
                                    end

                                    if FFlagMomentsStatsDeepLink
                                        and u349.initialMomentId ~= nil
                                        and a1.recommendationSource == RecommendationSource.Profile then
                                        for i, j in u9.getItems(false) do
                                            if j.kind ~= "moment" and j.kind ~= "avatarMoment" then
                                                continue
                                            end

                                            if j.moment.momentId == u349.initialMomentId then
                                                u18 = u349.initialMomentId
                                                u9.goToItem(i)

                                                return
                                            end
                                        end
                                    end
                                end

                                if not FFlagMomentsFixTappedMomentIndex then
                                    commitFirstPage()
                                else
                                    SignalsExperimental.batch(commitFirstPage)
                                end
                            end

                            u44 = u349.nextCursor
                            u50 = if u169 then 0 else if #u189 ~= 0 then 0 else u50 + 1
                            v6 = u35
                            v7 = false

                            if u349.nextCursor ~= nil then
                                v7 = u50 < 3
                            end

                            v6(v7)

                            u27 = if u9.getCount(false) ~= 0 then "Loaded" else "Empty"
                            v7 = u27

                            if not FFlagMomentsParentTimeLimit then
                                if u15 ~= nil then
                                    v8 = 0
                                    v1 = u9.getItems(false)
                                    v2 = nil
                                    v13 = nil

                                    for i10, i11 in v1, v2, v13 do
                                        v14 = true

                                        if i11.kind ~= "skeleton" then
                                            v14 = true

                                            if i11.kind ~= "endState" then
                                                v14 = i11.kind == "caughtUp"
                                            end
                                        end

                                        if not v14 then
                                            v8 = v8 + 1
                                        end
                                    end

                                    if v8 > 0 then
                                        v7 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                    elseif u27 == "Loaded" then
                                        v7 = "Empty"
                                    end
                                end
                            elseif u47 then
                                v7 = "LimitReached"
                            elseif u15 ~= nil then
                                v8 = 0
                                v1 = u9.getItems(false)
                                v2 = nil
                                v13 = nil

                                for i12, i13 in v1, v2, v13 do
                                    v14 = true

                                    if i13.kind ~= "skeleton" then
                                        v14 = true

                                        if i13.kind ~= "endState" then
                                            v14 = i13.kind == "caughtUp"
                                        end
                                    end

                                    if not v14 then
                                        v8 = v8 + 1
                                    end
                                end

                                if v8 > 0 then
                                    v7 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                elseif u27 == "Loaded" then
                                    v7 = "Empty"
                                end
                            end

                            Loading_2(v7)

                            if u169 then
                                Analytics.reportMomentsFeedState(if v6 ~= "Loaded" then "empty" else "loaded", u43, nil)
                            end

                            if v10 then
                                v7 = u9.getCurrentItem(false)

                                if not FFlagMomentsModeratedMomentPage or v7 == nil then
                                    if v6 ~= "Loaded" then
                                        MomentsSurfaceLoadManager.abort("empty")
                                    else
                                        MomentsSurfaceLoadManager.primaryDataReady()
                                    end
                                elseif v7.kind == "unavailableMoment" then
                                    MomentsSurfaceLoadManager.abort("unavailable")
                                elseif v6 ~= "Loaded" then
                                    MomentsSurfaceLoadManager.abort("empty")
                                else
                                    MomentsSurfaceLoadManager.primaryDataReady()
                                end
                            end

                            if u349.onAccepted ~= nil then
                                u349.onAccepted()
                            end

                            if a4 ~= nil or u7 then
                                appendTerminalPage()
                            end

                            return
                        end

                        if not u169 then
                            v5 = u9.getItems(false)
                            v6 = v5[#v5]

                            if v6 ~= nil and v6.kind == "skeleton" then
                                u9.removeItem(#v5)
                            end

                            u39(true)

                            u27 = if u9.getCount(false) ~= 0 then "Loaded" else "Empty"
                            v6 = u27

                            if not FFlagMomentsParentTimeLimit then
                                if u15 ~= nil then
                                    v7 = 0
                                    v9 = u9.getItems(false)
                                    v1 = nil
                                    v2 = nil

                                    for i, j in v9, v1, v2 do
                                        v4 = true

                                        if j.kind ~= "skeleton" then
                                            v4 = true

                                            if j.kind ~= "endState" then
                                                v4 = j.kind == "caughtUp"
                                            end
                                        end

                                        if not v4 then
                                            v7 = v7 + 1
                                        end
                                    end

                                    if v7 > 0 then
                                        v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                    elseif u27 == "Loaded" then
                                        v6 = "Empty"
                                    end
                                end
                            elseif u47 then
                                v6 = "LimitReached"
                            elseif u15 ~= nil then
                                v7 = 0
                                v9 = u9.getItems(false)
                                v1 = nil
                                v2 = nil

                                for k, n in v9, v1, v2 do
                                    v4 = true

                                    if n.kind ~= "skeleton" then
                                        v4 = true

                                        if n.kind ~= "endState" then
                                            v4 = n.kind == "caughtUp"
                                        end
                                    end

                                    if not v4 then
                                        v7 = v7 + 1
                                    end
                                end

                                if v7 > 0 then
                                    v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                elseif u27 == "Loaded" then
                                    v6 = "Empty"
                                end
                            end

                            Loading_2(v6)

                            v8 = if not success then "requestFailed" else "malformedResponse"
                            Analytics.reportMomentsFeedLoadMore("failed", u43, v8)

                            return
                        end

                        if u15 == nil then
                            u9.reset()
                        else
                            commitItems({})

                            v5 = findMomentIndex(a1.initialMomentId)
                            u22(v5)

                            if FFlagMomentsFixTappedMomentIndex and v5 ~= nil and not u17 then
                                u17 = true
                                u9.goToItem(v5)
                            end
                        end

                        u31(if not success then tostring(err) else "Malformed feed batch")

                        u27 = "Failed"
                        v5 = u27

                        if not FFlagMomentsParentTimeLimit then
                            if u15 ~= nil then
                                v6 = 0
                                v8 = u9.getItems(false)
                                v9 = nil
                                v1 = nil

                                for m, i5 in v8, v9, v1 do
                                    v3 = true

                                    if i5.kind ~= "skeleton" then
                                        v3 = true

                                        if i5.kind ~= "endState" then
                                            v3 = i5.kind == "caughtUp"
                                        end
                                    end

                                    if not v3 then
                                        v6 = v6 + 1
                                    end
                                end

                                if v6 > 0 then
                                    v5 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                elseif u27 == "Loaded" then
                                    v5 = "Empty"
                                end
                            end
                        elseif u47 then
                            v5 = "LimitReached"
                        elseif u15 ~= nil then
                            v6 = 0
                            v8 = u9.getItems(false)
                            v9 = nil
                            v1 = nil

                            for i6, i7 in v8, v9, v1 do
                                v3 = true

                                if i7.kind ~= "skeleton" then
                                    v3 = true

                                    if i7.kind ~= "endState" then
                                        v3 = i7.kind == "caughtUp"
                                    end
                                end

                                if not v3 then
                                    v6 = v6 + 1
                                end
                            end

                            if v6 > 0 then
                                v5 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                            elseif u27 == "Loaded" then
                                v5 = "Empty"
                            end
                        end

                        Loading_2(v5)

                        v8 = if not success then "requestFailed" else "malformedResponse"
                        Analytics.reportMomentsFeedState("failed", u43, v8)

                        if not v10 then
                            return
                        end

                        MomentsSurfaceLoadManager.abort("failed")
                    end
                end)

                return
            end

            for i6, i7 in u69 do
                table.insert(v7, i7)
            end

            table.clear(u69)
            u9.setItems(v7)
            appendTerminalPage()

            if u59(false) or u46 or not u34(false) then
                return
            end

            if FFlagMomentsParentTimeLimit and u47 then
                return
            end

            u51 = u51 + 1
            u175 = u51
            u45 = true

            u39(false)

            u180 = nil
            Analytics.reportMomentsFeedLoadMore("attempted", u43)

            if true then
                u9.addItems({u56})
            end

            u27 = "LoadingMore"
            v12 = u27

            if not FFlagMomentsParentTimeLimit then
                if u15 ~= nil then
                    v5 = 0
                    v1 = u9.getItems(false)
                    v2 = nil
                    v3 = nil

                    for i8, i9 in v1, v2, v3 do
                        v4 = true

                        if i9.kind ~= "skeleton" then
                            v4 = isTerminalPage(i9)
                        end

                        if not v4 then
                            v5 = v5 + 1
                        end
                    end

                    if v5 > 0 then
                        v12 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                    elseif u27 == "Loaded" then
                        v12 = "Empty"
                    end
                end
            elseif u47 then
                v12 = "LimitReached"
            elseif u15 ~= nil then
                v5 = 0
                v1 = u9.getItems(false)
                v2 = nil
                v3 = nil

                for i10, i11 in v1, v2, v3 do
                    v4 = true

                    if i11.kind ~= "skeleton" then
                        v4 = isTerminalPage(i11)
                    end

                    if not v4 then
                        v5 = v5 + 1
                    end
                end

                if v5 > 0 then
                    v12 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                elseif u27 == "Loaded" then
                    v12 = "Empty"
                end
            end

            Loading_2(v12)

            u167 = u44
            spawn = task.spawn
            u169 = false

            spawn(function()
                -- Line: 483
                -- upvalues: a1 (upval), u167 (val), u46 (upval), u175 (val), u51 (upval), u45 (upval), a3 (upval)
                -- upvalues: u169 (val), u180 (ref), MomentsSurfaceLoadManager (upval)
                -- upvalues: FFlagMomentsParentTimeLimit (upval), a5 (upval), Parent (upval), u15 (upval)
                -- upvalues: commitItems (upval), findMomentIndex (upval), u22 (upval)
                -- upvalues: FFlagMomentsFixTappedMomentIndex (upval), u17 (upval), u9 (upval), u47 (upval), u27 (upval)
                -- upvalues: Loading_2 (upval), Analytics (upval), u43 (upval), u52 (upval), dedupeAndTrack (upval)
                -- upvalues: FFlagMomentsStatsDeepLink (upval), RecommendationSource (upval), u18 (upval)
                -- upvalues: SignalsExperimental (upval), u44 (upval), u50 (upval), u35 (upval)
                -- upvalues: FFlagMomentsModeratedMomentPage (upval), a4 (upval), u7 (upval), appendTerminalPage (upval)
                -- upvalues: u31 (upval), u39 (upval)
                local success, err = pcall(a1.fetchAsync, u167)

                if not u46 and u175 == u51 then
                    local v1, v2, v3, v4, v5, v6, v7, v8, v9
                    u45 = false
                    local v10 = a3

                    if v10 then
                        v10 = u169

                        if v10 then
                            v10 = false

                            if u180 ~= nil then
                                v10 = MomentsSurfaceLoadManager.getSessionGeneration() == u180
                            end
                        end
                    end

                    if v10 then
                        MomentsSurfaceLoadManager.primaryDataResponseReceived()
                    end

                    local v11 = if not FFlagMomentsParentTimeLimit or success or a5 == nil then
                        nil
                    else
                        require(Parent.DataHydration.MomentsParseMomentsLimitError)(err)

                    if v11 ~= nil then
                        local v12

                        if not u169 or u15 == nil then
                            v12 = u9.getItems(false)
                            v5 = v12[#v12]

                            if v5 ~= nil and v5.kind == "skeleton" then
                                u9.removeItem(#v12)
                            end
                        else
                            commitItems({})

                            v12 = findMomentIndex(a1.initialMomentId)
                            u22(v12)

                            if FFlagMomentsFixTappedMomentIndex and v12 ~= nil and not u17 then
                                u17 = true
                                u9.goToItem(v12)
                            end
                        end

                        u47 = true
                        a5.markLimitReached(v11.limitSeconds)

                        u27 = if u9.getCount(false) ~= 0 then "Loaded" else "Empty"
                        v6 = u27

                        if not FFlagMomentsParentTimeLimit then
                            if u15 ~= nil then
                                v7 = 0
                                v9 = u9.getItems(false)
                                v1 = nil
                                v2 = nil

                                for i14, i15 in v9, v1, v2 do
                                    v4 = true

                                    if i15.kind ~= "skeleton" then
                                        v4 = true

                                        if i15.kind ~= "endState" then
                                            v4 = i15.kind == "caughtUp"
                                        end
                                    end

                                    if not v4 then
                                        v7 = v7 + 1
                                    end
                                end

                                if v7 > 0 then
                                    v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                elseif u27 == "Loaded" then
                                    v6 = "Empty"
                                end
                            end
                        elseif u47 then
                            v6 = "LimitReached"
                        elseif u15 ~= nil then
                            v7 = 0
                            v9 = u9.getItems(false)
                            v1 = nil
                            v2 = nil

                            for i16, i17 in v9, v1, v2 do
                                v4 = true

                                if i17.kind ~= "skeleton" then
                                    v4 = true

                                    if i17.kind ~= "endState" then
                                        v4 = i17.kind == "caughtUp"
                                    end
                                end

                                if not v4 then
                                    v7 = v7 + 1
                                end
                            end

                            if v7 > 0 then
                                v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                            elseif u27 == "Loaded" then
                                v6 = "Empty"
                            end
                        end

                        Loading_2(v6)

                        if not u169 then
                            Analytics.reportMomentsFeedLoadMore("failed", u43, "parentalTimeLimitReached")
                        else
                            Analytics.reportMomentsFeedState("failed", u43, "parentalTimeLimitReached")
                        end

                        if v10 then
                            MomentsSurfaceLoadManager.abort("parentalTimeLimitReached")
                        end

                        return
                    end

                    local u349 = if not success or type(err) ~= "table" then
                        nil
                    else
                        if type(err.items) ~= "table" then nil else err

                    if u349 ~= nil then
                        local u189, v13, v14

                        if not u169 then
                            u189 = dedupeAndTrack(u349.items)
                            v6 = table.clone(u9.getItems(false))
                            v7 = v6[#v6]

                            if v7 ~= nil and v7.kind == "skeleton" then
                                table.remove(v6)
                            end

                            for i8, i9 in u189 do
                                table.insert(v6, i9)
                            end

                            commitItems(v6)
                        else
                            u52 = {}
                            u189 = dedupeAndTrack(u349.items)

                            local function commitFirstPage()
                                -- Line: 548
                                -- upvalues: commitItems (upval), u189 (ref), u15 (upval), findMomentIndex (upval)
                                -- upvalues: a1 (upval), u22 (upval), FFlagMomentsFixTappedMomentIndex (upval)
                                -- upvalues: u17 (upval), u9 (upval), u349 (val), FFlagMomentsStatsDeepLink (upval)
                                -- upvalues: RecommendationSource (upval), u18 (upval)
                                commitItems(u189)

                                if u15 ~= nil then
                                    local v1 = findMomentIndex(a1.initialMomentId)
                                    u22(v1)

                                    if FFlagMomentsFixTappedMomentIndex and v1 ~= nil and not u17 then
                                        u17 = true
                                        u9.goToItem(v1)
                                    end

                                    if FFlagMomentsFixTappedMomentIndex then
                                        u17 = true
                                    end

                                    v1 = findMomentIndex(u349.initialMomentId)

                                    if v1 ~= nil then
                                        u9.goToItem(v1)
                                    end
                                end

                                if FFlagMomentsStatsDeepLink
                                    and u349.initialMomentId ~= nil
                                    and a1.recommendationSource == RecommendationSource.Profile then
                                    for i, j in u9.getItems(false) do
                                        if j.kind ~= "moment" and j.kind ~= "avatarMoment" then
                                            continue
                                        end

                                        if j.moment.momentId == u349.initialMomentId then
                                            u18 = u349.initialMomentId
                                            u9.goToItem(i)

                                            return
                                        end
                                    end
                                end
                            end

                            if not FFlagMomentsFixTappedMomentIndex then
                                commitFirstPage()
                            else
                                SignalsExperimental.batch(commitFirstPage)
                            end
                        end

                        u44 = u349.nextCursor
                        u50 = if u169 then 0 else if #u189 ~= 0 then 0 else u50 + 1
                        v6 = u35
                        v7 = false

                        if u349.nextCursor ~= nil then
                            v7 = u50 < 3
                        end

                        v6(v7)

                        u27 = if u9.getCount(false) ~= 0 then "Loaded" else "Empty"
                        v7 = u27

                        if not FFlagMomentsParentTimeLimit then
                            if u15 ~= nil then
                                v8 = 0
                                v1 = u9.getItems(false)
                                v2 = nil
                                v13 = nil

                                for i10, i11 in v1, v2, v13 do
                                    v14 = true

                                    if i11.kind ~= "skeleton" then
                                        v14 = true

                                        if i11.kind ~= "endState" then
                                            v14 = i11.kind == "caughtUp"
                                        end
                                    end

                                    if not v14 then
                                        v8 = v8 + 1
                                    end
                                end

                                if v8 > 0 then
                                    v7 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                elseif u27 == "Loaded" then
                                    v7 = "Empty"
                                end
                            end
                        elseif u47 then
                            v7 = "LimitReached"
                        elseif u15 ~= nil then
                            v8 = 0
                            v1 = u9.getItems(false)
                            v2 = nil
                            v13 = nil

                            for i12, i13 in v1, v2, v13 do
                                v14 = true

                                if i13.kind ~= "skeleton" then
                                    v14 = true

                                    if i13.kind ~= "endState" then
                                        v14 = i13.kind == "caughtUp"
                                    end
                                end

                                if not v14 then
                                    v8 = v8 + 1
                                end
                            end

                            if v8 > 0 then
                                v7 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                            elseif u27 == "Loaded" then
                                v7 = "Empty"
                            end
                        end

                        Loading_2(v7)

                        if u169 then
                            Analytics.reportMomentsFeedState(if v6 ~= "Loaded" then "empty" else "loaded", u43, nil)
                        end

                        if v10 then
                            v7 = u9.getCurrentItem(false)

                            if not FFlagMomentsModeratedMomentPage or v7 == nil then
                                if v6 ~= "Loaded" then
                                    MomentsSurfaceLoadManager.abort("empty")
                                else
                                    MomentsSurfaceLoadManager.primaryDataReady()
                                end
                            elseif v7.kind == "unavailableMoment" then
                                MomentsSurfaceLoadManager.abort("unavailable")
                            elseif v6 ~= "Loaded" then
                                MomentsSurfaceLoadManager.abort("empty")
                            else
                                MomentsSurfaceLoadManager.primaryDataReady()
                            end
                        end

                        if u349.onAccepted ~= nil then
                            u349.onAccepted()
                        end

                        if a4 ~= nil or u7 then
                            appendTerminalPage()
                        end

                        return
                    end

                    if not u169 then
                        v5 = u9.getItems(false)
                        v6 = v5[#v5]

                        if v6 ~= nil and v6.kind == "skeleton" then
                            u9.removeItem(#v5)
                        end

                        u39(true)

                        u27 = if u9.getCount(false) ~= 0 then "Loaded" else "Empty"
                        v6 = u27

                        if not FFlagMomentsParentTimeLimit then
                            if u15 ~= nil then
                                v7 = 0
                                v9 = u9.getItems(false)
                                v1 = nil
                                v2 = nil

                                for i, j in v9, v1, v2 do
                                    v4 = true

                                    if j.kind ~= "skeleton" then
                                        v4 = true

                                        if j.kind ~= "endState" then
                                            v4 = j.kind == "caughtUp"
                                        end
                                    end

                                    if not v4 then
                                        v7 = v7 + 1
                                    end
                                end

                                if v7 > 0 then
                                    v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                                elseif u27 == "Loaded" then
                                    v6 = "Empty"
                                end
                            end
                        elseif u47 then
                            v6 = "LimitReached"
                        elseif u15 ~= nil then
                            v7 = 0
                            v9 = u9.getItems(false)
                            v1 = nil
                            v2 = nil

                            for k, n in v9, v1, v2 do
                                v4 = true

                                if n.kind ~= "skeleton" then
                                    v4 = true

                                    if n.kind ~= "endState" then
                                        v4 = n.kind == "caughtUp"
                                    end
                                end

                                if not v4 then
                                    v7 = v7 + 1
                                end
                            end

                            if v7 > 0 then
                                v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                            elseif u27 == "Loaded" then
                                v6 = "Empty"
                            end
                        end

                        Loading_2(v6)

                        v8 = if not success then "requestFailed" else "malformedResponse"
                        Analytics.reportMomentsFeedLoadMore("failed", u43, v8)

                        return
                    end

                    if u15 == nil then
                        u9.reset()
                    else
                        commitItems({})

                        v5 = findMomentIndex(a1.initialMomentId)
                        u22(v5)

                        if FFlagMomentsFixTappedMomentIndex and v5 ~= nil and not u17 then
                            u17 = true
                            u9.goToItem(v5)
                        end
                    end

                    u31(if not success then tostring(err) else "Malformed feed batch")

                    u27 = "Failed"
                    v5 = u27

                    if not FFlagMomentsParentTimeLimit then
                        if u15 ~= nil then
                            v6 = 0
                            v8 = u9.getItems(false)
                            v9 = nil
                            v1 = nil

                            for m, i5 in v8, v9, v1 do
                                v3 = true

                                if i5.kind ~= "skeleton" then
                                    v3 = true

                                    if i5.kind ~= "endState" then
                                        v3 = i5.kind == "caughtUp"
                                    end
                                end

                                if not v3 then
                                    v6 = v6 + 1
                                end
                            end

                            if v6 > 0 then
                                v5 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                            elseif u27 == "Loaded" then
                                v5 = "Empty"
                            end
                        end
                    elseif u47 then
                        v5 = "LimitReached"
                    elseif u15 ~= nil then
                        v6 = 0
                        v8 = u9.getItems(false)
                        v9 = nil
                        v1 = nil

                        for i6, i7 in v8, v9, v1 do
                            v3 = true

                            if i7.kind ~= "skeleton" then
                                v3 = true

                                if i7.kind ~= "endState" then
                                    v3 = i7.kind == "caughtUp"
                                end
                            end

                            if not v3 then
                                v6 = v6 + 1
                            end
                        end

                        if v6 > 0 then
                            v5 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                        elseif u27 == "Loaded" then
                            v5 = "Empty"
                        end
                    end

                    Loading_2(v5)

                    v8 = if not success then "requestFailed" else "malformedResponse"
                    Analytics.reportMomentsFeedState("failed", u43, v8)

                    if not v10 then
                        return
                    end

                    MomentsSurfaceLoadManager.abort("failed")
                end
            end)
        end
    end

    local function prependItem(a1)
        -- Line: 758
        -- upvalues: dedupeAndTrack (val), u9 (val), Loading (val), u27 (ref), FFlagMomentsParentTimeLimit (upval)
        -- upvalues: u47 (ref), u15 (val), Loading_2 (val)
        local v1 = {a1}
        local v2 = dedupeAndTrack(v1)

        if #v2 == 0 then
            return
        end

        u9.addItemAt(1, v2[1])

        if Loading(false) == "Empty" then
            local v3, v4, v5, v6, v7
            u27 = "Loaded"
            v1 = u27

            if not FFlagMomentsParentTimeLimit then
                if u15 ~= nil then
                    v4 = 0
                    v5 = u9.getItems(false)
                    v6 = nil
                    v7 = nil

                    for i, j in v5, v6, v7 do
                        v3 = true

                        if j.kind ~= "skeleton" then
                            v3 = true

                            if j.kind ~= "endState" then
                                v3 = j.kind == "caughtUp"
                            end
                        end

                        if not v3 then
                            v4 = v4 + 1
                        end
                    end

                    if v4 > 0 then
                        v1 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                    elseif u27 == "Loaded" then
                        v1 = "Empty"
                    end
                end
            elseif u47 then
                v1 = "LimitReached"
            elseif u15 ~= nil then
                v4 = 0
                v5 = u9.getItems(false)
                v6 = nil
                v7 = nil

                for k, n in v5, v6, v7 do
                    v3 = true

                    if n.kind ~= "skeleton" then
                        v3 = true

                        if n.kind ~= "endState" then
                            v3 = n.kind == "caughtUp"
                        end
                    end

                    if not v3 then
                        v4 = v4 + 1
                    end
                end

                if v4 > 0 then
                    v1 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                elseif u27 == "Loaded" then
                    v1 = "Empty"
                end
            end

            Loading_2(v1)
        end
    end

    local function reconcileStatusAfterRemoval()
        -- Line: 770
        -- upvalues: u9 (val), u27 (ref), FFlagMomentsParentTimeLimit (upval), u47 (ref), u15 (val), Loading_2 (val)
        if u9.getCount(false) == 0 then
            local v1, v2, v3, v4, v5, v6

            if u27 == "Loaded" then
                u27 = "Empty"
                v1 = u27

                if not FFlagMomentsParentTimeLimit then
                    if u15 ~= nil then
                        v2 = 0
                        v3 = u9.getItems(false)
                        v4 = nil
                        v5 = nil

                        for i, j in v3, v4, v5 do
                            v6 = true

                            if j.kind ~= "skeleton" then
                                v6 = true

                                if j.kind ~= "endState" then
                                    v6 = j.kind == "caughtUp"
                                end
                            end

                            if not v6 then
                                v2 = v2 + 1
                            end
                        end

                        if v2 > 0 then
                            v1 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                        elseif u27 == "Loaded" then
                            v1 = "Empty"
                        end
                    end
                elseif u47 then
                    v1 = "LimitReached"
                elseif u15 ~= nil then
                    v2 = 0
                    v3 = u9.getItems(false)
                    v4 = nil
                    v5 = nil

                    for k, n in v3, v4, v5 do
                        v6 = true

                        if n.kind ~= "skeleton" then
                            v6 = true

                            if n.kind ~= "endState" then
                                v6 = n.kind == "caughtUp"
                            end
                        end

                        if not v6 then
                            v2 = v2 + 1
                        end
                    end

                    if v2 > 0 then
                        v1 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                    elseif u27 == "Loaded" then
                        v1 = "Empty"
                    end
                end

                Loading_2(v1)
            elseif u27 == "LoadingMore" then
                u27 = "Empty"
                v1 = u27

                if not FFlagMomentsParentTimeLimit then
                    if u15 ~= nil then
                        v2 = 0
                        v3 = u9.getItems(false)
                        v4 = nil
                        v5 = nil

                        for m, i5 in v3, v4, v5 do
                            v6 = true

                            if i5.kind ~= "skeleton" then
                                v6 = true

                                if i5.kind ~= "endState" then
                                    v6 = i5.kind == "caughtUp"
                                end
                            end

                            if not v6 then
                                v2 = v2 + 1
                            end
                        end

                        if v2 > 0 then
                            v1 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                        elseif u27 == "Loaded" then
                            v1 = "Empty"
                        end
                    end
                elseif u47 then
                    v1 = "LimitReached"
                elseif u15 ~= nil then
                    v2 = 0
                    v3 = u9.getItems(false)
                    v4 = nil
                    v5 = nil

                    for i6, i7 in v3, v4, v5 do
                        v6 = true

                        if i7.kind ~= "skeleton" then
                            v6 = true

                            if i7.kind ~= "endState" then
                                v6 = i7.kind == "caughtUp"
                            end
                        end

                        if not v6 then
                            v2 = v2 + 1
                        end
                    end

                    if v2 > 0 then
                        v1 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                    elseif u27 == "Loaded" then
                        v1 = "Empty"
                    end
                end

                Loading_2(v1)
            end
        end
    end

    local function retry() -- Line: 778; upvalues: u15 (val), u30 (val), runFetch (val), u9 (val)
        if u15 ~= nil and u30(false) ~= nil then
            runFetch(true)
            return
        end

        runFetch(u9.getCount(false) == 0)
    end

    local function dispose()
        -- Line: 786
        -- upvalues: u46 (ref), u16 (ref), FFlagMomentsParentTimeLimit (upval), u48 (ref), a1 (val), u9 (val)
        u46 = true

        if u16 ~= nil then
            u16()
        end

        if FFlagMomentsParentTimeLimit and u48 ~= nil then
            u48()
        end

        if a1.dispose then
            a1.dispose()
        end

        u9.dispose()
    end

    if FFlagMomentsParentTimeLimit and a5 ~= nil then
        local getIsLimitReached = a5.getIsLimitReached
        u48 = (Signals.createEffect(function(a1)
            -- Line: 802
            -- upvalues: getIsLimitReached (val), u47 (ref), u27 (ref), FFlagMomentsParentTimeLimit (upval), u15 (val)
            -- upvalues: u9 (val), Loading_2 (val), a3 (val), u49 (ref), MomentsSurfaceLoadManager (upval)
            -- upvalues: runFetch (val)
            local v1, v2, v3, v4, v5
            local v6 = getIsLimitReached(a1)

            if v6 == u47 then
                return
            end

            if not v6 then
                runFetch(true)
                return
            end

            local v7 = u27

            if not FFlagMomentsParentTimeLimit then
                if u15 ~= nil then
                    v2 = 0
                    v3 = u9.getItems(false)
                    v4 = nil
                    v5 = nil

                    for i, j in v3, v4, v5 do
                        v1 = true

                        if j.kind ~= "skeleton" then
                            v1 = true

                            if j.kind ~= "endState" then
                                v1 = j.kind == "caughtUp"
                            end
                        end

                        if not v1 then
                            v2 = v2 + 1
                        end
                    end

                    if v2 > 0 then
                        v7 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                    elseif u27 == "Loaded" then
                        v7 = "Empty"
                    end
                end
            elseif v6 then
                v7 = "LimitReached"
            elseif u15 ~= nil then
                v2 = 0
                v3 = u9.getItems(false)
                v4 = nil
                v5 = nil

                for k, n in v3, v4, v5 do
                    v1 = true

                    if n.kind ~= "skeleton" then
                        v1 = true

                        if n.kind ~= "endState" then
                            v1 = n.kind == "caughtUp"
                        end
                    end

                    if not v1 then
                        v2 = v2 + 1
                    end
                end

                if v2 > 0 then
                    v7 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                elseif u27 == "Loaded" then
                    v7 = "Empty"
                end
            end

            Loading_2(v7)

            if a3 and u49 == MomentsSurfaceLoadManager.getSessionGeneration() then
                MomentsSurfaceLoadManager.abort("parentalTimeLimitReached")
            end
        end))
    end

    if u15 ~= nil and a1.getPendingItems ~= nil then
        if a1.initialMomentId ~= nil then
            u22((1 / 0))
        end

        local getPendingItems = a1.getPendingItems
        u16 = (Signals.createEffect(function(a1_2)
            -- Line: 828
            -- upvalues: u15 (val), getPendingItems (val), GetDeletedMomentsStore (upval), u9 (val), u69 (val)
            -- upvalues: SignalsExperimental (upval), commitItems (val), findMomentIndex (val), a1 (val), u22 (val)
            -- upvalues: FFlagMomentsFixTappedMomentIndex (upval), u17 (ref), u60 (val), appendTerminalPage (val)
            -- upvalues: u27 (ref), FFlagMomentsParentTimeLimit (upval), u47 (ref), u15 (val), Loading_2 (val)
            local v1, v2
            local u68 = u15.update(getPendingItems(a1_2), GetDeletedMomentsStore(false).getDeletedIds(a1_2))
            local u59 = table.clone(u9.getItems(false))

            for i, j in u69 do
                table.insert(u59, j)
            end

            for k = #u59, 1, -1 do
                v2 = u59[k]
                v1 = true

                if v2.kind ~= "endState" then
                    v1 = v2.kind == "caughtUp"
                end

                if v1 then
                    table.remove(u59, k)
                end
            end

            SignalsExperimental.batch(function()
                -- Line: 836
                -- upvalues: commitItems (upval), u59 (val), u69 (upval), findMomentIndex (upval), a1 (upval)
                -- upvalues: u22 (upval), FFlagMomentsFixTappedMomentIndex (upval), u17 (upval), u9 (upval), u60 (upval)
                -- upvalues: appendTerminalPage (upval), u27 (upval), FFlagMomentsParentTimeLimit (upval), u47 (upval)
                -- upvalues: u15 (upval), Loading_2 (upval), u68 (val)
                local v1, v2, v3, v4, v5
                commitItems(u59)
                table.clear(u69)

                local v6 = findMomentIndex(a1.initialMomentId)

                if v6 ~= nil then
                    u22(v6)

                    if FFlagMomentsFixTappedMomentIndex and v6 ~= nil and not u17 then
                        u17 = true
                        u9.goToItem(v6)
                    end
                end

                u60(false)
                appendTerminalPage()

                v6 = u27

                if not FFlagMomentsParentTimeLimit then
                    if u15 ~= nil then
                        v1 = 0
                        v2 = u9.getItems(false)
                        v3 = nil
                        v4 = nil

                        for i, j in v2, v3, v4 do
                            v5 = true

                            if j.kind ~= "skeleton" then
                                v5 = true

                                if j.kind ~= "endState" then
                                    v5 = j.kind == "caughtUp"
                                end
                            end

                            if not v5 then
                                v1 = v1 + 1
                            end
                        end

                        if v1 > 0 then
                            v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                        elseif u27 == "Loaded" then
                            v6 = "Empty"
                        end
                    end
                elseif u47 then
                    v6 = "LimitReached"
                elseif u15 ~= nil then
                    v1 = 0
                    v2 = u9.getItems(false)
                    v3 = nil
                    v4 = nil

                    for k, n in v2, v3, v4 do
                        v5 = true

                        if n.kind ~= "skeleton" then
                            v5 = true

                            if n.kind ~= "endState" then
                                v5 = n.kind == "caughtUp"
                            end
                        end

                        if not v5 then
                            v1 = v1 + 1
                        end
                    end

                    if v1 > 0 then
                        v6 = if u27 ~= "LoadingMore" then "Loaded" else "LoadingMore"
                    elseif u27 == "Loaded" then
                        v6 = "Empty"
                    end
                end

                Loading_2(v6)

                if u68 and a1.recommendationSource == "Trending" then
                    u9.goToItem(1)
                end
            end)
        end))
    end

    return {
        getInitialIndex = v1,
        isInitialMoment = isInitialMoment,
        observabilityFeedType = u43,
        pager = u9,
        getStatus = Loading,
        getError = u30,
        getHasMore = u34,
        getLoadMoreFailed = u38,
        getAtScrollLimit = u59,
        getCanLoadMoreBeyondLimit = v2,
        loadInitial = loadInitial,
        loadMore = loadMore,
        loadBeyondLimit = loadBeyondLimit,
        prependItem = prependItem,
        reconcileStatusAfterRemoval = if not FFlagMomentsDeferAvatarPostsHydration then nil else reconcileStatusAfterRemoval,
        refresh = loadInitial,
        retry = retry,
        dispose = dispose,
    }
end