-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.LoadingScreenMilestones.LoadingMilestoneTelemetry
-- Decompile time: 6.08 ms

local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TelemetryService = game:GetService("TelemetryService")

require(script.Parent.Types)

local Constants = require(script.Parent.Constants)
local tryMilestoneOperation = require(script.Parent.tryMilestoneOperation)

return {
    reportHoldGateHit = function(a1, a2)
        -- Line: 68
        -- upvalues: tryMilestoneOperation (val), Constants (val), TelemetryService (val)
        -- types: a2: boolean
        return tryMilestoneOperation(function()
            -- Line: 69
            -- upvalues: a1 (val), Constants (upval), a2 (val), TelemetryService (upval)
            local v1 = table.clone(a1)
            v1.dismissSource = Constants.DismissSource.NormalReady
            v1.holdGateHit = a2

            TelemetryService:LogCounter(
                {
                    description = "Completed normal-first HoldOn screens without reduced motion, with readiness and gate-release observations, split by whether readiness preceded gate release.",
                    links = "https://roblox.atlassian.net/wiki/x/AAPROQE",
                    eventName = Constants.EVENT_NAME .. "_HoldGateHit",
                    backends = {"RobloxTelemetryCounter"},
                    lastUpdated = {2026, 10, 12},
                },
                {customFields = v1},
                1
            )
        end)
    end,
    reportContentVisibility = function(a1, a2, a3, a4)
        -- Line: 45
        -- upvalues: tryMilestoneOperation (val), TelemetryService (val), Constants (val)
        -- types: a2: boolean, a3: boolean, a4: boolean
        return tryMilestoneOperation(function()
            -- Line: 51
            -- upvalues: a1 (val), a2 (val), a3 (val), a4 (val), TelemetryService (upval), Constants (upval)
            local v1 = table.clone(a1)
            v1.titleVisible = a2
            v1.creatorVisible = a3
            v1.thumbnailVisible = a4
            v1.allContentVisible = a2 and a3 and a4

            TelemetryService:LogCounter(
                {
                    description = "Completed loading screens with mount and dismissal-start observations, split by title, creator, thumbnail, and all-content visibility before dismissal.",
                    links = "https://roblox.atlassian.net/wiki/x/AAPROQE",
                    eventName = Constants.EVENT_NAME .. "_ContentVisibility",
                    backends = {"RobloxTelemetryCounter"},
                    lastUpdated = {2026, 10, 11},
                },
                {customFields = v1},
                1
            )
        end)
    end,
    reportAddedWait = function(a1, a2, a3)
        -- Line: 27
        -- upvalues: tryMilestoneOperation (val), TelemetryService (val)
        -- types: a2: number
        return tryMilestoneOperation(function()
            -- Line: 32
            -- upvalues: a1 (val), a3 (val), TelemetryService (upval), a2 (val)
            local v1 = table.clone(a1)
            v1.dismissSource = a3

            TelemetryService:LogStat(
                {
                    eventName = "TiltLoadingScreenAddedWait",
                    description = "Milliseconds from the first dismissal request to dismissal start in completed loading screens.",
                    links = "https://roblox.atlassian.net/wiki/x/AAPROQE",
                    backends = {"RobloxTelemetryStat"},
                    lastUpdated = {2026, 10, 1},
                },
                {customFields = v1},
                a2
            )
        end)
    end,
    getMilestoneSessionMetadata = function(a1, a2)
        -- Line: 11
        -- upvalues: Constants (val), RunService (val), UserInputService (val)
        -- types: a1: string
        return {
            category = Constants.CATEGORY,
            page = a2,
            subcategory = a1,
            AppVersion = RunService:GetRobloxVersion(),
            CoreScriptVersion = RunService:GetCoreScriptVersion(),
            Platform = tostring((UserInputService:GetPlatform())),
        }
    end,
    countMilestonesStarted = function(a1) -- Line: 83; upvalues: tryMilestoneOperation (val), TelemetryService (val), Constants (val)
        return tryMilestoneOperation(function()
            -- Line: 84
            -- upvalues: TelemetryService (upval), Constants (upval), a1 (val)
            TelemetryService:LogCounter(
                {
                    description = "Instrumented loading screens, before tracker initialization.",
                    links = "https://roblox.atlassian.net/wiki/x/AAPROQE",
                    eventName = Constants.EVENT_NAME .. "_MilestonesStarted",
                    backends = {"RobloxTelemetryCounter"},
                    lastUpdated = {2026, 11, 2},
                },
                {customFields = a1},
                1
            )
        end)
    end,
    countMilestonesOutcome = function(a1, a2) -- Line: 95; upvalues: tryMilestoneOperation (val), TelemetryService (val), Constants (val)
        return tryMilestoneOperation(function()
            -- Line: 96
            -- upvalues: a1 (val), a2 (val), TelemetryService (upval), Constants (upval)
            local v1 = table.clone(a1)
            v1.outcome = a2

            TelemetryService:LogCounter(
                {
                    description = "Terminal outcomes of instrumented loading screens, independent of TTI sampling.",
                    links = "https://roblox.atlassian.net/wiki/x/AAPROQE",
                    eventName = Constants.EVENT_NAME .. "_MilestonesOutcome",
                    backends = {"RobloxTelemetryCounter"},
                    lastUpdated = {2026, 11, 2},
                },
                {customFields = v1},
                1
            )
        end)
    end,
}