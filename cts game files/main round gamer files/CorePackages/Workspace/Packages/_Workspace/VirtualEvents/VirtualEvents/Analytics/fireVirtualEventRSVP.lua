-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Analytics.fireVirtualEventRSVP
-- Decompile time: 1.66 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local enums = (require(VirtualEvents.Parent.VirtualEventsState)).enums

require(VirtualEvents.Parent.VirtualEventsState)

local sendEventDeferred = require(script.Parent.sendEventDeferred)

return function(a1) -- Line: 16; upvalues: sendEventDeferred (val), enums (val); types: a1: table
    sendEventDeferred(enums.AnalyticsEvent.VirtualEventRSVP, a1)
end