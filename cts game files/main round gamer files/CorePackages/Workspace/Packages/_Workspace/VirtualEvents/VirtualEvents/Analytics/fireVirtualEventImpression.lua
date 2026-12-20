-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Analytics.fireVirtualEventImpression
-- Decompile time: 0.90 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local enums = (require(VirtualEvents.Parent.VirtualEventsState)).enums
local sendEventDeferred = require(script.Parent.sendEventDeferred)

return function(a1) -- Line: 13; upvalues: sendEventDeferred (val), enums (val); types: a1: table
    sendEventDeferred(enums.AnalyticsEvent.VirtualEventImpression, a1)
end