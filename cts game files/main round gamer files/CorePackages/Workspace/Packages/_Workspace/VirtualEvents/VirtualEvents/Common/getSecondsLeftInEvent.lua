-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Common.getSecondsLeftInEvent
-- Decompile time: 1.10 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
require(VirtualEvents.Parent.GraphQLServer)

local getVirtualEventDates = require(VirtualEvents.Common.getVirtualEventDates)

return function(a1, a2) -- Line: 6; upvalues: getVirtualEventDates (val); types: a2: userdata
    local v1 = getVirtualEventDates(a1)

    if a2.UnixTimestamp < v1.startDate.UnixTimestamp then
        return (1 / 0)
    end

    if v1.endDate.UnixTimestamp < a2.UnixTimestamp then
        return 0
    end

    return v1.endDate.UnixTimestamp - v1.startDate.UnixTimestamp
        - (a2.UnixTimestamp - v1.startDate.UnixTimestamp)
end