-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Analytics.sendEventDeferred
-- Decompile time: 1.85 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local EventIngestService = game:GetService("EventIngestService")
local HttpService = game:GetService("HttpService")
local getPlatformTarget = require(VirtualEvents.Parent.Analytics).getPlatformTarget
local logger = require(VirtualEvents.logger)

return function(a1, a2)
    -- Line: 9
    -- upvalues: logger (val), HttpService (val), EventIngestService (val), getPlatformTarget (val)
    -- types: a1: string, a2: table
    logger:debug((string.format("Fired %q with payload %s", a1, (HttpService:JSONEncode(a2)))))
    EventIngestService:SendEventDeferred(getPlatformTarget(), "virtualEvents", a1, a2)
end