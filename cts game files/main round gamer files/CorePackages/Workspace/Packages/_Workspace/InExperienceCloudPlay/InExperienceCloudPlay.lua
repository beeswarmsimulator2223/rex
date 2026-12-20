-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceCloudPlay.InExperienceCloudPlay
-- Decompile time: 0.77 ms

local CloudPlayTelemetry = require(script.CloudPlayTelemetry)
local UnsuccessfulJoin = require(script.UnsuccessfulJoin)
local showUnsupportedFeatureSnackbar = require(script.showUnsupportedFeatureSnackbar)

return {
    markUnsuccessfulJoin = UnsuccessfulJoin.markUnsuccessfulJoin,
    consumeUnsuccessfulJoin = UnsuccessfulJoin.consumeUnsuccessfulJoin,
    mountCloudPlayUIOverlay = require(script.mountCloudPlayUIOverlay),
    getCloudClientService = require(script.getCloudClientService),
    showUnsupportedFeatureSnackbar = showUnsupportedFeatureSnackbar,
    CloudPlayTelemetry = CloudPlayTelemetry,
    ["jest.config"] = script["jest.config"],
}