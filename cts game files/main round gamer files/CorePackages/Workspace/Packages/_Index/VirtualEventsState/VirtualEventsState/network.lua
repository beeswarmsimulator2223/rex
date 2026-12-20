-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VirtualEventsState.VirtualEventsState.network
-- Decompile time: 17.14 ms

local VirtualEventsState = script:FindFirstAncestor("VirtualEventsState")
local HttpRequest = require(VirtualEventsState.Parent.HttpRequest)
local RoduxNetworking = require(VirtualEventsState.Parent.RoduxNetworking)
local NetworkingVirtualEvents = require(VirtualEventsState.Parent.NetworkingVirtualEvents)
local NetworkingGames = require(VirtualEventsState.Parent.NetworkingGames)
local logger = require(VirtualEventsState.logger)
local v1 = game:DefineFastInt("VirtualEventsHttpRetryCount", 3)
local v2 = RoduxNetworking.config({
    keyPath = "VirtualEvents.networkStatus",
    networkImpl = HttpRequest.config({
        requestFunction = function(a1, a2, a3) -- Line: 12; upvalues: logger (val), HttpRequest (val)
            logger:debug("GET {}", a1)
            return HttpRequest.requestFunctions.RequestInternal(a1, a2, a3)
        end,
        postRequestFunction = function(a1, a2) -- Line: 21; upvalues: logger (val)
            logger:debug("{} {} {}", a1.StatusCode, a2.url, a1.Body)
        end,
        maxRetryCount = v1,
    }),
})

return {
    RoduxNetworking = v2,
    NetworkingVirtualEvents = NetworkingVirtualEvents.config({roduxNetworking = v2}),
    NetworkingGames = NetworkingGames.config({roduxNetworking = v2}),
}