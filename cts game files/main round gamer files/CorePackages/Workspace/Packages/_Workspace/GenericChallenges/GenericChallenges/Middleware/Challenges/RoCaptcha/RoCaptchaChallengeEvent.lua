-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Challenges.RoCaptcha.RoCaptchaChallengeEvent
-- Decompile time: 0.69 ms

local Parent = (script:FindFirstAncestor("GenericChallenges")).Parent
return {
    eventName = "accountSecurityChallengeRoCaptchaEvent",
    throttlingPercentage = 10000,
    description = "Tracks lifecycle events for the RoCaptcha GCS challenge",
    links = "https://docs.google.com/document/d/10lZvtSW6yN8uhNzo6628hYpHi_61YeHrGxjaqWum6Ko",
    backends = {(require(Parent.LoggingProtocol)).TelemetryBackends.EventIngest},
    lastUpdated = {26, 10, 27},
}