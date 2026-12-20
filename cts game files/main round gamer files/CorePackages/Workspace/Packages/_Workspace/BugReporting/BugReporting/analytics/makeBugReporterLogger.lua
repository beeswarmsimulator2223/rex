-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BugReporting.BugReporting.analytics.makeBugReporterLogger
-- Decompile time: 7.01 ms

local Parent = script:FindFirstAncestor("BugReporting").Parent
local Dash = require(Parent.Dash)
local mutedError = require(Parent.Loggers).mutedError
local LoggingProtocol = require(Parent.LoggingProtocol)
local tutils = require(Parent.tutils)

require(script.Parent.Parent.BugReporterTypes)

local v1 = game:DefineFastInt("BugReporterMilestoneHundredthsPercent", 0)
local v2 = game:DefineFastInt("BugReporterErrorHundredthsPercent", 0)
local u37 = {
    eventName = "BugReporter_MilestoneDetails",
    description = "Milestone events related to in-app bug reporting",
    links = "",
}
u37.backends = {
    LoggingProtocol.TelemetryBackends.Points,
    LoggingProtocol.TelemetryBackends.EventIngest,
}
u37.throttlingPercentage = v1
u37.lastUpdated = {25, 2, 18}
local u47 = {
    eventName = "BugReporter_ErrorDetails",
    description = "Error details related to in-app bug reporting",
    links = "",
}
u47.backends = {
    LoggingProtocol.TelemetryBackends.Points,
    LoggingProtocol.TelemetryBackends.EventIngest,
}
u47.throttlingPercentage = v2
u47.lastUpdated = {25, 2, 18}
local u57 = {
    eventName = "BugReporter_ErrorCounter",
    throttlingPercentage = 0,
    description = "Error related to in-app bug reporting",
}
u57.backends = {LoggingProtocol.TelemetryBackends.Counter}
u57.lastUpdated = {25, 2, 18}
local u121 = {
    ReportInitiated = {
        eventName = "BugReporter_Counter_ReportInitiated",
        throttlingPercentage = 0,
        description = "Counter tracking when the in-app bug reporting flow has be initiated",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {25, 2, 18},
    },
    ReportOpened = {
        eventName = "BugReporter_Counter_ReportOpened",
        throttlingPercentage = 0,
        description = "Counter tracking when the in-app bug reporting UI has opened",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {25, 2, 18},
    },
    ReportSubmitted = {
        eventName = "BugReporter_Counter_ReportSubmitted",
        throttlingPercentage = 0,
        description = "Counter tracking when a in-app bug report has been submitted",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {25, 2, 18},
    },
    ReportSucceeded = {
        eventName = "BugReporter_Counter_ReportSucceeded",
        throttlingPercentage = 0,
        description = "Counter tracking when a in-app bug report has been sent successfully",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {25, 2, 18},
    },
    ReportAbandoned = {
        eventName = "BugReporter_Counter_ReportAbandoned",
        throttlingPercentage = 0,
        description = "Counter tracking when the in-app bug report flow has been abandoned before completion",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {25, 2, 18},
    },
    ScreenshotCaptured = {
        eventName = "BugReporter_Counter_ScreenshotCaptured",
        throttlingPercentage = 0,
        description = "Counter tracking when a screenshot has been captured for an in-app bug report",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {25, 2, 18},
    },
    ScreenshotUploaded = {
        eventName = "BugReporter_Counter_ScreenshotUploaded",
        throttlingPercentage = 0,
        description = "Counter tracking when a screenshot has been uploaded for an in-app bug report",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {25, 2, 18},
    },
}

return function(a1, a2)
    -- Line: 134
    -- upvalues: u57 (val), u47 (val), Dash (val), tutils (val), u37 (val), u121 (val), mutedError (val)
    assert(a1, "loggingProtocol must exist")
    assert(a2, "trigger must exist")

    return {
        reportError = function(a1_2, a2_2)
            -- Line: 139
            -- upvalues: a1 (val), u57 (upval), a2 (val), u47 (upval), Dash (upval), tutils (upval)
            a1:logRobloxTelemetryCounter(
                u57,
                1,
                {errorType = a1_2, trigger = a2}
            )

            local v1 = {
                Enum.TelemetryStandardizedField.AddOsInfo,
                Enum.TelemetryStandardizedField.AddSessionInfo,
            }
            local v2 = a2_2 or {}
            local v3 = Dash.assign(
                {errorType = a1_2, trigger = a2},
                v2
            )

            a1:logRobloxTelemetryEvent(u47, v1, v3)

            if not _G.__TEST_SUITE_PACKAGE__ and not _G.__TESTEZ_RUNNING_TEST__ then
                warn((("Bug reporter ui error: %* %*\n%*"):format(a2, a1_2, (tutils.toString(a2_2)))))
            end
        end,
        reportMilestone = function(a1_2, a2_2) -- Line: 165; upvalues: a1 (val), u37 (upval), Dash (upval), a2 (val)
            local v1 = {
                Enum.TelemetryStandardizedField.AddOsInfo,
                Enum.TelemetryStandardizedField.AddSessionInfo,
            }
            local v2 = a2_2 or {}
            local v3 = Dash.assign(
                {trigger = a2, milestone = a1_2},
                v2
            )

            a1:logRobloxTelemetryEvent(u37, v1, v3)
        end,
        reportCounter = function(a1_2, a2_2)
            -- Line: 180
            -- upvalues: u121 (upval), mutedError (upval), a1 (val), Dash (upval), a2 (val)
            local v1 = u121[a1_2]

            if v1 == nil then
                mutedError((("Bug reporter logging error: No counter config found for %*"):format(a1_2)))
                return
            end

            a1:logRobloxTelemetryCounter(
                v1,
                1,
                (Dash.assign(
                    {trigger = a2},
                    a2_2 or {}
                ))
            )
        end,
    }
end