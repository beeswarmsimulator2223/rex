-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Telemetry.Layers.ChatConversationTelemetryLayer
-- Decompile time: 0.45 ms

local Telemetry = script:FindFirstAncestor("AppChat").Telemetry
return (require(Telemetry.createReactTelemetryLayer)(
    (require(Telemetry.Layers.AppTelemetryLayer)).Context,
    {}
))