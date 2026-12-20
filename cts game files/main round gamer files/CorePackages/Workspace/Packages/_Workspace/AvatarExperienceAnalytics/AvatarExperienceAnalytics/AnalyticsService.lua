-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.AnalyticsService
-- Decompile time: 7.91 ms

local EventIngestService = game:GetService("EventIngestService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local SessionService = game:GetService("SessionService")
local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local default = (require(Parent.LoggingProtocol)).default
local Analytics = require(Parent.Analytics)
local v1 = Analytics.Analytics.new(RbxAnalyticsService)
local getPlatformTarget = Analytics.getPlatformTarget
local u38 = game:DefineFastFlag("AXSendSessionForEvents", false)

return {
    Diag = v1.Diag,
    EventStream = {
        setRBXEventStream = function(a1, a2, a3, a4)
            -- Line: 18
            -- upvalues: EventIngestService (val), getPlatformTarget (val)
            -- types: a2: string, a3: string, a4: table?
            EventIngestService:SetRBXEventStream(
                getPlatformTarget(),
                a2,
                a3,
                a4 or {}
            )
        end,
        sendEventDeferred = function(a1, a2, a3, a4)
            -- Line: 23
            -- upvalues: EventIngestService (val), getPlatformTarget (val)
            -- types: a2: string, a3: string, a4: table?
            EventIngestService:SendEventDeferred(
                getPlatformTarget(),
                a2,
                a3,
                a4 or {}
            )
        end,
        sendEventImmediately = function(a1, a2, a3, a4)
            -- Line: 28
            -- upvalues: EventIngestService (val), getPlatformTarget (val)
            -- types: a2: string, a3: string, a4: table?
            EventIngestService:SendEventImmediately(
                getPlatformTarget(),
                a2,
                a3,
                a4 or {}
            )
        end,
        sendTelemetryEvent = function(a1, a2, a3, a4)
            -- Line: 33
            -- upvalues: default (val), u38 (val), SessionService (val)
            -- types: a2: string, a3: string, a4: table?
            default:logRobloxTelemetryEvent(
                {
                    throttlingPercentage = 10000,
                    eventName = a3,
                    backends = {default.TelemetryBackends.EventIngest},
                },
                {Enum.TelemetryStandardizedField.AddSessionInfo},
                a4,
                a2
            )

            if u38 then
                default:logRobloxTelemetryEvent(
                    {
                        eventName = "sessionIdDebugEvent",
                        throttlingPercentage = 10000,
                        backends = {default.TelemetryBackends.EventIngest},
                    },
                    {Enum.TelemetryStandardizedField.AddSessionInfo},
                    {testEventName = a3, sessionTagL2a = SessionService:GetSessionTag("level2a")},
                    a2
                )
            end
        end,
    },
}