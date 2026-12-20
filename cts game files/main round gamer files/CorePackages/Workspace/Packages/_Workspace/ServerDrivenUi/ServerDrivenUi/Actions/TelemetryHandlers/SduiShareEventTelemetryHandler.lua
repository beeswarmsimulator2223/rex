-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.TelemetryHandlers.SduiShareEventTelemetryHandler
-- Decompile time: 19.23 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local VirtualEvents = require(Parent.VirtualEvents)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue

return function(a1, a2, a3)
    -- Line: 16
    -- upvalues: getActionTelemetryFieldValue (val), SduiErrorType (val), VirtualEvents (val)
    local v1 = getActionTelemetryFieldValue(a1, a2, "eventId")

    if v1 == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = "ShareEventIconClicked",
                message = "Missing eventId for ShareEventIconClicked telemetry",
            },
            a3.appPage
        )
        return
    end

    local v2 = getActionTelemetryFieldValue(a1, a2, "universeId", "")
    local v3 = getActionTelemetryFieldValue(a1, a2, "channel", "eventDetailsPage")

    VirtualEvents.fireShareVirtualEventIconClicked({virtualEventId = tostring(v1), universeId = tostring(v2), channel = tostring(v3)})
end