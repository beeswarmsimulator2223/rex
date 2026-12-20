-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Challenges.Denied.DeniedChallengeEvent
-- Decompile time: 0.48 ms

local Parent = (script:FindFirstAncestor("GenericChallenges")).Parent
return {
    eventName = "accountSecurityChallengeDeniedEvent",
    throttlingPercentage = 10000,
    description = "Tracks lifecycle events for the native Denied GCS challenge",
    backends = {(require(Parent.LoggingProtocol)).TelemetryBackends.EventIngest},
    lastUpdated = {26, 11, 4},
}