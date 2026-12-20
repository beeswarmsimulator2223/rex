-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.NotificationsCommon.NotificationsCommon.analytics.sendEventDeferred
-- Decompile time: 1.91 ms

local EventIngestService = game:GetService("EventIngestService")
local Parent_3 = script.Parent.Parent.Parent
local getPlatformTarget = (require(Parent_3.Analytics)).getPlatformTarget

return function(a1, a2, a3)
    -- Line: 5
    -- upvalues: EventIngestService (val), getPlatformTarget (val)
    -- types: a1: string, a2: string, a3: table?
    local v1 = if not a3 then {} else a3
    EventIngestService:SendEventDeferred(getPlatformTarget(), a1, a2, v1)
end