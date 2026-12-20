-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Common.sortEventsByStartDate
-- Decompile time: 2.97 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
require(VirtualEvents.Parent.GraphQLServer)

return function(a1) -- Line: 7; types: a1: table
    local v1 = table.clone(a1)
    table.sort(
        v1,
        function(a1, a2) -- Line: 9
            if a1.eventTime
                and a1.eventTime.startUtc
                and a2.eventTime
                and a2.eventTime.startUtc then
                local v1 = DateTime.fromIsoDate(a1.eventTime.startUtc) or DateTime.now()
                local v2 = DateTime.fromIsoDate(a2.eventTime.startUtc) or DateTime.now()

                return v1.UnixTimestamp < v2.UnixTimestamp
            end

            return true
        end
    )

    return v1
end