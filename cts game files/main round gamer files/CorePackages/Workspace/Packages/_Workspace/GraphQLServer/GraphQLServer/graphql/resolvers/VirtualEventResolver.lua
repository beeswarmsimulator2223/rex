-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.resolvers.VirtualEventResolver
-- Decompile time: 3.04 ms

local GraphQLServer = script:FindFirstAncestor("GraphQLServer")
local VirtualEventConnector = require(GraphQLServer.graphql.connectors.VirtualEventConnector)
local findVirtualEventById = VirtualEventConnector.findVirtualEventById
local findVirtualEventsByUniverseId = VirtualEventConnector.findVirtualEventsByUniverseId
local findRsvpCountersByVirtualEventId = VirtualEventConnector.findRsvpCountersByVirtualEventId
local findRsvpsByVirtualEventId = VirtualEventConnector.findRsvpsByVirtualEventId
local updateRsvpStatus = VirtualEventConnector.updateRsvpStatus
local neverShowNotificationModalAgain = VirtualEventConnector.neverShowNotificationModalAgain
local enablePushNotifications = VirtualEventConnector.enablePushNotifications
local ExperienceConnector = require(GraphQLServer.graphql.connectors.ExperienceConnector)
local findExperienceDetailsByUniverseId = ExperienceConnector.findExperienceDetailsByUniverseId
local findExperienceMediaByUniverseId = ExperienceConnector.findExperienceMediaByUniverseId

require(GraphQLServer.graphql.generatedTypes)

return {
    VirtualEventMutations = {
        neverShowNotificationModalAgain = function(a1, a2, a3) -- Line: 19; upvalues: neverShowNotificationModalAgain (val)
            return neverShowNotificationModalAgain(a3.fetchImpl)
        end,
        enablePushNotifications = function(a1, a2, a3) -- Line: 22; upvalues: enablePushNotifications (val)
            return enablePushNotifications(a3.fetchImpl)
        end,
    },
    VirtualEvent = {
        experienceDetails = function(a1, a2, a3) -- Line: 27; upvalues: findExperienceDetailsByUniverseId (val)
            return findExperienceDetailsByUniverseId(tostring(a1.universeId), a3.fetchImpl)
        end,
        media = function(a1, a2, a3) -- Line: 30; upvalues: findExperienceMediaByUniverseId (val)
            return findExperienceMediaByUniverseId(tostring(a1.universeId), a3.fetchImpl)
        end,
        rsvpCounters = function(a1, a2, a3) -- Line: 33; upvalues: findRsvpCountersByVirtualEventId (val)
            return findRsvpCountersByVirtualEventId(a1.id, a3.fetchImpl)
        end,
        rsvps = function(a1, a2, a3) -- Line: 36; upvalues: findRsvpsByVirtualEventId (val)
            return findRsvpsByVirtualEventId(a1.id, a3.fetchImpl)
        end,
    },
    Mutation = {
        virtualEvents = function() -- Line: 41
            return {}
        end,
        virtualEventRsvp = function(a1, a2, a3) -- Line: 44; upvalues: updateRsvpStatus (val)
            return updateRsvpStatus(a2.id, a2.rsvpStatus, a3.fetchImpl)
        end,
    },
    Query = {
        virtualEvent = function(a1, a2, a3) -- Line: 49; upvalues: findVirtualEventById (val)
            return findVirtualEventById(a2.id, a3.fetchImpl)
        end,
        virtualEventsByUniverseId = function(a1, a2, a3) -- Line: 52; upvalues: findVirtualEventsByUniverseId (val)
            return findVirtualEventsByUniverseId(a2.universeId, a2.options, a3.fetchImpl)
        end,
    },
}