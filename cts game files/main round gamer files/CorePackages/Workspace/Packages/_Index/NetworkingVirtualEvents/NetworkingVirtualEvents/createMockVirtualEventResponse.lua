-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingVirtualEvents.NetworkingVirtualEvents.createMockVirtualEventResponse
-- Decompile time: 0.72 ms

local NetworkingVirtualEvents = script:FindFirstAncestor("NetworkingVirtualEvents")
require(NetworkingVirtualEvents.types)

return function(a1) -- Line: 5; types: a1: string
    return {
        title = "Event Title",
        description = "Event description...",
        universeId = 1,
        placeId = 123456789,
        eventStatus = "active",
        userRsvpStatus = "none",
        id = a1,
        host = {hostType = "user", hostId = 1, hostName = "Roblox", hasVerifiedBadge = false},
        eventTime = {
            startUtc = DateTime.fromLocalTime(2022, 1, 1):ToIsoDate(),
            endUtc = DateTime.fromLocalTime(2022, 1, 7):ToIsoDate(),
        },
        createdUtc = DateTime.fromLocalTime(2022, 1, 1):ToIsoDate(),
        updatedUtc = DateTime.fromLocalTime(2022, 1, 1):ToIsoDate(),
    }
end