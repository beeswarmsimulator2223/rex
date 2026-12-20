-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Telemetry.SplitPaneTelemetry
-- Decompile time: 4.09 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local TelemetryService = require(Parent.MockableProxyServices).TelemetryService
local LoggingProtocol = require(Parent.LoggingProtocol)

require(Parent.AppSplitView)

local v1 = {Launch = 1, Toggle = 2, ViewportChanged = 3}
local u19 = {
    eventName = "splitPaneViewChange",
    description = "Resolved split pane visibility at user-session launch, explicit control activation, or viewport change.",
}
u19.backends = {LoggingProtocol.TelemetryBackends.EventIngest}
u19.throttlingPercentage = game:DefineFastInt("SplitPaneViewChangeTelemetryThrottleHundredthsPercent", 1)
u19.lastUpdated = {2026, 10, 12}
local u33 = {
    eventName = "appLaunchViewport",
    description = "Initial resolved user-session viewport in design-space pixels.",
}
u33.backends = {LoggingProtocol.TelemetryBackends.EventIngest}
u33.throttlingPercentage = game:DefineFastInt("AppLaunchViewportTelemetryThrottleHundredthsPercent", 10)
u33.lastUpdated = {2026, 10, 12}
local u47 = {
    eventName = "SplitPane_StateChanged",
    description = "Resolved pane mode at user-session launch and changes from toggles or viewport changes.",
}
u47.backends = {LoggingProtocol.TelemetryBackends.Counter}
u47.lastUpdated = {2026, 10, 12}
local u55 = {
    eventName = "SplitPane_PaneControlPressed",
    description = "Activations of the support host Back, Expand/Restore, and Close controls.",
}
u55.backends = {LoggingProtocol.TelemetryBackends.Counter}
u55.lastUpdated = {2026, 10, 12}
local u63 = {
    eventName = "SplitPane_SupportRouteOpened",
    description = "Root support pane transitions from zero routes to one or more, including remounts and fallback returns.",
}
u63.backends = {LoggingProtocol.TelemetryBackends.Counter}
u63.lastUpdated = {2026, 10, 12}
local u71 = {
    [v1.Launch] = "launch",
    [v1.Toggle] = "toggle",
    [v1.ViewportChanged] = "viewport_changed",
}

local function getIsViewportReady(a1) -- Line: 73; types: a1: table
    local v1 = tonumber(a1.userId)
    local v2 = false

    if v1 ~= nil then
        v2 = false

        if v1 > 0 then
            v2 = a1.viewportSize ~= nil
        end
    end

    return v2
end

return {
    View = {Shown = 1, Hidden = 2},
    Action = v1,
    Control = {Back = "back", Expand = "expand", Close = "close"},
    getTelemetryStateFromMode = function(a1) -- Line: 57
        return a1 or "inactive"
    end,
    logStateChanged = function(a1, a2) -- Line: 61; upvalues: TelemetryService (val), u47 (val), u71 (val); types: a2: number
        TelemetryService:LogCounter(
            u47,
            {customFields = {to_state = a1, cause = u71[a2]}},
            1
        )
    end,
    logPaneControlPressed = function(a1) -- Line: 65; upvalues: TelemetryService (val), u55 (val); types: a1: string
        TelemetryService:LogCounter(
            u55,
            {customFields = {control = a1}},
            1
        )
    end,
    logSupportRouteOpened = function() -- Line: 69; upvalues: TelemetryService (val), u63 (val)
        TelemetryService:LogCounter(
            u63,
            {},
            1
        )
    end,
    logSplitPaneViewChange = function(a1, a2) -- Line: 78; upvalues: TelemetryService (val), u19 (val); types: a1: table, a2: number
        local v1 = tonumber(a1.userId)
        local v2 = false

        if v1 ~= nil then
            v2 = false

            if v1 > 0 then
                v2 = a1.viewportSize ~= nil
            end
        end

        if not v2 then
            return false
        end

        local viewportSize = a1.viewportSize
        TelemetryService:LogEvent(
            u19,
            {
                customFields = {
                    view = a1.view,
                    action = a2,
                    viewport_width = viewportSize.X,
                    viewport_height = viewportSize.Y,
                },
            }
        )

        return true
    end,
    logAppLaunchViewport = function(a1) -- Line: 94; upvalues: TelemetryService (val), u33 (val); types: a1: table
        local v1 = tonumber(a1.userId)
        local v2 = false

        if v1 ~= nil then
            v2 = false

            if v1 > 0 then
                v2 = a1.viewportSize ~= nil
            end
        end

        if not v2 then
            return false
        end

        local viewportSize = a1.viewportSize
        TelemetryService:LogEvent(
            u33,
            {
                customFields = {
                    viewport_width = viewportSize.X,
                    viewport_height = viewportSize.Y,
                    is_landscape = a1.isLandscape,
                },
            }
        )

        return true
    end,
}