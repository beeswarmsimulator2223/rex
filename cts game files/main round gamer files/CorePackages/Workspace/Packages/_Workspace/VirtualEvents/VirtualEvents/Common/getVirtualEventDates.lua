-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Common.getVirtualEventDates
-- Decompile time: 6.70 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
require(VirtualEvents.Parent.GraphQLServer)

return function(a1) -- Line: 10
    local v1 = if not a1.eventTime then
        nil
    else
        if not a1.eventTime.startUtc then
            nil
        else
            DateTime.fromIsoDate(a1.eventTime.startUtc)
    local v2 = if not a1.eventTime then
        nil
    else
        if not a1.eventTime.endUtc then
            nil
        else
            DateTime.fromIsoDate(a1.eventTime.endUtc)

    return {startDate = v1 or DateTime.now(), endDate = v2 or DateTime.now()}
end