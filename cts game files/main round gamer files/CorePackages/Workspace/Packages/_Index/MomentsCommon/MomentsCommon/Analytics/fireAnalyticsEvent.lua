-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Analytics.fireAnalyticsEvent
-- Decompile time: 2.23 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local Cryo = require(Parent.Cryo)
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)

require(MomentsCommon.Analytics.EventNames)
require(MomentsCommon.Analytics.Types)

local telemetryEmitter = require(MomentsCommon.Analytics.telemetryEmitter)
local FunnelEventActionList = require(MomentsCommon.Analytics.FunnelEventActionList)
local SessionManager = require(MomentsCommon.Analytics.SessionManager)
local fireFunnelAnalyticsEvent = require(MomentsCommon.Analytics.fireFunnelAnalyticsEvent)
local GetFFlagMomentsCreationSaveDraft = require(MomentsCommon.Flags.GetFFlagMomentsCreationSaveDraft)
local u57 = SocialLuaAnalytics.Telemetry.new({
    name = "MomentsAnalyticsEvent",
    description = "Moments analytics events ported from moments-repo. The wire eventName is taken from the per-emission `eventName` field via `overrideName`; one config covers all moments EventNames values.",
    lastUpdated = {2026, 5, 28},
    eventStreamCtx = SocialLuaAnalytics.Analytics.Enums.Contexts.Moments,
    backendsList = {
        {
            type = "EventIngest",
            standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
            overrideName = function(a1) -- Line: 64; types: a1: table
                return a1.eventName
            end,
            format = function(a1, a2) -- Line: 67; upvalues: Cryo (val); types: a1: table, a2: table
                return Cryo.Dictionary.join(
                    a1.additionalInfo or {},
                    {client_event_timestamp_ms = DateTime.now().UnixTimestampMillis}
                )
            end,
        },
    },
})

return function(a1, a2)
    -- Line: 76
    -- upvalues: telemetryEmitter (val), u57 (val), FunnelEventActionList (val), GetFFlagMomentsCreationSaveDraft (val)
    -- upvalues: SessionManager (val), fireFunnelAnalyticsEvent (val)
    local v1 = {eventName = a1, additionalInfo = a2}
    telemetryEmitter.emit(u57, v1)

    local v2 = FunnelEventActionList[a1]

    if v2 ~= nil then
        local v3
        v1 = nil
        local v4 = nil

        for i, j in v2, v1, v4 do
            if not GetFFlagMomentsCreationSaveDraft()
                or not j.onlyIfSessionOpen
                or SessionManager.getSessionId(j.funnelType) ~= nil then
                v3 = SessionManager.getSessionId(j.funnelType)
                    or SessionManager.startSession(j.funnelType)

                if j.endSession then
                    SessionManager.endSession(j.funnelType)
                end

                if j.stepKey ~= nil then
                    fireFunnelAnalyticsEvent(j.funnelType, j.stepKey, v3)
                end
            end
        end
    end
end