-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.TelemetryHandlers.SduiLeavingRobloxTelemetryHandler
-- Decompile time: 3.93 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local sendOpenLeavingRobloxModalEvent = require(Parent.DiscoveryAnalytics).Events.sendOpenLeavingRobloxModalEvent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue
local u17 = {"assignmentId", "assignmentType", "socialLinkType", "socialLinkDisplayType"}

return function(a1, a2, a3)
    -- Line: 17
    -- upvalues: u17 (val), getActionTelemetryFieldValue (val), SduiErrorType (val)
    -- upvalues: sendOpenLeavingRobloxModalEvent (val)
    local v1 = {}

    for i, j in u17 do
        if getActionTelemetryFieldValue(a1, a2, j) == nil then
            table.insert(v1, j)
        end
    end

    if #v1 > 0 then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = "LeavingRobloxTelemetryHandler",
                message = ("Missing telemetry fields: %*"):format((table.concat(v1, ", "))),
            },
            a3.appPage
        )
    end

    sendOpenLeavingRobloxModalEvent({
        assignment_id = tonumber((getActionTelemetryFieldValue(a1, a2, "assignmentId", 0))) or 0,
        assignment_type = getActionTelemetryFieldValue(a1, a2, "assignmentType", ""),
        social_link_type = getActionTelemetryFieldValue(a1, a2, "socialLinkType", ""),
        social_link_display_type = getActionTelemetryFieldValue(a1, a2, "socialLinkDisplayType", ""),
    })
end