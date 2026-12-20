-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.TelemetryHandlers.SduiOpenSocialLinkProfileTelemetryHandler
-- Decompile time: 4.05 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local sendSocialLinkClickEvent = require(Parent.DiscoveryAnalytics).Events.sendSocialLinkClickEvent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue
local u17 = {"profileId", "profileType", "socialLinkType", "socialLinkUrl", "socialLinkDisplayType"}

return function(a1, a2, a3)
    -- Line: 17
    -- upvalues: u17 (val), getActionTelemetryFieldValue (val), SduiErrorType (val), sendSocialLinkClickEvent (val)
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
                name = "SocialLinkClickTelemetryHandler",
                message = ("Missing telemetry fields: %*"):format((table.concat(v1, ", "))),
            },
            a3.appPage
        )
    end

    sendSocialLinkClickEvent({
        assignment_id = tonumber((getActionTelemetryFieldValue(a1, a2, "profileId", 0))) or 0,
        assignment_type = getActionTelemetryFieldValue(a1, a2, "profileType", ""),
        social_link_type = getActionTelemetryFieldValue(a1, a2, "socialLinkType", ""),
        social_link_url = getActionTelemetryFieldValue(a1, a2, "socialLinkUrl", ""),
        social_link_display_type = getActionTelemetryFieldValue(a1, a2, "socialLinkDisplayType", ""),
    })
end