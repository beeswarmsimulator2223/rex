-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Challenges.BiometricChallenge.Common.BiometricChallengeEvent
-- Decompile time: 0.95 ms

local Parent = (script:FindFirstAncestor("GenericChallenges")).Parent
return {
    eventName = "accountSecurityChallengeBiometricEvent",
    throttlingPercentage = 10000,
    description = "Tracks lifecycle events for the Biometric GCS challenge",
    links = "https://roblox.atlassian.net/wiki/x/rQR02",
    backends = {(require(Parent.LoggingProtocol)).TelemetryBackends.EventIngest},
    lastUpdated = {25, 9, 11},
}