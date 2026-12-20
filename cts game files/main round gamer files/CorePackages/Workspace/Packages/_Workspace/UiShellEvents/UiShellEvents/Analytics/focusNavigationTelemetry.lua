-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UiShellEvents.UiShellEvents.Analytics.focusNavigationTelemetry
-- Decompile time: 3.98 ms

local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("UiShellEvents").Parent
local TelemetryBackends = require(Parent.LoggingProtocol).TelemetryBackends

require(Parent.FocusNavigationUtils)

local u18 = {
    eventName = "KeyboardFocusModeEnteredCounter",
    lastUpdated = "2026-06-22",
    description = "Counts # of sessions that use keyboard mode.",
    backends = {"RobloxTelemetryCounter"},
}
local u21 = {
    eventName = "KeyboardFocusModeEnteredEvent",
    throttlingPercentage = 10000,
    lastUpdated = "2026-06-22",
    description = "Tracks % of DAUs that use keyboard mode.",
    backends = {"EventIngest"},
}
local u24 = {
    eventName = "FocusNavToggledEvent",
    links = "proto-schemas: production/eventstream/console/focus_nav_toggled.proto",
    description = "Fired when the user enters or exits focus navigation. Sent to ingest_proto.focus_nav_toggled.",
}
u24.backends = {TelemetryBackends.EventIngest}
u24.throttlingPercentage = game:DefineFastInt("FocusNavToggledEventThrottleHundredthsPercent", 10000)
u24.lastUpdated = {26, 10, 4}
local u37 = {
    eventName = "ShortcutBarToggle",
    links = "proto-schemas: production/eventstream/console/shortcut_bar_toggle.proto",
    description = "Fired when focus navigation dispatches a shortcut the user pressed to a handler. Sent to ingest_proto.shortcut_bar_toggle.",
}
u37.backends = {TelemetryBackends.EventIngest}
u37.throttlingPercentage = game:DefineFastInt("ShortcutBarToggleThrottleHundredthsPercent", 10000)
u37.lastUpdated = {26, 10, 4}
local u50 = {
    eventName = "FocusNavToggledCounter",
    description = "Counts focus navigation entries and exits by entry and input type.",
}
u50.backends = {TelemetryBackends.Counter}
u50.lastUpdated = {26, 10, 4}
local u57 = {
    eventName = "FocusNavShortcutToggleCounter",
    description = "Counts shortcuts used in focus navigation by action and input type.",
}
u57.backends = {TelemetryBackends.Counter}
u57.lastUpdated = {26, 10, 4}
local u64 = {
    eventName = "FocusNavToggledPoints",
    description = "Focus navigation entries and exits with page and keyboard details, for Grafana breakdowns.",
}
u64.backends = {TelemetryBackends.Points}
u64.throttlingPercentage = game:DefineFastInt("FocusNavToggledPointsThrottleHundredthsPercent", 10000)
u64.lastUpdated = {26, 10, 4}
local u77 = {
    eventName = "FocusNavShortcutTogglePoints",
    description = "Shortcuts used in focus navigation with button and page, for Grafana breakdowns.",
}
u77.backends = {TelemetryBackends.Points}
u77.throttlingPercentage = game:DefineFastInt("FocusNavShortcutTogglePointsThrottleHundredthsPercent", 10000)
u77.lastUpdated = {26, 10, 4}

local function logToAllBackends(a1, a2, a3, a4, a5)
    -- Line: 93
    -- upvalues: TelemetryService (val)
    -- types: a1: table, a2: table, a3: table, a4: table, a5: table
    TelemetryService:LogEvent(
        a1,
        {customFields = a4}
    )

    TelemetryService:LogEvent(
        a2,
        {customFields = a4}
    )

    TelemetryService:LogCounter(
        a3,
        {customFields = a5},
        1
    )
end

local u93 = {
    Enum.TelemetryStandardizedField.AddOsInfo,
    Enum.TelemetryStandardizedField.AddSessionInfo,
}

return {
    logKeyboardFocusModeEntered = function() -- Line: 125; upvalues: TelemetryService (val), u21 (val), u93 (val), u18 (val)
        TelemetryService:LogEvent(
            u21,
            {customFields = {}, standardizedFields = u93}
        )

        TelemetryService:LogCounter(
            u18,
            {customFields = {}, standardizedFields = u93}
        )
    end,
    logFocusNavToggled = function(a1) -- Line: 105; upvalues: logToAllBackends (val), u24 (val), u64 (val), u50 (val); types: a1: table
        logToAllBackends(
            u24,
            u64,
            u50,
            a1,
            {entry = a1.entry, input_type = a1.input_type}
        )
    end,
    logFocusNavShortcutToggle = function(a1) -- Line: 112; upvalues: logToAllBackends (val), u37 (val), u77 (val), u57 (val); types: a1: table
        logToAllBackends(
            u37,
            u77,
            u57,
            a1,
            {action = a1.action, input_type = a1.input_type}
        )
    end,
}