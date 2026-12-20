-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Analytics.fireEventNotificationEnabled
-- Decompile time: 1.48 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local enums = (require(VirtualEvents.Parent.VirtualEventsState)).enums
local sendEventDeferred = require(script.Parent.sendEventDeferred)

return function(a1) -- Line: 13; upvalues: sendEventDeferred (val), enums (val); types: a1: table
    sendEventDeferred(enums.AnalyticsEvent.EventNotificationEnabled, a1)
end