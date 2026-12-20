-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Analytics.fireVirtualEventJoined
-- Decompile time: 1.04 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local enums = (require(VirtualEvents.Parent.VirtualEventsState)).enums
local sendEventDeferred = require(script.Parent.sendEventDeferred)

return function(a1) -- Line: 14; upvalues: sendEventDeferred (val), enums (val); types: a1: table
    sendEventDeferred(enums.AnalyticsEvent.VirtualEventJoined, a1)
end