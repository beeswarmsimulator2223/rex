-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Actions.TelemetryHandlers.SduiSocialUpsellButtonClickTelemetryHandler
-- Decompile time: 3.24 ms

local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local SocialUpsell = require(Parent.SocialUpsell)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue
local EventTypes = SocialLuaAnalytics.Analytics.Enums.EventTypes
local SocialUpsellAnalytics = SocialUpsell.Analytics.SocialUpsellAnalytics
local u23 = {"upsellEntrySurface", "upsellComponent", "upsellPurpose"}

return function(a1, a2, a3)
    -- Line: 19
    -- upvalues: u23 (val), getActionTelemetryFieldValue (val), SduiErrorType (val), SocialUpsellAnalytics (val)
    -- upvalues: EventTypes (val)
    local v1
    local v2 = {}
    local v3 = {}

    for i, j in u23 do
        v1 = getActionTelemetryFieldValue(a1, a2, j)
        v3[j] = v1

        if v1 == nil then
            table.insert(v2, j)
        end
    end

    if #v2 > 0 then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {
                name = "SocialUpsellButtonClickTelemetryHandler",
                message = ("Missing telemetry fields: %*"):format((table.concat(v2, ", "))),
            },
            a3.appPage
        )
    end

    SocialUpsellAnalytics.logUpsellEvent(
        EventTypes.SocialUpsellButtonClick,
        {
            upsellEntrySurface = v3.upsellEntrySurface,
            upsellComponent = v3.upsellComponent,
            upsellPurpose = v3.upsellPurpose,
            upsellStage = getActionTelemetryFieldValue(a1, a2, "upsellStage"),
            upsellImpressionId = getActionTelemetryFieldValue(a1, a2, "upsellImpressionId"),
            btn = getActionTelemetryFieldValue(a1, a2, "btn"),
            conversationId = getActionTelemetryFieldValue(a1, a2, "conversationId"),
            upsellEntryComponent = getActionTelemetryFieldValue(a1, a2, "upsellEntryComponent"),
        }
    )
end