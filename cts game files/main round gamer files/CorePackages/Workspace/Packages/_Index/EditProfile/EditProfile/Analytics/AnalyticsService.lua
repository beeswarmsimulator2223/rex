-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Analytics.AnalyticsService
-- Decompile time: 0.81 ms

local Parent = (script:FindFirstAncestor("EditProfile")).Parent
local EventIngestService = game:GetService("EventIngestService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Analytics = require(Parent.Analytics)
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