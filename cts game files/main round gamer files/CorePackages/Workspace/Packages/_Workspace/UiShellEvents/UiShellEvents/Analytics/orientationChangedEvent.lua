-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UiShellEvents.UiShellEvents.Analytics.orientationChangedEvent
-- Decompile time: 2.11 ms

local UiShellEvents = script:FindFirstAncestor("UiShellEvents")
local Parent = UiShellEvents.Parent
local Logger = require(UiShellEvents.Logger)
local t = require(Parent.t)

require(Parent.RobloxAppEnums)

local u20 = game:DefineFastFlag("OrientationUseTelemetryService", false)
local TelemetryService = if not u20 then nil else game:GetService("TelemetryService")
local u54 = t.strictInterface({
    deviceOrientation = t.string,
    experienceOrientation = t.optional(t.string),
    page = t.optional(t.string),
    viewportX = t.number,
    viewportY = t.number,
    universeId = t.optional(t.string),
    l2a_session_id = t.optional(t.string),
    l2b_session_id = t.optional(t.string),
    l2a_session_tag = t.optional(t.string),
    l2b_session_tag = t.optional(t.string),
})

game:DefineFastInt("UiShellOrientationChangedThrottleHundredthsPercent", 10000)

local u61 = {
    eventName = "uiShellOrientationChanged",
    description = "Fired when device or app orientation changes on mobile.",
    links = "",
    backends = {"EventIngest"},
}
u61.throttlingPercentage = game:GetFastInt("UiShellOrientationChangedThrottleHundredthsPercent")
u61.lastUpdated = {2026, 5, 6}

return function(a1, a2, a3)
    -- Line: 50
    -- upvalues: u54 (val), Logger (val), u20 (val), TelemetryService (val), u61 (val)
    -- types: a2: string, a3: table
    local v1, v2 = u54(a3)

    if not v1 then
        Logger:error(v2)
    end

    if u20 and TelemetryService then
        TelemetryService:LogEvent(
            u61,
            {
                eventContext = a2,
                customFields = a3,
                standardizedFields = {
                    Enum.TelemetryStandardizedField.AddSessionInfo,
                    Enum.TelemetryStandardizedField.AddOsInfo,
                },
            }
        )
        return
    end

    a1:sendEventDeferred(a2, "uiShellOrientationChanged", a3)
end