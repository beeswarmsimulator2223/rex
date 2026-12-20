-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.mocks.createMockVirtualEvent
-- Decompile time: 1.42 ms

local GraphQLServer = script:FindFirstAncestor("GraphQLServer")
require(GraphQLServer.graphql.generatedTypes)

return function(a1) -- Line: 5; types: a1: string
    local v1 = DateTime.now()
    local v2 = DateTime.fromUnixTimestamp(v1.UnixTimestamp + 86400)

    return {
        title = "Event Name",
        description = "Event description goes here...",
        universeId = "3531439676",
        eventStatus = "active",
        userRsvpStatus = "none",
        id = a1,
        host = {hostType = "user", hostId = "1", hostName = "Roblox", hasVerifiedBadge = true},
        eventTime = {startUtc = v1:ToIsoDate(), endUtc = v2:ToIsoDate(), startTime = v1, endTime = v2},
        createdTime = v1,
        updatedTime = v1,
        eventCategories = {{category = "challenge", rank = 0}, {category = "newContent", rank = 1}},
        experienceDetails = {id = "3531439676", name = "Experience Name", playing = 50000},
        rsvpCounters = {going = 2500, notGoing = 0, none = 0, maybeGoing = 0},
        rsvps = {
            {userId = "957765952", rsvpStatus = "going"},
            {userId = "35392", rsvpStatus = "going"},
            {userId = "4416634", rsvpStatus = "going"},
            {userId = "1893522417", rsvpStatus = "going"},
            {userId = "1343930", rsvpStatus = "going"},
            {userId = "29819622", rsvpStatus = "notGoing"},
            {userId = "1668748746", rsvpStatus = "notGoing"},
            {userId = "308199922", rsvpStatus = "notGoing"},
        },
    }
end