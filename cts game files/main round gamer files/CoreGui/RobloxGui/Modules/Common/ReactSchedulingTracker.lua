-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Common.ReactSchedulingTracker
-- Decompile time: 29.07 ms

local v1, v2, v3
local CorePackages = game:GetService("CorePackages")
local RunService = game:GetService("RunService")
local v4 = game:DefineFastInt("ReactSchedulingTracker", 0)
local u21 = game:DefineFastInt("ReactSchedulingTrackerPeriodMs", 30000)
local EngineFeature_2 = game:GetEngineFeature("TelemetryServiceMemoryCPUInfoEnabled")
local FStringReactSchedulingContext = require(CorePackages.Workspace.Packages.SharedFlags).FStringReactSchedulingContext
local v5 = game:DefineFastString("ReactSchedulingPercentiles", "10,50,95,99")
local u44 = game:DefineFastInt("ReactSchedulingKllSketchMaxSize", 200)
local u50 = game:DefineFastFlag("DebugReactSchedulingEnableErrorEvents", false)
local u56 = game:DefineFastFlag("ReactSchedulingTrackerLayoutEffects", false)
local u62 = game:DefineFastFlag("ReactSchedulingTrackerDataModelUpdate", false)
local EngineFeature_3 = game:GetEngineFeature("TelemetryServicePlaySessionInfoEnabled")
local u73 = game:DefineFastFlag("EnableCorescriptExecutionTime", false)
local EngineFeature = game:GetEngineFeature("ScriptPlusExecutionTimeEnabled")

function applicationId() -- Line: 20
    local AppStorageService = game:GetService("AppStorageService")

    if not AppStorageService then
        return nil
    end

    local Item = AppStorageService:GetItem("AppInstallationId")
    local v1 = typeof(Item)

    if v1 == "number" then
        return tonumber(Item) or nil
    end

    if v1 ~= "string" or (string.len(Item)) <= 0 then
        return nil
    end

    return (tonumber((string.sub(Item, -(string.len((tostring(10000))))))))
end

local v6 = v4 > 0
local u87 = true
local u86 = true

if not v6 then
    u86 = false
    u87 = false
end

local v7 = math.random(0, 10000)
local v8 = applicationId()

if v8 ~= nil then
    v7 = (v8 + 1409) % 10000
end

if not not not (v7 < v4) then
    u86 = false
    u87 = false
end

local TelemetryService = game:GetService("TelemetryService")
local mutedError = require(CorePackages.Workspace.Packages.Loggers).mutedError
local ReactRoblox = require(CorePackages.Packages.ReactRoblox)

require(CorePackages.Packages.ReactReconciler)

local KllSketch = require(CorePackages.Workspace.Packages.InExperiencePerformance).KllSketch
local u142 = string.split(v5)
local CorePackages_2 = game:GetService("CorePackages")
local DeviceTier = (require(CorePackages_2.Workspace.Packages.Devices)).DeviceTier
local schedulingProfiler = ReactRoblox.schedulingProfiler
local profilerEventTypes = schedulingProfiler.profilerEventTypes

local function getCurrentTimeMs() -- Line: 96
    return os.clock() * 1000
end

local u159 = DeviceTier.GetDeviceMemoryTier()
local u160 = {}
u160.__index = u160

function u160.new(a1, a2)
    -- Line: 139
    -- upvalues: u56 (val), profilerEventTypes (val), mutedError (val), u160 (val)
    -- types: a1: function, a2: function
    return (setmetatable(
        {
            currentState = "Idle",
            timerStartMs = 0,
            rootUpdateInProgress = false,
            renderLevel = 0,
            frameReporter = a1,
            rootReporter = a2,
            layoutTimerStartMs = if not u56 then nil else 0,
            rootUpdateTime = {
                tag = "RootUpdateTime",
                RenderMs = 0,
                CommitMs = 0,
                StartTimeMs = 0,
                LayoutEffectsMs = if not u56 then nil else 0,
            },
            rootPassiveEffectsTime = {tag = "RootPassiveEffectsTime", PassiveEffectsMs = 0},
            states = {
                Idle = function(a1, a2) -- Line: 163; upvalues: profilerEventTypes (upval), u56 (upval); types: a2: number
                    if a2 == profilerEventTypes.RenderStart then
                        a1.timerStartMs = os.clock() * 1000

                        if not a1.rootUpdateInProgress then
                            a1.rootUpdateInProgress = true
                            a1.rootUpdateTime = {
                                tag = "RootUpdateTime",
                                RenderMs = 0,
                                CommitMs = 0,
                                LayoutEffectsMs = if not u56 then nil else 0,
                                StartTimeMs = os.clock() * 1000,
                            }
                        end

                        return "Render"
                    end

                    if a2 == profilerEventTypes.PassiveEffectsStart then
                        a1.timerStartMs = os.clock() * 1000
                        a1.rootPassiveEffectsTime = {tag = "RootPassiveEffectsTime", PassiveEffectsMs = 0}

                        return "PassiveEffects"
                    end

                    if a2 ~= profilerEventTypes.CommitStart then
                        return nil
                    end

                    a1.timerStartMs = os.clock() * 1000

                    return "Commit"
                end,
                Render = function(a1, a2)
                    -- Line: 192
                    -- upvalues: profilerEventTypes (upval), mutedError (upval)
                    -- types: a2: number
                    if a2 ~= profilerEventTypes.RenderYield and a2 ~= profilerEventTypes.RenderStop then
                        mutedError("Invalid event in Render: " .. a2)
                        return "Idle"
                    end

                    local v1 = os.clock() * 1000 - a1.timerStartMs
                    local rootUpdateTime = a1.rootUpdateTime
                    rootUpdateTime.RenderMs = rootUpdateTime.RenderMs + v1

                    a1.frameReporter(v1)

                    return "Idle"
                end,
                Commit = function(a1, a2, a3)
                    -- Line: 204
                    -- upvalues: profilerEventTypes (upval), u56 (upval), mutedError (upval)
                    -- types: a2: number
                    local rootUpdateTime_3

                    if a2 == profilerEventTypes.CommitStop then
                        if 0 < a1.renderLevel then
                            if u56 and a1.renderLevel == 1 then
                                local rootUpdateTime = a1.rootUpdateTime
                                rootUpdateTime.LayoutEffectsMs = rootUpdateTime.LayoutEffectsMs
                                    + (os.clock() * 1000 - a1.layoutTimerStartMs)
                            end

                            a1.renderLevel = a1.renderLevel - 1

                            return nil
                        end

                        local v1 = os.clock() * 1000 - a1.timerStartMs
                        local rootUpdateTime_2 = a1.rootUpdateTime
                        rootUpdateTime_2.CommitMs = rootUpdateTime_2.CommitMs + v1

                        a1.frameReporter(v1)
                        a1.rootReporter(a1.rootUpdateTime, a3)

                        a1.rootUpdateInProgress = false

                        return "Idle"
                    end

                    if a2 == profilerEventTypes.RenderStart then
                        a1.renderLevel = a1.renderLevel + 1

                        if u56 and a1.renderLevel == 1 then
                            a1.layoutTimerStartMs = os.clock() * 1000
                        end

                        return nil
                    end

                    if not u56 then
                        if u56 then
                            if a2 ~= profilerEventTypes.LayoutEffectsStop
                                and a2 ~= profilerEventTypes.PassiveEffectsStop then
                                if a2 ~= profilerEventTypes.RenderYield then
                                    return nil
                                end

                                mutedError("Invalid event in Commit: " .. a2)

                                return "Idle"
                            end

                            if a1.renderLevel == 0 then
                                rootUpdateTime_3 = a1.rootUpdateTime
                                rootUpdateTime_3.LayoutEffectsMs = rootUpdateTime_3.LayoutEffectsMs
                                    + (os.clock() * 1000 - a1.layoutTimerStartMs)
                            end

                            return nil
                        end

                        if a2 ~= profilerEventTypes.RenderYield then
                            return nil
                        end

                        mutedError("Invalid event in Commit: " .. a2)

                        return "Idle"
                    end

                    if a2 ~= profilerEventTypes.LayoutEffectsStart
                        and a2 ~= profilerEventTypes.PassiveEffectsStart then
                        if not u56 then
                            if a2 ~= profilerEventTypes.RenderYield then
                                return nil
                            end

                            mutedError("Invalid event in Commit: " .. a2)

                            return "Idle"
                        end

                        if a2 ~= profilerEventTypes.LayoutEffectsStop
                            and a2 ~= profilerEventTypes.PassiveEffectsStop then
                            if a2 ~= profilerEventTypes.RenderYield then
                                return nil
                            end

                            mutedError("Invalid event in Commit: " .. a2)

                            return "Idle"
                        end

                        if a1.renderLevel == 0 then
                            rootUpdateTime_3 = a1.rootUpdateTime
                            rootUpdateTime_3.LayoutEffectsMs = rootUpdateTime_3.LayoutEffectsMs
                                + (os.clock() * 1000 - a1.layoutTimerStartMs)
                        end

                        return nil
                    end

                    if a1.renderLevel == 0 then
                        a1.layoutTimerStartMs = os.clock() * 1000
                    end

                    return nil
                end,
                PassiveEffects = function(a1, a2, a3)
                    -- Line: 251
                    -- upvalues: profilerEventTypes (upval), mutedError (upval)
                    -- types: a2: number
                    if a2 ~= profilerEventTypes.PassiveEffectsStop then
                        mutedError("Invalid event in PassiveEffects: " .. a2)
                        return "Idle"
                    end

                    local v1 = os.clock() * 1000 - a1.timerStartMs
                    local rootPassiveEffectsTime = a1.rootPassiveEffectsTime
                    rootPassiveEffectsTime.PassiveEffectsMs = rootPassiveEffectsTime.PassiveEffectsMs + v1

                    a1.frameReporter(v1)
                    a1.rootReporter(a1.rootPassiveEffectsTime, a3)

                    return "Idle"
                end,
            },
        },
        u160
    ))
end

function u160:transition(a2, a3) -- Line: 274; types: self: table, a2: number
    local v1 = self.states[self.currentState](self, a2, a3)

    if v1 then
        self.currentState = v1
    end
end

local u185 = {
    Enum.TelemetryStandardizedField.AddPlaceId,
    Enum.TelemetryStandardizedField.AddUniverseId,
    Enum.TelemetryStandardizedField.AddOsInfo,
    Enum.TelemetryStandardizedField.AddSessionInfo,
}

if EngineFeature_2 then
    u185 = {
        Enum.TelemetryStandardizedField.AddPlaceId,
        Enum.TelemetryStandardizedField.AddUniverseId,
        Enum.TelemetryStandardizedField.AddOsInfo,
        Enum.TelemetryStandardizedField.AddSessionInfo,
        Enum.TelemetryStandardizedField.AddMemoryInfo,
        Enum.TelemetryStandardizedField.AddCpuInfo,
    }
end

if EngineFeature_3 then
    table.insert(u185, Enum.TelemetryStandardizedField.AddPlaySessionId)
end

local u197 = {
    eventName = "ReactSessionSummary",
    description = "Summary of React performance over a game session",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/3321660204/React+Profiler+Metric+Issues+and+Path+Forward#New-Metrics-%E2%9C%A8",
    backends = {"EventIngest"},
}
u197.throttlingPercentage = game:DefineFastInt("ReactSessionSummaryEventThrottleHunderedthsPercent", 0)
u197.lastUpdated = {2025, 7, 10}
local u231 = nil

if u50 then
    u231 = {
        eventName = "ReactSessionErrorEvent",
        description = "Summary of React performance over a game session",
        links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/3321660204/React+Profiler+Metric+Issues+and+Path+Forward#New-Metrics-%E2%9C%A8",
        backends = {"EventIngest"},
        throttlingPercentage = game:DefineFastInt("DebugReactSessionErrorEventThrottleHunderedthsPercent", 0),
        lastUpdated = {2025, 8, 7},
    }
end

local u232 = {
    eventName = "ReactPeriodSummary",
    description = "Summary of React performance over a period",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/3321660204/React+Profiler+Metric+Issues+and+Path+Forward#New-Metrics-%E2%9C%A8",
    backends = {"EventIngest"},
}
u232.throttlingPercentage = game:DefineFastInt("ReactPeriodSummaryEventThrottleHunderedthsPercent", 0)
u232.lastUpdated = {2025, 2, 18}
local u245 = {
    eventName = "ReactPeriod",
    description = "Stats for React performance over a period",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/3321660204/React+Profiler+Metric+Issues+and+Path+Forward#New-Metrics-%E2%9C%A8",
    backends = {"RobloxTelemetryStat"},
    lastUpdated = {2025, 2, 18},
}
local u252 = {
    eventName = "ReactFrameCounter",
    description = "Frame counts for React performance over a period",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/3321660204/React+Profiler+Metric+Issues+and+Path+Forward#New-Metrics-%E2%9C%A8",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {2025, 2, 18},
}
local u259 = {
    eventName = "ReactRootSummary",
    description = "Summary of React performance for a root",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/3321660204/React+Profiler+Metric+Issues+and+Path+Forward#New-Metrics-%E2%9C%A8",
    backends = {"EventIngest"},
    lastUpdated = {2025, 2, 18},
}
u259.throttlingPercentage = game:DefineFastInt("ReactRootSummaryEventThrottleHunderedthsPercent2", 0)
local u272 = {
    eventName = "ReactRootTaskCount",
    description = "Task counts for React performance for a root over a period",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/3321660204/React+Profiler+Metric+Issues+and+Path+Forward#New-Metrics-%E2%9C%A8",
    backends = {"RobloxTelemetryCounter"},
    lastUpdated = {2025, 2, 18},
}
local u279 = {
    eventName = "ReactRootUpdate",
    description = "Task stats for individual React root updates, all in milliseconds",
    links = "https://roblox.atlassian.net/wiki/spaces/APEX/pages/3321660204/React+Profiler+Metric+Issues+and+Path+Forward#New-Metrics-%E2%9C%A8",
    backends = {"RobloxTelemetryStat"},
    lastUpdated = {2025, 2, 18},
}
local u286 = {}
u286.__index = u286

function u286.new(a1)
    -- Line: 451
    -- upvalues: KllSketch (val), u44 (val), u50 (val), u286 (val), u160 (val), u86 (ref)
    -- types: a1: string?
    local v1 = {}
    local v2 = {}
    local v3 = {}
    local v4 = {}
    local v5 = {}
    local v6 = {}
    v1.all = KllSketch.new(u44)
    v2.all = KllSketch.new(u44)
    v3.all = KllSketch.new(u44)

    if u50 then
        v4.all = {}
        v5.all = {}
        v6.all = {}
    end

    local v7 = {
        started = false,
        periodStartMs = 0,
        reactFrameTimeMs = 0,
        frameMetrics = {
            totalFrameCount = 0,
            reactFrameCount = 0,
            totalReactTimeMs = 0,
            totalCorescriptTimeMs = 0,
            maxReactFrameTimeMs = 0,
            allFrameHistogram = {0, 0, 0, 0},
            reactFrameHistogram = {0, 0, 0, 0},
            reactDropChangeHistogram = {0, 0, 0, 0},
        },
        rootsMetrics = {},
        sessionMetrics = {
            updateTime = {numRoots = 1, sketches = v1, allData = if not u50 then {} else v4},
            commitTime = {numRoots = 1, sketches = v2, allData = if not u50 then {} else v5},
            timeToUpdate = {numRoots = 1, sketches = v3, allData = if not u50 then {} else v6},
            timePerFrame = {sketch = KllSketch.new(u44), allData = {}},
            timePerReactFrame = {sketch = KllSketch.new(u44), allData = {}},
        },
        context = a1,
    }
    local u96 = setmetatable(v7, u286)
    u96.schedulerStateMachine = u160.new(
        function(a1) -- Line: 506; upvalues: u96 (val)
            u96:addToFrame(a1)
        end,
        function(a1, a2) -- Line: 508; upvalues: u96 (val), u86 (upval)
            u96:trackSessionSketches(a1, a2)

            if u86 then
                u96:reportRoot(a1, a2)
            end
        end
    )

    return u96
end

function u286.start(a1) -- Line: 518; upvalues: schedulingProfiler (val), RunService (val), u21 (val), u87 (ref)
    a1.started = true
    a1:resetState()

    schedulingProfiler.registerProfilerEventCallback(function(a1_2, a2)
        -- Line: 522
        -- upvalues: a1 (val)
        -- types: a1_2: number
        a1.schedulerStateMachine:transition(a1_2, a2)
    end)

    RunService.Heartbeat:Connect(function(a1_2) -- Line: 526; upvalues: a1 (val), u21 (upval), u87 (upval)
        a1:processFrame(a1_2 * 1000)

        a1.reactFrameTimeMs = 0
        local v1 = os.clock() * 1000 - a1.periodStartMs

        if u21 < v1 then
            if u87 then
                a1:reportPeriod()
            end

            a1:resetState()
        end
    end)
end

function u286:resetState() -- Line: 541
    self.periodStartMs = os.clock() * 1000
    self.frameMetrics = {
        totalFrameCount = 0,
        reactFrameCount = 0,
        totalReactTimeMs = 0,
        totalCorescriptTimeMs = 0,
        maxReactFrameTimeMs = 0,
        allFrameHistogram = {0, 0, 0, 0},
        reactFrameHistogram = {0, 0, 0, 0},
        reactDropChangeHistogram = {0, 0, 0, 0},
    }
    self.rootsMetrics = {}
end

function u286.getRootName(a1, a2) -- Line: 558
    if a2 then
        if a2.containerInfo.Name ~= "Folder" then
            return a2.containerInfo.Name
        end

        if a2.current and a2.current.child and a2.current.child.memoizedProps then
            for i, j in a2.current.child.memoizedProps do
                if typeof(i) == "string" then
                    return i
                end
            end
        end
    end

    return "Unknown"
end

function u286:addToFrame(a2) -- Line: 575
    self.reactFrameTimeMs = self.reactFrameTimeMs + a2
end

function u286:trackSessionSketches(a2, a3)
    -- Line: 579
    -- upvalues: u50 (val), KllSketch (val), u44 (val)
    -- types: self: table, a2: table
    if not self.sessionMetrics then
        return
    end

    local v1 = self:getRootName(a3)

    if a2.tag == "RootUpdateTime" then
        local v2 = os.clock() * 1000 - a2.StartTimeMs

        if u50 then
            table.insert(self.sessionMetrics.updateTime.allData.all, a2.RenderMs + a2.CommitMs)
            table.insert(self.sessionMetrics.commitTime.allData.all, a2.CommitMs)
            table.insert(self.sessionMetrics.timeToUpdate.allData.all, v2)
        end

        self.sessionMetrics.updateTime.sketches.all:insert(a2.RenderMs + a2.CommitMs)
        self.sessionMetrics.commitTime.sketches.all:insert(a2.CommitMs)
        self.sessionMetrics.timeToUpdate.sketches.all:insert(v2)

        if not self.sessionMetrics.updateTime.sketches[v1] then
            self.sessionMetrics.updateTime.sketches[v1] = (KllSketch.new(u44))

            if u50 then
                self.sessionMetrics.updateTime.allData[v1] = {}
            end

            local updateTime_2 = self.sessionMetrics.updateTime
            updateTime_2.numRoots = updateTime_2.numRoots + 1
        end

        self.sessionMetrics.updateTime.sketches[v1]:insert(a2.RenderMs + a2.CommitMs)

        if u50 then
            table.insert(self.sessionMetrics.updateTime.allData[v1], a2.RenderMs + a2.CommitMs)
        end

        if not self.sessionMetrics.commitTime.sketches[v1] then
            self.sessionMetrics.commitTime.sketches[v1] = (KllSketch.new(u44))

            if u50 then
                self.sessionMetrics.commitTime.allData[v1] = {}
            end

            local commitTime_2 = self.sessionMetrics.commitTime
            commitTime_2.numRoots = commitTime_2.numRoots + 1
        end

        self.sessionMetrics.commitTime.sketches[v1]:insert(a2.CommitMs)

        if u50 then
            table.insert(self.sessionMetrics.commitTime.allData[v1], a2.CommitMs)
        end

        if not self.sessionMetrics.timeToUpdate.sketches[v1] then
            self.sessionMetrics.timeToUpdate.sketches[v1] = (KllSketch.new(u44))

            if u50 then
                self.sessionMetrics.timeToUpdate.allData[v1] = {}
            end

            local timeToUpdate = self.sessionMetrics.timeToUpdate
            timeToUpdate.numRoots = timeToUpdate.numRoots + 1
        end

        self.sessionMetrics.timeToUpdate.sketches[v1]:insert(v2)

        if u50 then
            table.insert(self.sessionMetrics.timeToUpdate.allData[v1], v2)
        end
    end
end

function u286:reportRoot(a2, a3)
    -- Line: 639
    -- upvalues: u56 (val), u62 (val), TelemetryService (val), u279 (val), u159 (val)
    -- types: self: table, a2: table
    local v1
    local v2 = self:getRootName(a3)

    if not self.rootsMetrics[v2] then
        local rootsMetrics = self.rootsMetrics
        v1 = {
            update_count = 0,
            render_total_time_ms = 0,
            commit_total_time_ms = 0,
            max_render_time_ms = 0,
            max_commit_time_ms = 0,
            max_update_time_ms = 0,
            passive_effects_count = 0,
            passive_effects_total_time_ms = 0,
            max_passive_effects_time_ms = 0,
            total_time_to_update_ms = 0,
            max_time_to_update_ms = 0,
            layout_effects_count = if not u56 then nil else 0,
        }
        v1.layout_effects_total_time_ms = if not u56 then nil else 0
        v1.data_model_update_total_time_ms = if not u56 then nil else if not u62 then nil else 0
        v1.max_layout_effects_time_ms = if not u56 then nil else 0
        v1.max_data_model_update_time_ms = if not u56 then nil else if not u62 then nil else 0
        rootsMetrics[v2] = v1
    end

    local v3 = self.rootsMetrics[v2]

    if a2.tag == "RootPassiveEffectsTime" then
        TelemetryService:LogStat(
            u279,
            {
                customFields = {
                    updateType = "PassiveEffects",
                    rootName = v2,
                    deviceTier = u159,
                    context = self.context,
                },
            },
            a2.PassiveEffectsMs
        )

        v3.passive_effects_count = v3.passive_effects_count + 1
        v3.passive_effects_total_time_ms = v3.passive_effects_total_time_ms + a2.PassiveEffectsMs

        if not (v3.max_passive_effects_time_ms < a2.PassiveEffectsMs) then
            return
        end

        v3.max_passive_effects_time_ms = a2.PassiveEffectsMs

        return
    end

    if a2.tag == "RootUpdateTime" then
        v1 = os.clock() * 1000 - a2.StartTimeMs
        TelemetryService:LogStat(
            u279,
            {
                customFields = {
                    updateType = "TimeToComplete",
                    rootName = v2,
                    deviceTier = u159,
                    context = self.context,
                },
            },
            v1
        )

        v3.total_time_to_update_ms = v3.total_time_to_update_ms + v1

        if v3.max_time_to_update_ms < v1 then
            v3.max_time_to_update_ms = v1
        end

        TelemetryService:LogStat(
            u279,
            {
                customFields = {
                    updateType = "RenderAndCommit",
                    rootName = v2,
                    deviceTier = u159,
                    context = self.context,
                },
            },
            a2.RenderMs + a2.CommitMs
        )

        TelemetryService:LogStat(
            u279,
            {
                customFields = {
                    updateType = "Commit",
                    rootName = v2,
                    deviceTier = u159,
                    context = self.context,
                },
            },
            a2.CommitMs
        )

        if u56 then
            if 0 < a2.LayoutEffectsMs then
                TelemetryService:LogStat(
                    u279,
                    {
                        customFields = {
                            updateType = "LayoutEffects",
                            rootName = v2,
                            deviceTier = u159,
                            context = self.context,
                        },
                    },
                    a2.LayoutEffectsMs
                )
            end

            if u62 then
                TelemetryService:LogStat(
                    u279,
                    {
                        customFields = {
                            updateType = "DataModelUpdate",
                            rootName = v2,
                            deviceTier = u159,
                            context = self.context,
                        },
                    },
                    a2.CommitMs - a2.LayoutEffectsMs
                )
            end
        end

        v3.update_count = v3.update_count + 1

        if v3.max_update_time_ms < a2.RenderMs + a2.CommitMs then
            v3.max_update_time_ms = a2.RenderMs + a2.CommitMs
        end

        v3.render_total_time_ms = v3.render_total_time_ms + a2.RenderMs
        v3.commit_total_time_ms = v3.commit_total_time_ms + a2.CommitMs

        if v3.max_render_time_ms < a2.RenderMs then
            v3.max_render_time_ms = a2.RenderMs
        end

        if v3.max_commit_time_ms < a2.CommitMs then
            v3.max_commit_time_ms = a2.CommitMs
        end

        if u56 then
            if 0 < a2.LayoutEffectsMs then
                v3.layout_effects_count = v3.layout_effects_count + 1
                v3.layout_effects_total_time_ms = v3.layout_effects_total_time_ms + a2.LayoutEffectsMs

                if v3.max_layout_effects_time_ms < a2.LayoutEffectsMs then
                    v3.max_layout_effects_time_ms = a2.LayoutEffectsMs
                end
            end

            if u62 then
                v3.data_model_update_total_time_ms = v3.data_model_update_total_time_ms
                    + (a2.CommitMs - a2.LayoutEffectsMs)

                if v3.max_data_model_update_time_ms < a2.CommitMs - a2.LayoutEffectsMs then
                    v3.max_data_model_update_time_ms = a2.CommitMs - a2.LayoutEffectsMs
                end
            end
        end
    end
end

function u286.getFrameBucket(a1, a2) -- Line: 778; types: a1: table, a2: number
    return (math.min(4, (math.floor((math.max(0, a2 - 2)) / 16.666666666666668)) + 1))
end

function u286:processFrame(a2)
    -- Line: 785
    -- upvalues: EngineFeature (val), u73 (val), RunService (val), u50 (val)
    -- types: self: table, a2: number
    local frameMetrics = self.frameMetrics
    local reactFrameTimeMs = self.reactFrameTimeMs

    if EngineFeature and u73 then
        local TotalScriptPlusExecutionTime = RunService:GetTotalScriptPlusExecutionTime()

        if TotalScriptPlusExecutionTime > 0 then
            frameMetrics.totalCorescriptTimeMs = frameMetrics.totalCorescriptTimeMs
                + TotalScriptPlusExecutionTime
        end
    end

    frameMetrics.totalFrameCount = frameMetrics.totalFrameCount + 1
    local v1 = self:getFrameBucket(a2)
    local allFrameHistogram = frameMetrics.allFrameHistogram
    allFrameHistogram[v1] = allFrameHistogram[v1] + 1

    self.sessionMetrics.timePerFrame.sketch:insert(reactFrameTimeMs)

    if u50 then
        table.insert(self.sessionMetrics.timePerFrame.allData, reactFrameTimeMs)
    end

    if reactFrameTimeMs > 0 then
        frameMetrics.totalReactTimeMs = frameMetrics.totalReactTimeMs + reactFrameTimeMs
        local reactFrameHistogram = frameMetrics.reactFrameHistogram
        reactFrameHistogram[v1] = reactFrameHistogram[v1] + 1

        self.sessionMetrics.timePerReactFrame.sketch:insert(reactFrameTimeMs)

        if u50 then
            table.insert(self.sessionMetrics.timePerReactFrame.allData, reactFrameTimeMs)
        end

        frameMetrics.reactFrameCount = frameMetrics.reactFrameCount + 1

        if frameMetrics.maxReactFrameTimeMs < reactFrameTimeMs then
            frameMetrics.maxReactFrameTimeMs = reactFrameTimeMs
        end

        local v2 = v1 - (self:getFrameBucket(a2 - reactFrameTimeMs))
        local reactDropChangeHistogram = frameMetrics.reactDropChangeHistogram
        local v3 = v2 + 1
        reactDropChangeHistogram[v3] = reactDropChangeHistogram[v3] + 1
    end
end

function u286:reportPeriod()
    -- Line: 824
    -- upvalues: TelemetryService (val), u232 (val), u185 (ref), u245 (val), u159 (val), EngineFeature (val), u73 (val)
    -- upvalues: u252 (val), u56 (val), u62 (val), u259 (val), u272 (val)
    local v1
    local frameMetrics = self.frameMetrics
    local v2 = os.clock() * 1000 - self.periodStartMs
    local v3 = {
        period_length_ms = v2,
        react_total_time_ms = frameMetrics.totalReactTimeMs,
        react_total_time_pct = frameMetrics.totalReactTimeMs / v2,
        react_frame_count = frameMetrics.reactFrameCount,
        total_frame_count = frameMetrics.totalFrameCount,
        corescript_total_time_ms = frameMetrics.totalCorescriptTimeMs,
        corescript_total_time_pct = frameMetrics.totalCorescriptTimeMs / v2,
        average_react_all_frame_ms = frameMetrics.totalReactTimeMs / frameMetrics.totalFrameCount,
    }
    v3.average_react_only_frame_ms = if not (0 < frameMetrics.reactFrameCount) then
        0
    else
        frameMetrics.totalReactTimeMs / frameMetrics.reactFrameCount
    v3.max_react_frame_ms = frameMetrics.maxReactFrameTimeMs
    v3.all_frame_drop0 = frameMetrics.allFrameHistogram[1]
    v3.all_frame_drop1 = frameMetrics.allFrameHistogram[2]
    v3.all_frame_drop2 = frameMetrics.allFrameHistogram[3]
    v3.all_frame_drop3 = frameMetrics.allFrameHistogram[4]
    v3.react_frame_drop0 = frameMetrics.reactFrameHistogram[1]
    v3.react_frame_drop1 = frameMetrics.reactFrameHistogram[2]
    v3.react_frame_drop2 = frameMetrics.reactFrameHistogram[3]
    v3.react_frame_drop3 = frameMetrics.reactFrameHistogram[4]
    v3.react_drop_change0 = frameMetrics.reactDropChangeHistogram[1]
    v3.react_drop_change1 = frameMetrics.reactDropChangeHistogram[2]
    v3.react_drop_change2 = frameMetrics.reactDropChangeHistogram[3]
    v3.react_drop_change3 = frameMetrics.reactDropChangeHistogram[4]

    TelemetryService:LogEvent(
        u232,
        {standardizedFields = u185, customFields = v3}
    )

    TelemetryService:LogStat(
        u245,
        {
            customFields = {stat = "ReactTotalTimePct", context = self.context, deviceTier = u159},
        },
        v3.react_total_time_pct
    )

    if EngineFeature and u73 then
        TelemetryService:LogStat(
            u245,
            {
                customFields = {stat = "TotalCorescriptTimePct", context = self.context, deviceTier = u159},
            },
            v3.corescript_total_time_pct
        )
    end

    TelemetryService:LogStat(
        u245,
        {
            customFields = {stat = "AverageReactAllFrameMs", context = self.context, deviceTier = u159},
        },
        v3.average_react_all_frame_ms
    )

    TelemetryService:LogStat(
        u245,
        {
            customFields = {stat = "AverageReactOnlyFrameMs", context = self.context, deviceTier = u159},
        },
        v3.average_react_only_frame_ms
    )

    local v4 = {customFields = {stat = "MaxReactFrameMs", context = self.context, deviceTier = u159}}
    TelemetryService:LogStat(u245, v4, v3.max_react_frame_ms)

    for i = 1, 4 do
        v4 = i - 1
        TelemetryService:LogCounter(
            u252,
            {
                customFields = {
                    category = "AllFrame",
                    bucket = v4,
                    context = self.context,
                    deviceTier = u159,
                },
            },
            frameMetrics.allFrameHistogram[i]
        )

        TelemetryService:LogCounter(
            u252,
            {
                customFields = {
                    category = "ReactFrame",
                    bucket = v4,
                    context = self.context,
                    deviceTier = u159,
                },
            },
            frameMetrics.reactFrameHistogram[i]
        )

        TelemetryService:LogCounter(
            u252,
            {
                customFields = {
                    category = "ReactDropChange",
                    bucket = v4,
                    context = self.context,
                    deviceTier = u159,
                },
            },
            frameMetrics.reactDropChangeHistogram[i]
        )
    end

    local v5 = nil
    local v6 = nil
    local v7 = self

    for j, k in self.rootsMetrics, v5, v6 do
        k.root_name = j
        k.update_total_time_ms = k.render_total_time_ms + k.commit_total_time_ms
        k.total_time_ms = k.update_total_time_ms + k.passive_effects_total_time_ms
        k.avg_render_time_ms = k.render_total_time_ms / k.update_count
        k.context = v7.context
        v1 = k.update_total_time_ms + k.passive_effects_total_time_ms
        k.total_time_pct = v1 / v3.react_total_time_ms
        k.avg_update_time_ms = k.update_total_time_ms / k.update_count
        k.avg_commit_time_ms = k.commit_total_time_ms / k.update_count

        if u56 then
            k.avg_layout_effects_time_ms = k.layout_effects_total_time_ms / k.layout_effects_count

            if u62 then
                k.avg_data_model_update_time_ms = k.data_model_update_total_time_ms / k.update_count
            end
        end

        k.avg_passive_effects_time_ms = k.passive_effects_total_time_ms / k.passive_effects_count
        k.avg_time_to_update_ms = k.total_time_to_update_ms / k.update_count

        TelemetryService:LogEvent(
            u259,
            {standardizedFields = u185, customFields = k}
        )

        TelemetryService:LogCounter(
            u272,
            {
                customFields = {
                    task = "RenderAndCommit",
                    rootName = k.root_name,
                    deviceTier = u159,
                    context = v7.context,
                },
            },
            k.update_count
        )

        if u56 then
            TelemetryService:LogCounter(
                u272,
                {
                    customFields = {
                        task = "LayoutEffects",
                        rootName = k.root_name,
                        deviceTier = u159,
                        context = v7.context,
                    },
                },
                k.layout_effects_count
            )
        end

        TelemetryService:LogCounter(
            u272,
            {
                customFields = {
                    task = "PassiveEffects",
                    rootName = k.root_name,
                    deviceTier = u159,
                    context = v7.context,
                },
            },
            k.passive_effects_count
        )
    end
end

function generatePercentilesFromSingleSketch(a1) -- Line: 971; upvalues: u142 (val)
    local v1 = "{"

    for i, j in u142 do
        v1 = v1 .. "\"p" .. j .. "\":"
        v1 = v1 .. a1:getPercentile((tonumber(j)) or 0)

        if i < #u142 then
            v1 = v1 .. ","
        end
    end

    return v1 .. "}"
end

function generatePercentilesFromSketches(a1, a2) -- Line: 985; upvalues: u142 (val); types: a1: table, a2: number
    local v1, v2
    local v3 = "{"
    local v4 = nil
    local v5 = nil

    for i, j in u142, v4, v5 do
        v3 = v3 .. "\"p" .. j .. "\":{"
        v1 = tonumber(j) or 0
        v2 = 0

        for k, n in a1 do
            v2 = v2 + 1
            v3 = v3 .. "\"" .. k .. "\":" .. n:getPercentile(v1)

            if v2 < v6 then
                v3 = v3 .. ","
            end
        end

        v3 = v3 .. (if not (i < #u142) then "}" else "},")
    end

    return v3 .. "}"
end

function u286:reportPercentError(a2, a3, a4, a5)
    -- Line: 1005
    -- upvalues: u142 (val), TelemetryService (val), u231 (ref), u185 (ref)
    local v1, v2, v3, v4
    table.sort(a2)

    local v5 = #a2

    if v5 < 1 then
        return
    end

    local v6 = nil
    local v7 = nil
    local v8, v9, v10 = a2, a3, a5

    for i, j in u142, v6, v7 do
        v1 = v8[math.ceil(((tonumber(j)) or 0) / 100 * v5)]
        v2 = if not v9.sketches then
            v9.sketch:getPercentile(j)
        else
            v9.sketches[v10]:getPercentile(j)
        v3 = 0

        if v1 ~= 0 or v2 == 0 then
            if v1 ~= 0 then
                v3 = (v2 - v1) * 100 / v1
            end

            v4 = {
                rootName = v10,
                percentile = j,
                metric = v11,
                numDatapoints = v5,
                context = v12.context,
                approxError = v3,
            }
            TelemetryService:LogEvent(
                u231,
                {standardizedFields = u185, customFields = v4}
            )
        end
    end
end

function u286.reportSession(a1) -- Line: 1045; upvalues: u50 (val), TelemetryService (val), u197 (val), u185 (ref)
    if not a1.started then
        return
    end

    local v1 = {
        reactUpdateTime = generatePercentilesFromSketches(a1.sessionMetrics.updateTime.sketches, a1.sessionMetrics.updateTime.numRoots),
        reactCommitTime = generatePercentilesFromSketches(a1.sessionMetrics.commitTime.sketches, a1.sessionMetrics.commitTime.numRoots),
        reactTimeToUpdate = generatePercentilesFromSketches(a1.sessionMetrics.timeToUpdate.sketches, a1.sessionMetrics.timeToUpdate.numRoots),
        timePerFrame = generatePercentilesFromSingleSketch(a1.sessionMetrics.timePerFrame.sketch),
        timePerReactFrame = generatePercentilesFromSingleSketch(a1.sessionMetrics.timePerReactFrame.sketch),
    }

    if u50 then
        local v2 = nil
        local v3 = nil
        local v4 = a1

        for i, j in a1.sessionMetrics, v2, v3 do
            if not j.sketches then
                v4:reportPercentError(j.allData, j, i, "all")
            else
                for k, n in j.allData do
                    v4:reportPercentError(n, j, i, k)
                end
            end
        end
    end

    TelemetryService:LogEvent(
        u197,
        {standardizedFields = u185, customFields = v1}
    )
end

return (u286.new(FStringReactSchedulingContext))