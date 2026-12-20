-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NetworkingVirtualEvents.NetworkingVirtualEvents.config
-- Decompile time: 1.46 ms

local NetworkingVirtualEvents = script:FindFirstAncestor("NetworkingVirtualEvents")
local createCreateVirtualEvent = require(NetworkingVirtualEvents.requests.createCreateVirtualEvent)
local createUpdateVirtualEvent = require(NetworkingVirtualEvents.requests.createUpdateVirtualEvent)
local createDeleteVirtualEvent = require(NetworkingVirtualEvents.requests.createDeleteVirtualEvent)
local createGetVirtualEvent = require(NetworkingVirtualEvents.requests.createGetVirtualEvent)
local createGetMyVirtualEvents = require(NetworkingVirtualEvents.requests.createGetMyVirtualEvents)
local createGetActiveVirtualEvents = require(NetworkingVirtualEvents.requests.createGetActiveVirtualEvents)
local createGetVirtualEventRsvps = require(NetworkingVirtualEvents.requests.createGetVirtualEventRsvps)
local createUpdateMyRsvpStatus = require(NetworkingVirtualEvents.requests.createUpdateMyRsvpStatus)
local createGetVirtualEventRsvpCounts = require(NetworkingVirtualEvents.requests.createGetVirtualEventRsvpCounts)

require(NetworkingVirtualEvents.types)

return function(a1)
    -- Line: 14
    -- upvalues: createCreateVirtualEvent (val), createUpdateVirtualEvent (val), createDeleteVirtualEvent (val)
    -- upvalues: createGetVirtualEvent (val), createGetMyVirtualEvents (val), createGetActiveVirtualEvents (val)
    -- upvalues: createGetVirtualEventRsvps (val), createUpdateMyRsvpStatus (val), createGetVirtualEventRsvpCounts (val)
    -- upvalues: NetworkingVirtualEvents (val)
    local roduxNetworking = a1.roduxNetworking
    return {
        CreateVirtualEvent = createCreateVirtualEvent(roduxNetworking),
        UpdateVirtualEvent = createUpdateVirtualEvent(roduxNetworking),
        DeleteVirtualEvent = createDeleteVirtualEvent(roduxNetworking),
        GetVirtualEvent = createGetVirtualEvent(roduxNetworking),
        GetMyVirtualEvents = createGetMyVirtualEvents(roduxNetworking),
        GetActiveVirtualEvents = createGetActiveVirtualEvents(roduxNetworking),
        GetVirtualEventRsvps = createGetVirtualEventRsvps(roduxNetworking),
        UpdateMyRsvpStatus = createUpdateMyRsvpStatus(roduxNetworking),
        GetVirtualEventRsvpCounts = createGetVirtualEventRsvpCounts(roduxNetworking),
        VirtualEventModel = require(NetworkingVirtualEvents.models.VirtualEventModel),
        createMockVirtualEventResponse = require(NetworkingVirtualEvents.createMockVirtualEventResponse),
    }
end