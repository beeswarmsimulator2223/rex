-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Impressions.SduiSocialProofTextImpressionsHandler
-- Decompile time: 2.08 ms

local SocialServerDrivenUi = script:FindFirstAncestor("SocialServerDrivenUi")
local Parent = SocialServerDrivenUi.Parent
local SduiErrors = (require(Parent.SduiCoreSystem)).SduiErrors

require(Parent.UnifiedLogging)

local FFlagSduiSocialProofTextAnalytics = require(SocialServerDrivenUi.Flags.FFlagSduiSocialProofTextAnalytics)
local buildSocialProofTextEventParams = require(SocialServerDrivenUi.Analytics.SocialProofText.buildSocialProofTextEventParams)
local sendSocialProofTextImpressionEvent = require(SocialServerDrivenUi.Analytics.SocialProofText.sendSocialProofTextImpressionEvent)

return function(a1, a2, a3, a4, a5)
    -- Line: 37
    -- upvalues: FFlagSduiSocialProofTextAnalytics (val), buildSocialProofTextEventParams (val)
    -- upvalues: sendSocialProofTextImpressionEvent (val), SduiErrors (val)
    -- types: a2: table, a3: table, a5: number?
    local v1, v2

    if not FFlagSduiSocialProofTextAnalytics then
        return
    end

    local v3 = nil
    local v4 = nil
    local v5, v6 = a3, a1

    for i, j in a2, v3, v4 do
        v1 = v5[j] or nil
        v2 = if not v1 then
            nil
        else
            buildSocialProofTextEventParams({
                universeId = v1.universeId,
                placeId = v1.placeId,
                totalConnections = v1.totalConnections,
                users = v1.connectionPlayedUsers,
                avatarMax = v1.avatarMax,
                page = v6.appPage,
            })

        if not v2 then
            v6.dependencies.logger.reportError(
                SduiErrors.SduiErrorType.FailedToLogSocialProofTextImpressions,
                {
                    name = "SduiSocialProofTextImpressionsHandler",
                    message = ("Missing universeId for impression index %*"):format(j),
                },
                v6.appPage
            )
        else
            sendSocialProofTextImpressionEvent(v2)
        end
    end
end