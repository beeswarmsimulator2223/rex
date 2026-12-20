-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppShortcutBar.AppShortcutBar.Telemetry.logUnifyShortcutBarExposureLogged
-- Decompile time: 1.05 ms

local Parent = (script:FindFirstAncestor("AppShortcutBar")).Parent
local TelemetryService = (require(Parent.MockableProxyServices)).TelemetryService
local u10 = {
    eventName = "UnifyShortcutBarExposureLoggedEvent",
    throttlingPercentage = 10000,
    links = "proto-schemas: production/eventstream/console/unify_shortcut_bar_exposure_logged.proto",
    description = "Once per session, right before the shortcut bar calls LogFlagLinkedUserLayerExposure. Sent to ingest_proto.unify_shortcut_bar_exposure_logged.",
    backends = {"EventIngest"},
    lastUpdated = {26, 11, 11},
}

return function(a1) -- Line: 16; upvalues: TelemetryService (val), u10 (val); types: a1: boolean
    TelemetryService:LogEvent(
        u10,
        {customFields = {sticky_bar_enabled = a1}}
    )
end