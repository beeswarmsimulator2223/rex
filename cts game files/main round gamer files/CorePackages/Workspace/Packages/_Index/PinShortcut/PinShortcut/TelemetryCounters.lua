-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PinShortcut.PinShortcut.TelemetryCounters
-- Decompile time: 0.62 ms

local Parent = (script:FindFirstAncestor("PinShortcut")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local v1 = game:DefineFastInt("PinShortcutSnackbarTelemetryThrottleHundredthsPercent", 0)

return {
    SnackbarButtonPressed = {
        eventName = "PinShortcut_SnackbarButtonPressed",
        description = "Counter fired when a snackbar action button is pressed. The \"action\" field distinguishes TryAgain and ViewShortcut.",
        links = "",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {2026, 9, 17},
        throttlingPercentage = v1,
    },
    SnackbarShown = {
        eventName = "PinShortcut_SnackbarShown",
        description = "Counter fired when the pin-experience result snackbar is displayed. The \"action\" field distinguishes Success, Failure, and AlreadyExists.",
        links = "",
        backends = {LoggingProtocol.TelemetryBackends.Counter},
        lastUpdated = {2026, 9, 17},
        throttlingPercentage = v1,
    },
}