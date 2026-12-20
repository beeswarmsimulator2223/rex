-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Analytics.AnalyticsService
-- Decompile time: 0.88 ms

local Parent = (script:FindFirstAncestor("ProfileQRCode")).Parent
local EventIngestService = game:GetService("EventIngestService")
local v1 = require(Parent.Analytics).Analytics.new(game:GetService("RbxAnalyticsService"))

return {
    EventStream = {
        setRBXEventStream = require(script.Parent.setupSetRbxEventStream)(EventIngestService),
    },
    Diag = v1.Diag,
}