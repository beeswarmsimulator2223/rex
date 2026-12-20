-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Actions.TelemetryHandlers.SduiSocialProofTextClickTelemetryHandler
-- Decompile time: 1.60 ms

local SocialServerDrivenUi = script:FindFirstAncestor("SocialServerDrivenUi")
local Parent = SocialServerDrivenUi.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiErrorType = SduiCoreSystem.SduiErrors.SduiErrorType
local getActionTelemetryFieldValue = SduiCoreSystem.getActionTelemetryFieldValue
local FFlagSduiSocialProofTextAnalytics = require(SocialServerDrivenUi.Flags.FFlagSduiSocialProofTextAnalytics)
local buildSocialProofTextEventParams = require(SocialServerDrivenUi.Analytics.SocialProofText.buildSocialProofTextEventParams)
local sendSocialProofTextClickedEvent = require(SocialServerDrivenUi.Analytics.SocialProofText.sendSocialProofTextClickedEvent)

return function(a1, a2, a3)
    -- Line: 25
    -- upvalues: FFlagSduiSocialProofTextAnalytics (val), buildSocialProofTextEventParams (val)
    -- upvalues: getActionTelemetryFieldValue (val), SduiErrorType (val), sendSocialProofTextClickedEvent (val)
    if not FFlagSduiSocialProofTextAnalytics then
        return
    end

    local v1 = buildSocialProofTextEventParams({
        universeId = getActionTelemetryFieldValue(a1, a2, "universeId"),
        placeId = getActionTelemetryFieldValue(a1, a2, "placeId"),
        totalConnections = getActionTelemetryFieldValue(a1, a2, "totalConnections"),
        users = a1 and a1.actionParams and a1.actionParams.userIds,
        avatarMax = getActionTelemetryFieldValue(a1, a2, "avatarMax"),
        page = a3.appPage,
    })

    if v1 == nil then
        a3.dependencies.logger.reportError(
            SduiErrorType.InvalidActionParams,
            {message = "SocialProofTextClick telemetry missing `universeId`"},
            a3.appPage
        )
        return
    end

    sendSocialProofTextClickedEvent(v1)
end