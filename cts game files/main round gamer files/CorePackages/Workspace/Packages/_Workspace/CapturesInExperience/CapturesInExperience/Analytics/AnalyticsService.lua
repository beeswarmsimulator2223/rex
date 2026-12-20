-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Analytics.AnalyticsService
-- Decompile time: 2.08 ms

local Parent = script.Parent.Parent.Parent
local EventIngestService = game:GetService("EventIngestService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Analytics = require(Parent.Analytics)
local LoggingProtocol = require(Parent.LoggingProtocol)
local v1 = Analytics.Analytics.new(RbxAnalyticsService)
local getPlatformTarget = Analytics.getPlatformTarget

return {
    Diag = v1.Diag,
    EventStream = {
        setRBXEventStream = function(a1, a2, a3, a4)
            -- Line: 15
            -- upvalues: EventIngestService (val), getPlatformTarget (val)
            -- types: a2: string, a3: string, a4: table?
            EventIngestService:SetRBXEventStream(
                getPlatformTarget(),
                a2,
                a3,
                a4 or {}
            )
        end,
    },
    Telemetry = LoggingProtocol.default,
}