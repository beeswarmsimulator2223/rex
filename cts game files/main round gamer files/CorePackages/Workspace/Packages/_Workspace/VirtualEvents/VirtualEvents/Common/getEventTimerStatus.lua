-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Common.getEventTimerStatus
-- Decompile time: 2.70 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
require(VirtualEvents.Parent.GraphQLServer)
require(VirtualEvents.Parent.VirtualEventsState)

local getVirtualEventDates = require(VirtualEvents.Common.getVirtualEventDates)

return function(a1, a2) -- Line: 11; upvalues: getVirtualEventDates (val); types: a2: userdata
    local v1 = getVirtualEventDates(a1)
    local v2 = v1.startDate.UnixTimestamp - a2.UnixTimestamp
    local v3 = v1.endDate.UnixTimestamp - a2.UnixTimestamp

    if not (v1.startDate.UnixTimestamp <= a2.UnixTimestamp) then
        if v2 > 0 and v2 <= 14400 then
            return "UpcomingImminent"
        end

        return "Upcoming"
    end

    if not (a2.UnixTimestamp < v1.endDate.UnixTimestamp) then
        return "Elapsed"
    end

    if v3 <= 14400 then
        return "ElapsedImminent"
    end

    return "Ongoing"
end