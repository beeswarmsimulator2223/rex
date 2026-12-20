-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UiShellEvents.UiShellEvents.createAppLaunchReactProfilerLogger
-- Decompile time: 11.84 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script.Parent.Parent

require(Parent.AppCommonLib)

local LoggingProtocol = require(Parent.LoggingProtocol)
local isReactProfilingEnabled = require(Parent.RoactUtils).Profiling.isReactProfilingEnabled
local u24 = game:DefineFastFlag("SupportTerminalMilestoneInReactProfilerLogger", false)
local u30 = game:DefineFastInt("AppLaunchReactProfilerLoggerCollectionTimeoutSec", 30)
local u36 = game:DefineFastString("SupportedAppLaunchMilestonesForReactProfilerLogger", "lua_app_starter_script_requires_end,fetch_homepage_data_begin,fetch_homepage_data_end,home_page_interactive")

local function getSupportedMilestones() -- Line: 20; upvalues: u36 (val)
    local v1 = {}

    for i, j in (u36:split(",")) do
        v1[j] = true
    end

    return v1
end

local u38 = {
    eventName = "AppLaunchReactProfilerUpdateCount",
    throttlingPercentage = 0,
    backends = {"RobloxTelemetryStat"},
    lastUpdated = {2025, 2, 25},
}
local u45 = {
    eventName = "AppLaunchReactProfilerRenderDuration",
    throttlingPercentage = 0,
    backends = {"RobloxTelemetryStat"},
    lastUpdated = {2025, 2, 25},
}
local u52 = {
    eventName = "AppLaunchReactProfilerCommitDuration",
    throttlingPercentage = 0,
    backends = {"RobloxTelemetryStat"},
    lastUpdated = {2025, 2, 25},
}
local u59 = {
    eventName = "AppLaunchReactProfilerExclusiveRenderDuration",
    throttlingPercentage = 0,
    backends = {"RobloxTelemetryStat"},
    lastUpdated = {2025, 2, 25},
}
local u66 = {
    eventName = "AppLaunchReactProfilerExclusiveCommitDuration",
    throttlingPercentage = 0,
    backends = {"RobloxTelemetryStat"},
    lastUpdated = {2025, 2, 25},
}

local function logProfilerData(a1)
    -- Line: 81
    -- upvalues: TelemetryService (val), u38 (val), u45 (val), u52 (val), u59 (val), u66 (val)
    -- types: a1: table
    if next(a1) == nil then
        return
    end

    for i, j in a1 do
        TelemetryService:LogStat(
            u38,
            {customFields = {profilerId = j.profilerId, milestoneName = j.milestoneName}},
            j.updateCount
        )

        TelemetryService:LogStat(
            u45,
            {customFields = {profilerId = j.profilerId, milestoneName = j.milestoneName}},
            j.renderDuration
        )

        TelemetryService:LogStat(
            u52,
            {customFields = {profilerId = j.profilerId, milestoneName = j.milestoneName}},
            j.commitDuration
        )

        TelemetryService:LogStat(
            u59,
            {customFields = {profilerId = j.profilerId, milestoneName = j.milestoneName}},
            j.exclusiveRenderDuration
        )

        TelemetryService:LogStat(
            u66,
            {customFields = {profilerId = j.profilerId, milestoneName = j.milestoneName}},
            j.exclusiveCommitDuration
        )
    end
end

local function createProfilerData(a1, a2) -- Line: 120; types: a1: string, a2: string
    return {
        updateCount = 0,
        renderDuration = 0,
        commitDuration = 0,
        exclusiveRenderDuration = 0,
        exclusiveCommitDuration = 0,
        profilerId = a1,
        milestoneName = a2,
    }
end

local function updateProfilerData(a1, a2) -- Line: 133; types: a1: table, a2: table
    a1.updateCount = a1.updateCount + 1
    a1.renderDuration = a1.renderDuration + a2.render.duration
    a1.commitDuration = a1.commitDuration + a2.commit.duration
    a1.exclusiveRenderDuration = a1.exclusiveRenderDuration + a2.render.exclusiveDuration
    a1.exclusiveCommitDuration = a1.exclusiveCommitDuration + a2.commit.exclusiveDuration
end

return function(a1, a2)
    -- Line: 141
    -- upvalues: isReactProfilingEnabled (val), u24 (val), u36 (val), LoggingProtocol (val), u30 (val)
    -- upvalues: logProfilerData (val)
    -- types: a2: string?
    if not isReactProfilingEnabled then
        return
    end

    local u3 = {}
    local u4 = {}

    local function correlateProfilerData() -- Line: 153; upvalues: u3 (ref), u4 (ref)
        local eventName, v1, v2, v3, v4, v5, v6, v7, v8
        local v9 = {}
        local v10 = nil
        local v11 = nil

        for i, j in u3, v10, v11 do
            v5 = #j
            v6 = #u4
            v7 = 1
            v8 = 1
            v1 = nil
            v2 = {
                milestoneName = "aggregate",
                updateCount = 0,
                renderDuration = 0,
                commitDuration = 0,
                exclusiveRenderDuration = 0,
                exclusiveCommitDuration = 0,
                profilerId = i,
            }

            while v7 <= v5 do
                if not (v8 <= v6) then
                    break
                end

                v3 = j[v7]
                v4 = u4[v8]

                if v1 == nil then
                    eventName = v4.eventName
                    v1 = {
                        updateCount = 0,
                        renderDuration = 0,
                        commitDuration = 0,
                        exclusiveRenderDuration = 0,
                        exclusiveCommitDuration = 0,
                        profilerId = i,
                        milestoneName = eventName,
                    }
                end

                if not (v3.render.startTime < v4.eventTime) then
                    if 0 < v1.updateCount then
                        table.insert(v9, v1)
                    end

                    v8 = v8 + 1
                    v1 = nil
                else
                    v1.updateCount = v1.updateCount + 1
                    v1.renderDuration = v1.renderDuration + v3.render.duration
                    v1.commitDuration = v1.commitDuration + v3.commit.duration
                    v1.exclusiveRenderDuration = v1.exclusiveRenderDuration
                        + v3.render.exclusiveDuration
                    v1.exclusiveCommitDuration = v1.exclusiveCommitDuration
                        + v3.commit.exclusiveDuration
                    v2.updateCount = v2.updateCount + 1
                    v2.renderDuration = v2.renderDuration + v3.render.duration
                    v2.commitDuration = v2.commitDuration + v3.commit.duration
                    v2.exclusiveRenderDuration = v2.exclusiveRenderDuration
                        + v3.render.exclusiveDuration
                    v2.exclusiveCommitDuration = v2.exclusiveCommitDuration
                        + v3.commit.exclusiveDuration
                    v7 = v7 + 1
                end
            end

            if v1 and 0 < v1.updateCount then
                table.insert(v9, v1)
            end

            if 0 < v2.updateCount then
                table.insert(v9, v2)
            end
        end

        u3 = {}
        u4 = {}

        return v9
    end

    local function getOrCreateEventsForProfiler(a1) -- Line: 208; upvalues: u3 (ref); types: a1: string
        local v1 = u3[a1]

        if v1 == nil then
            u3[a1] = {}
        end

        return v1
    end

    local u11 = a1.onRender:connect(function(a1) -- Line: 218; upvalues: u3 (ref)
        local profilerId = a1.profilerId
        local v1 = u3[profilerId]

        if v1 == nil then
            u3[profilerId] = {}
        end

        table.insert(
            v1,
            {
                render = a1,
                commit = {
                    duration = 0,
                    exclusiveDuration = 0,
                    profilerId = a1.profilerId,
                    commitTime = a1.commitTime,
                },
            }
        )
    end)
    local u16 = a1.onCommit:connect(function(a1) -- Line: 234; upvalues: u3 (ref)
        local profilerId = a1.profilerId
        local v1 = u3[profilerId]

        if v1 == nil then
            u3[profilerId] = {}
        end

        local v2 = v1[#v1]

        if v2 ~= nil and v2.render.commitTime == a1.commitTime then
            v2.commit = a1
            return
        end

        warn("Profiler invariants are broken")
    end)
    local u17 = nil

    if not u24 then
        u17 = LoggingProtocol.default:setDurationLoggerListener(function(a1)
            -- Line: 266
            -- upvalues: u4 (ref)
            -- types: a1: string
            local v1 = (os.clock()) * 1000
            table.insert(
                u4,
                {eventName = a1, eventTime = v1}
            )
        end)
    else
        local u19 = {}

        for i, j in (u36:split(",")) do
            u19[j] = true
        end

        u17 = LoggingProtocol.default:setDurationLoggerListener(function(a1)
            -- Line: 249
            -- upvalues: u19 (val), u4 (ref), a2 (val), u17 (ref)
            -- types: a1: string
            if u19[a1] then
                local v1 = (os.clock()) * 1000
                table.insert(
                    u4,
                    {eventName = a1, eventTime = v1}
                )
            end

            if a2 ~= nil and a1 == a2 and u17 ~= nil then
                u17:disconnect()

                u17 = nil
            end
        end)
    end

    local function disconnectListeners() -- Line: 275; upvalues: u11 (ref), u16 (ref), u17 (ref)
        if u11 ~= nil then
            u11:disconnect()

            u11 = nil
        end

        if u16 ~= nil then
            u16:disconnect()

            u16 = nil
        end

        if u17 ~= nil then
            u17:disconnect()

            u17 = nil
        end
    end

    task.delay(
        u30,
        function()
            -- Line: 290
            -- upvalues: u11 (ref), u16 (ref), u17 (ref), correlateProfilerData (val), logProfilerData (upval)
            if u11 ~= nil then
                u11:disconnect()

                u11 = nil
            end

            if u16 ~= nil then
                u16:disconnect()

                u16 = nil
            end

            if u17 ~= nil then
                u17:disconnect()

                u17 = nil
            end

            local v1 = correlateProfilerData()
            logProfilerData(v1)
        end
    )
end