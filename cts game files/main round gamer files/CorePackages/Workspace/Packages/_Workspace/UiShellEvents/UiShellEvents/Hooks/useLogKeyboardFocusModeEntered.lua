-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UiShellEvents.UiShellEvents.Hooks.useLogKeyboardFocusModeEntered
-- Decompile time: 2.27 ms

local Parent = script:FindFirstAncestor("UiShellEvents").Parent
local React = require(Parent.React)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local TelemetryService = game:GetService("TelemetryService")
local u17 = {
    eventName = "KeyboardFocusModeEnteredCounter",
    lastUpdated = "2026-06-22",
    description = "Counts # of sessions that use keyboard mode.",
    backends = {"RobloxTelemetryCounter"},
}
local u20 = {
    eventName = "KeyboardFocusModeEnteredEvent",
    throttlingPercentage = 10000,
    lastUpdated = "2026-06-22",
    description = "Tracks % of DAUs that use keyboard mode.",
    backends = {"EventIngest"},
}

return function()
    -- Line: 23
    -- upvalues: FocusNavigationUtils (val), React (val), TelemetryService (val), u20 (val), u17 (val)
    local u2 = FocusNavigationUtils.useLastInputMode()
    local u5 = FocusNavigationUtils.useLastInputMethod()
    local u9 = React.useRef(false)
    local v1 = {u2, u5}

    React.useEffect(
        function()
            -- Line: 28
            -- upvalues: u9 (val), u2 (val), u5 (val), TelemetryService (upval), u20 (upval), u17 (upval)
            if not u9.current and u2 == "Focus" and u5 == "Keyboard" then
                u9.current = true
                TelemetryService:LogEvent(
                    u20,
                    {
                        customFields = {},
                        standardizedFields = {
                            Enum.TelemetryStandardizedField.AddOsInfo,
                            Enum.TelemetryStandardizedField.AddSessionInfo,
                        },
                    }
                )

                TelemetryService:LogCounter(
                    u17,
                    {
                        customFields = {},
                        standardizedFields = {
                            Enum.TelemetryStandardizedField.AddOsInfo,
                            Enum.TelemetryStandardizedField.AddSessionInfo,
                        },
                    }
                )
            end
        end,
        v1
    )
end