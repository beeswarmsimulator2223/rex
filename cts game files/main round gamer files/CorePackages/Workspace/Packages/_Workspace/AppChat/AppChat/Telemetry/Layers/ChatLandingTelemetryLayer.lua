-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Telemetry.Layers.ChatLandingTelemetryLayer
-- Decompile time: 0.47 ms

local Telemetry = script:FindFirstAncestor("AppChat").Telemetry
return require(Telemetry.createReactTelemetryLayer)(
    (require(Telemetry.Layers.AppTelemetryLayer)).Context,
    {}
)