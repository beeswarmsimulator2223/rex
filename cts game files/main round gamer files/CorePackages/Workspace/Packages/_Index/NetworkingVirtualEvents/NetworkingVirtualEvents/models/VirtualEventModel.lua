-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingVirtualEvents.NetworkingVirtualEvents.models.VirtualEventModel
-- Decompile time: 1.60 ms

local NetworkingVirtualEvents = script:FindFirstAncestor("NetworkingVirtualEvents")
require(NetworkingVirtualEvents.types)

return {
    mock = function(a1) -- Line: 7; types: a1: string
        local v1 = DateTime.now()
        return {
            title = "Event Name",
            description = "Event description goes here...",
            universeId = 3531439676,
            placeId = 123456789,
            eventStatus = "active",
            userRsvpStatus = "none",
            id = a1,
            host = {hostType = "user", hostId = 1, hostName = "Roblox", hasVerifiedBadge = true},
            eventTime = {
                startTime = v1,
                endTime = DateTime.fromUnixTimestamp(v1.UnixTimestamp + 86400),
                startUtc = v1:ToIsoDate(),
                endUtc = v1:ToIsoDate(),
            },
            createdTime = v1,
            updatedTime = v1,
        }
    end,
    fromResponse = function(a1) -- Line: 38
        local v1 = DateTime.fromIsoDate(a1.eventTime.startUtc)
        local v2 = DateTime.fromIsoDate(a1.eventTime.endUtc)
        local v3 = DateTime.fromIsoDate(a1.createdUtc)
        local v4 = DateTime.fromIsoDate(a1.updatedUtc)

        if v1 and v2 and v3 and v4 then
            return {
                id = a1.id,
                title = a1.title,
                description = a1.description,
                host = a1.host,
                eventTime = {
                    startTime = v1,
                    endTime = v2,
                    startUtc = a1.eventTime.startUtc,
                    endUtc = a1.eventTime.endUtc,
                },
                universeId = a1.universeId,
                placeId = a1.placeId,
                eventStatus = a1.eventStatus,
                createdTime = v3,
                updatedTime = v4,
                userRsvpStatus = a1.userRsvpStatus,
            }
        end

        return nil
    end,
}