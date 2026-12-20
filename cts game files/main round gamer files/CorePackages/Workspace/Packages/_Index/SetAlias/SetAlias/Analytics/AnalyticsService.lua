-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SetAlias.SetAlias.Analytics.AnalyticsService
-- Decompile time: 1.20 ms

local Parent_2 = script.Parent.Parent
local dependencies = require(Parent_2.dependencies)
local EventIngestService = game:GetService("EventIngestService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Analytics = dependencies.Analytics
local v1 = Analytics.Analytics.new(RbxAnalyticsService)
local getPlatformTarget = Analytics.getPlatformTarget

return {
    Diag = v1.Diag,
    EventStream = {
        setRBXEventStream = function(a1, a2, a3, a4)
            -- Line: 13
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
}