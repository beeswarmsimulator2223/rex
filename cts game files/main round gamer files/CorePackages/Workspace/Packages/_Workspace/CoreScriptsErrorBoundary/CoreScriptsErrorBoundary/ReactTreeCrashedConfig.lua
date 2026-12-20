-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CoreScriptsErrorBoundary.CoreScriptsErrorBoundary.ReactTreeCrashedConfig
-- Decompile time: 0.48 ms

local Parent = script.Parent.Parent
return {
    eventName = "LuaCoreScriptsReactTreeCrashed",
    description = "Report a CoreScripts React tree being torn down by an uncaught error, tagged by surface",
    backends = {(require(Parent.LoggingProtocol)).TelemetryBackends.Counter},
    lastUpdated = {26, 10, 8},
}