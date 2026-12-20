-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.BuyRobuxRouting.BuyRobuxRouting
-- Decompile time: 0.26 ms

local Destination = require(script.Destination)
return {
    fallbackWebUrl = Destination.fallbackWebUrl,
    resolveDestination = Destination.resolveDestination,
    logExposure = Destination.logExposure,
    resolveAndLogDestination = Destination.resolveAndLogDestination,
    logBuyRobuxRoutingCallsite = require(script.logBuyRobuxRoutingCallsite),
    ["jest.config"] = script["jest.config"],
}