-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Analytics.fireFunnelAnalyticsEvent
-- Decompile time: 1.72 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local Cryo = require(Parent.Cryo)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local FunnelEventNames = require(MomentsCommon.Analytics.FunnelEventNames)

require(MomentsCommon.Analytics.Types)

local telemetryEmitter = require(MomentsCommon.Analytics.telemetryEmitter)
local u40 = SocialLuaAnalytics.Telemetry.new({
    name = "MomentsFunnelStep",
    description = "Moments funnel-step events ported from moments-repo. funnelName/funnelSessionId/stepNumber/stepName plus any customFields are emitted as top-level EventIngest columns so downstream funnel reconstruction continues to work.",
    lastUpdated = {2026, 5, 28},
    eventStreamCtx = SocialLuaAnalytics.Analytics.Enums.Contexts.Moments,
    backendsList = {
        {
            type = "EventIngest",
            standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
            format = function(self, a2) -- Line: 61; upvalues: Cryo (val); types: self: table, a2: table
                return Cryo.Dictionary.join(
                    self.customFields or {},
                    {
                        funnelName = self.funnelName,
                        funnelSessionId = self.funnelSessionId,
                        stepNumber = self.stepNumber,
                        stepName = self.stepName,
                    }
                )
            end,
        },
    },
})

return function(a1, a2, a3, a4)
    -- Line: 79
    -- upvalues: FunnelEventNames (val), telemetryEmitter (val), u40 (val)
    -- types: a3: string
    local v1 = FunnelEventNames.FunnelSteps[a1]

    if not v1 then
        warn((("[Moments] Unknown funnel type: %*"):format(a1)))
        return
    end

    local v2 = v1[a2]

    if not v2 then
        warn((("[Moments] Unknown funnel step '%*' for funnel '%*'"):format(a2, a1)))
        return
    end

    telemetryEmitter.emit(
        u40,
        {
            funnelName = a1,
            funnelSessionId = a3,
            stepNumber = v2.stepNumber,
            stepName = v2.stepName,
            customFields = a4,
        }
    )
end