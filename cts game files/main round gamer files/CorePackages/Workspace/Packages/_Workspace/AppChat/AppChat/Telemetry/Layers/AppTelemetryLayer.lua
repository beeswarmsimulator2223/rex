-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Telemetry.Layers.AppTelemetryLayer
-- Decompile time: 0.80 ms

local AppChat = script:FindFirstAncestor("AppChat")
return require(AppChat.Telemetry.createReactTelemetryLayer)(
    (require(AppChat.Parent.React)).createContext(function() -- Line: 21
        return {}
    end),
    {
        context = "platformChat",
        locale = "unknown",
        entryPoint = "unknown",
        userId = "unknown",
        placement = (require(AppChat.Contexts.ChatPlacementContext)).Enum.Unknown,
    }
)