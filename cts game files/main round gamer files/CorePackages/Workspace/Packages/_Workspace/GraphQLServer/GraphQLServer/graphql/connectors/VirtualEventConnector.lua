-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.graphql.connectors.VirtualEventConnector
-- Decompile time: 13.42 ms

local GraphQLServer = script:FindFirstAncestor("GraphQLServer")
local HttpService = game:GetService("HttpService")

require(GraphQLServer.Parent.LuauPolyfill)
require(GraphQLServer.graphql.generatedTypes)

local Promise = require(GraphQLServer.Parent.Promise)
local GraphQLError = require(GraphQLServer.Parent.GraphQL).GraphQLError
local Fetch = require(GraphQLServer.Parent.Fetch)
local fetch = Fetch.fetch
local Response = Fetch.Response
local UrlBuilder = require(GraphQLServer.Parent.UrlBuilder).UrlBuilder
local v1 = {}
local u41 = UrlBuilder.fromString("apis:virtual-events/v1/virtual-events/{id}")
local u44 = UrlBuilder.fromString("apis:virtual-events/v1/virtual-events/{id}/rsvps")
local u47 = UrlBuilder.fromString("apis:virtual-events/v1/virtual-events/{id}/rsvps/counters")
local u50 = UrlBuilder.fromString("apis:virtual-events/v1/universes/{id}/virtual-events?cursor={cursor}&limit={limit}&fromUtc={fromUtc}")
local u53 = UrlBuilder.fromString("apis:virtual-events/v1/notifications/modal-history")
local u56 = UrlBuilder.fromString("apis:virtual-events/v1/notifications/preferences")

function v1.findVirtualEventById(a1, a2)
    -- Line: 34
    -- upvalues: fetch (val), Promise (val), u41 (val), Response (val), GraphQLError (val)
    -- types: a1: string
    local u3 = if not a2 then fetch else a2
    return Promise.new(function(a1_2, a2)
        -- Line: 37
        -- upvalues: u41 (upval), a1 (val), u3 (val), Response (upval), GraphQLError (upval)
        local v1 = (u3(
            u41({id = a1}),
            {method = "GET"}
        )):catch(function() -- Line: 40; upvalues: Response (upval)
            return Response.error()
        end):expect()

        if not v1.ok then
            a2(GraphQLError.new(string.format("Failed to find VirtualEvent matching id: %s.", a1)))
            return
        end

        local v2 = v1:json():catch(function() -- Line: 52
            return nil
        end):expect()

        if not v2 then
            a2(GraphQLError.new(string.format("Failed to decode HTTP response as JSON for VirtualEvent matching id: %s.", a1)))
            return
        end

        a1_2(v2)
    end)
end

function v1.findVirtualEventsByUniverseId(a1, a2, a3)
    -- Line: 75
    -- upvalues: fetch (val), Promise (val), u50 (val), Response (val), GraphQLError (val)
    -- types: a1: number
    local u4 = if not a3 then fetch else a3
    return Promise.new(function(a1_2, a2_2)
        -- Line: 82
        -- upvalues: u50 (upval), a1 (val), a2 (val), u4 (val), Response (upval), GraphQLError (upval)
        local v1 = u50
        local v2 = {id = a1}
        v2.cursor = if not a2 then "" else if not a2.cursor then "" else a2.cursor
        v2.limit = if not a2 then 25 else if not a2.limit then 25 else a2.limit
        v2.fromUtc = if not a2 then "" else if not a2.fromUtc then "" else a2.fromUtc
        v1 = v1(v2)
        v2 = (u4(
            v1,
            {method = "GET"}
        )):catch(function() -- Line: 91; upvalues: Response (upval)
            return Response.error()
        end):expect()

        if not v2.ok then
            a2_2(GraphQLError.new(string.format("Failed to find experience matching universeId: %i", a1)))
            return
        end

        local v3 = v2:json():catch(function() -- Line: 103
            return nil
        end):expect()

        if not v3 then
            a2_2(GraphQLError.new(string.format("Failed to decode HTTP response as JSON for experience matching universeId: %i", a1)))
            return
        end

        a1_2({cursor = v3.nextPageCursor, virtualEvents = v3.data})
    end)
end

function v1.findRsvpsByVirtualEventId(a1, a2)
    -- Line: 131
    -- upvalues: fetch (val), Promise (val), u44 (val), Response (val), GraphQLError (val)
    -- types: a1: string
    local u3 = if not a2 then fetch else a2
    return Promise.new(function(a1_2, a2)
        -- Line: 134
        -- upvalues: u44 (upval), a1 (val), u3 (val), Response (upval), GraphQLError (upval)
        local v1 = (u3(
            u44({id = a1}),
            {method = "GET"}
        )):catch(function() -- Line: 137; upvalues: Response (upval)
            return Response.error()
        end):expect()

        if not v1.ok then
            a2(GraphQLError.new(string.format("Failed to find RSVPs matching VirtualEvent id: %s.", a1)))
            return
        end

        local v2 = v1:json():catch(function() -- Line: 150
            return nil
        end):expect()

        if not v2 then
            a2(GraphQLError.new(string.format("Failed to decode HTTP response as JSON for RSVPs matching VirtualEvent id: %s.", a1)))
            return
        end

        a1_2(v2.data)
    end)
end

function v1.findRsvpCountersByVirtualEventId(a1, a2)
    -- Line: 173
    -- upvalues: fetch (val), Promise (val), u47 (val), Response (val), GraphQLError (val)
    -- types: a1: string
    local u3 = if not a2 then fetch else a2
    return Promise.new(function(a1_2, a2)
        -- Line: 176
        -- upvalues: u47 (upval), a1 (val), u3 (val), Response (upval), GraphQLError (upval)
        local v1 = (u3(
            u47({id = a1}),
            {method = "GET"}
        )):catch(function() -- Line: 179; upvalues: Response (upval)
            return Response.error()
        end):expect()

        if not v1.ok then
            a2(GraphQLError.new(string.format("Failed to find RSVP counters matching VirtualEvent id: %s.", a1)))
            return
        end

        local v2 = v1:json():catch(function() -- Line: 194
            return nil
        end):expect()

        if not v2 then
            a2(GraphQLError.new(string.format("Failed to decode HTTP response as JSON for RSVP counters matching VirtualEvent id: %s.", a1)))
            return
        end

        a1_2(v2.counters)
    end)
end

function v1.updateRsvpStatus(a1, a2, a3)
    -- Line: 217
    -- upvalues: fetch (val), Promise (val), u44 (val), HttpService (val), Response (val), GraphQLError (val)
    -- types: a1: string
    local u4 = if not a3 then fetch else a3
    return Promise.new(function(a1_2, a2_2)
        -- Line: 224
        -- upvalues: u44 (upval), a1 (val), u4 (val), HttpService (upval), a2 (val), Response (upval)
        -- upvalues: GraphQLError (upval)
        local v1 = (u4(
            u44({id = a1}),
            {
                method = "POST",
                body = HttpService:JSONEncode({rsvpStatus = a2}),
                headers = {["Content-Type"] = "application/json", Accept = "application/json"},
            }
        )):catch(function() -- Line: 236; upvalues: Response (upval)
            return Response.error()
        end):expect()

        if not v1.ok then
            a2_2(GraphQLError.new(string.format("Failed to set RSVP status matching VirtualEvent id: %s.", a1)))
            return
        end

        local v2 = v1:json():catch(function() -- Line: 251
            return nil
        end):expect()

        if not v2 then
            a2_2(GraphQLError.new(string.format("Failed to decode HTTP response as JSON for RSVP status matching VirtualEvent id: %s.", a1)))
            return
        end

        a1_2({
            shouldSeeNotificationsUpsellModal = v2.shouldSeeNotificationsUpsellModal,
            virtualEvent = {id = a1, userRsvpStatus = v2.rsvpStatus},
        })
    end)
end

function v1.neverShowNotificationModalAgain(a1)
    -- Line: 282
    -- upvalues: fetch (val), Promise (val), u53 (val), Response (val), GraphQLError (val)
    local u2 = if not a1 then fetch else a1
    return Promise.new(function(a1, a2)
        -- Line: 285
        -- upvalues: u53 (upval), u2 (val), Response (upval), GraphQLError (upval)
        if not (u2(
            u53(),
            {method = "POST"}
        )):catch(function() -- Line: 290; upvalues: Response (upval)
            return Response.error()
        end):expect().ok then
            a2(GraphQLError.new("Failed to update modal history"))
            return
        end

        a1(true)
    end)
end

function v1.enablePushNotifications(a1)
    -- Line: 306
    -- upvalues: fetch (val), Promise (val), u56 (val), HttpService (val), Response (val), GraphQLError (val)
    local u2 = if not a1 then fetch else a1
    return Promise.new(function(a1, a2)
        -- Line: 309
        -- upvalues: u56 (upval), u2 (val), HttpService (upval), Response (upval), GraphQLError (upval)
        if not (u2(
            u56(),
            {
                method = "POST",
                body = HttpService:JSONEncode({isEnabled = true}),
                headers = {["Content-Type"] = "application/json", Accept = "application/json"},
            }
        )):catch(function() -- Line: 322; upvalues: Response (upval)
            return Response.error()
        end):expect().ok then
            a2(GraphQLError.new("Failed to update notification preferences"))
            return
        end

        a1(true)
    end)
end

return v1