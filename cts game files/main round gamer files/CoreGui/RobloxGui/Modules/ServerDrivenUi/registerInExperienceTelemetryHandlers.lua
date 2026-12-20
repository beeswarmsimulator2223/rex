-- Script path: game:GetService("CoreGui").RobloxGui.Modules.ServerDrivenUi.registerInExperienceTelemetryHandlers
-- Decompile time: 0.40 ms

local CorePackages = game:GetService("CorePackages")
return function() -- Line: 3; upvalues: CorePackages (val)
    local ServerDrivenUi = require(CorePackages.Workspace.Packages.ServerDrivenUi)
    ServerDrivenUi.registerDiscoveryImpressions()
    ServerDrivenUi.registerDiscoveryActionTelemetryHandlers()
end