-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.TelemetryHandlers.SduiRequestRefundClickTelemetryHandler
-- Decompile time: 2.97 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local t = require(Parent.t)
local sendRequestRefundClickEvent = require(Parent.DiscoveryAnalytics).Events.sendRequestRefundClickEvent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue
local u27 = t.strictInterface({placeId = t.union(t.string, t.number), eventContext = t.string})

return function(a1, a2, a3)
    -- Line: 20
    -- upvalues: getActionTelemetryFieldValue (val), u27 (val), SduiErrorType (val), sendRequestRefundClickEvent (val)
    local v1 = getActionTelemetryFieldValue(a1, a2, "placeId")
    local v2 = getActionTelemetryFieldValue(a1, a2, "eventContext")
    local v3, v4 = u27({placeId = v1, eventContext = v2})

    if not v3 then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {name = "SduiRequestRefundClickTelemetryHandler", message = v4},
            a3.appPage
        )
    end

    sendRequestRefundClickEvent(
        {placeId = if not v1 then "" else tostring(v1)},
        if not v2 then "" else tostring(v2)
    )
end