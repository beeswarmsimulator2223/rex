-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Telemetry.Layers.ChatDetailsTelemetryLayer
-- Decompile time: 0.59 ms

local Telemetry = script:FindFirstAncestor("AppChat").Telemetry
return (require(Telemetry.createReactTelemetryLayer)(
    (require(Telemetry.Layers.ChatConversationTelemetryLayer)).Context,
    {}
))