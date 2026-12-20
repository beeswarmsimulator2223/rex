-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Performance.MomentsSurfaceLoadManager
-- Decompile time: 6.19 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local SharedFlags = require(Parent.SharedFlags)
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local Milestone = TimeToInteractiveTracker.Milestone
local Analytics = require(MomentsCommon.Analytics)

require(MomentsCommon.Enums.CaptureKind)

local EventNames = Analytics.EventNames
local fireAnalyticsEvent = Analytics.fireAnalyticsEvent
local FIntMomentsSurfaceLoadTTISamplingRate = SharedFlags.FIntMomentsSurfaceLoadTTISamplingRate
local u24 = 0
local u25 = nil

local function scheduleCapTimeout(a1)
    -- Line: 47
    -- upvalues: SharedFlags (val), u24 (ref), TimeToInteractiveTracker (val), Analytics (val), u25 (ref)
    -- types: a1: number
    local FIntMomentsSurfaceLoadTTIMaxMs = SharedFlags.FIntMomentsSurfaceLoadTTIMaxMs

    if FIntMomentsSurfaceLoadTTIMaxMs <= 0 then
        return
    end

    task.delay(
        FIntMomentsSurfaceLoadTTIMaxMs / 1000,
        function()
            -- Line: 52
            -- upvalues: a1 (val), u24 (upval), TimeToInteractiveTracker (upval), Analytics (upval), u25 (upval)
            if a1 == u24 then
                local v1 = TimeToInteractiveTracker.getEvents()
                local v2 = false

                if v1 ~= nil then
                    v2 = v1.Watch_MomentsFeed ~= nil
                end

                if v2 then
                    v1 = TimeToInteractiveTracker.getEvents()
                    v2 = false

                    if v1 ~= nil then
                        v2 = v1.Watch_MomentsFeed ~= nil
                    end

                    if not v2 then
                        return
                    end

                    Analytics.reportMomentsSurfaceLoadAbort("capped")
                    TimeToInteractiveTracker.destroyEvent("Watch_MomentsFeed")

                    u25 = nil
                end
            end
        end
    )
end

return {
    EVENT_NAME = "Watch_MomentsFeed",
    start = function()
        -- Line: 63
        -- upvalues: u24 (ref), u25 (ref), TimeToInteractiveTracker (val), SharedFlags (val), Analytics (val)
        u24 = u24 + 1
        u25 = os.clock()

        TimeToInteractiveTracker.trackStart("Watch_MomentsFeed", true)

        local u9 = u24
        local FIntMomentsSurfaceLoadTTIMaxMs = SharedFlags.FIntMomentsSurfaceLoadTTIMaxMs

        if FIntMomentsSurfaceLoadTTIMaxMs <= 0 then
            return
        end

        task.delay(
            FIntMomentsSurfaceLoadTTIMaxMs / 1000,
            function()
                -- Line: 52
                -- upvalues: u9 (val), u24 (upval), TimeToInteractiveTracker (upval), Analytics (upval), u25 (upval)
                if u9 == u24 then
                    local v1 = TimeToInteractiveTracker.getEvents()
                    local v2 = false

                    if v1 ~= nil then
                        v2 = v1.Watch_MomentsFeed ~= nil
                    end

                    if v2 then
                        v1 = TimeToInteractiveTracker.getEvents()
                        v2 = false

                        if v1 ~= nil then
                            v2 = v1.Watch_MomentsFeed ~= nil
                        end

                        if not v2 then
                            return
                        end

                        Analytics.reportMomentsSurfaceLoadAbort("capped")
                        TimeToInteractiveTracker.destroyEvent("Watch_MomentsFeed")

                        u25 = nil
                    end
                end
            end
        )
    end,
    isSessionActive = function() -- Line: 24; upvalues: TimeToInteractiveTracker (val)
        local v1 = TimeToInteractiveTracker.getEvents()
        local v2 = false

        if v1 ~= nil then
            v2 = v1.Watch_MomentsFeed ~= nil
        end

        return v2
    end,
    getSessionGeneration = function() -- Line: 72; upvalues: u24 (ref)
        return u24
    end,
    elapsedMs = function() -- Line: 29; upvalues: u25 (ref)
        if u25 == nil then
            return 0
        end

        return (os.clock() - u25) * 1000
    end,
    renderStarted = function() -- Line: 78; upvalues: TimeToInteractiveTracker (val), Milestone (val)
        local v1 = TimeToInteractiveTracker.getEvents()
        local v2 = false

        if v1 ~= nil then
            v2 = v1.Watch_MomentsFeed ~= nil
        end

        if not v2 then
            return
        end

        TimeToInteractiveTracker.trackMilestone("Watch_MomentsFeed", Milestone.RenderStarted)
    end,
    surfaceMounted = function() -- Line: 85; upvalues: TimeToInteractiveTracker (val), Milestone (val)
        local v1 = TimeToInteractiveTracker.getEvents()
        local v2 = false

        if v1 ~= nil then
            v2 = v1.Watch_MomentsFeed ~= nil
        end

        if not v2 then
            return
        end

        TimeToInteractiveTracker.trackMilestone("Watch_MomentsFeed", Milestone.SurfaceMounted)
    end,
    primaryDataStarted = function() -- Line: 92; upvalues: TimeToInteractiveTracker (val), Milestone (val)
        local v1 = TimeToInteractiveTracker.getEvents()
        local v2 = false

        if v1 ~= nil then
            v2 = v1.Watch_MomentsFeed ~= nil
        end

        if not v2 then
            return
        end

        TimeToInteractiveTracker.trackMilestone("Watch_MomentsFeed", Milestone.PrimaryDataStarted.Name)
    end,
    primaryDataNetworkFetch = function() -- Line: 99; upvalues: TimeToInteractiveTracker (val), Milestone (val)
        local v1 = TimeToInteractiveTracker.getEvents()
        local v2 = false

        if v1 ~= nil then
            v2 = v1.Watch_MomentsFeed ~= nil
        end

        if not v2 then
            return
        end

        TimeToInteractiveTracker.trackSubphase("Watch_MomentsFeed", Milestone.PrimaryDataStarted.Name, Milestone.PrimaryDataStarted.Subphase.NetworkFetch)
    end,
    primaryDataResponseReceived = function() -- Line: 110; upvalues: TimeToInteractiveTracker (val), Milestone (val)
        local v1 = TimeToInteractiveTracker.getEvents()
        local v2 = false

        if v1 ~= nil then
            v2 = v1.Watch_MomentsFeed ~= nil
        end

        if not v2 then
            return
        end

        TimeToInteractiveTracker.trackSubphase("Watch_MomentsFeed", Milestone.PrimaryDataStarted.Name, Milestone.PrimaryDataStarted.Subphase.ResponseReceived)
    end,
    primaryDataReady = function() -- Line: 121; upvalues: TimeToInteractiveTracker (val), Milestone (val)
        local v1 = TimeToInteractiveTracker.getEvents()
        local v2 = false

        if v1 ~= nil then
            v2 = v1.Watch_MomentsFeed ~= nil
        end

        if not v2 then
            return
        end

        TimeToInteractiveTracker.trackMilestone("Watch_MomentsFeed", Milestone.PrimaryDataReady.Name)
    end,
    markSurfaceReady = function(a1)
        -- Line: 128
        -- upvalues: TimeToInteractiveTracker (val), u25 (ref), SharedFlags (val), Analytics (val), Milestone (val)
        -- upvalues: FIntMomentsSurfaceLoadTTISamplingRate (val), fireAnalyticsEvent (val), EventNames (val)
        local v1 = TimeToInteractiveTracker.getEvents()
        local v2 = false

        if v1 ~= nil then
            v2 = v1.Watch_MomentsFeed ~= nil
        end

        if not v2 then
            return
        end

        v2 = if u25 ~= nil then (os.clock() - u25) * 1000 else 0
        local FIntMomentsSurfaceLoadTTIMaxMs = SharedFlags.FIntMomentsSurfaceLoadTTIMaxMs

        if FIntMomentsSurfaceLoadTTIMaxMs > 0 and FIntMomentsSurfaceLoadTTIMaxMs < v2 then
            local v3 = TimeToInteractiveTracker.getEvents()
            local v4 = false

            if v3 ~= nil then
                v4 = v3.Watch_MomentsFeed ~= nil
            end

            if not v4 then
                return
            end

            Analytics.reportMomentsSurfaceLoadAbort("capped")
            TimeToInteractiveTracker.destroyEvent("Watch_MomentsFeed")

            u25 = nil

            return
        end

        if a1 ~= nil then
            TimeToInteractiveTracker.updateMetadata(
                "Watch_MomentsFeed",
                {subcategory = a1}
            )
        end

        TimeToInteractiveTracker.trackMilestone("Watch_MomentsFeed", Milestone.SurfaceReady)

        TimeToInteractiveTracker.trackEnd(
            "Watch_MomentsFeed",
            {samplingRateOverride = FIntMomentsSurfaceLoadTTISamplingRate}
        )

        fireAnalyticsEvent(
            EventNames.MomentsFirstContentLoadedTimestamp,
            {value = v2}
        )

        u25 = nil
    end,
    abort = function(a1) -- Line: 36; upvalues: TimeToInteractiveTracker (val), Analytics (val), u25 (ref)
        local v1 = TimeToInteractiveTracker.getEvents()
        local v2 = false

        if v1 ~= nil then
            v2 = v1.Watch_MomentsFeed ~= nil
        end

        if not v2 then
            return
        end

        if a1 ~= nil then
            Analytics.reportMomentsSurfaceLoadAbort(a1)
        end

        TimeToInteractiveTracker.destroyEvent("Watch_MomentsFeed")

        u25 = nil
    end,
}