-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Telemetry.Layers.ChatDialogTelemetryLayer
-- Decompile time: 0.46 ms

local Telemetry = script:FindFirstAncestor("AppChat").Telemetry
return require(Telemetry.createReactTelemetryLayer)(
    (require(Telemetry.Layers.AppTelemetryLayer)).Context,
    {}
)