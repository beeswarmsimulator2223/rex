-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Telemetry.reportEngineGcsChallenge
-- Decompile time: 1.05 ms

local Parent = (script:FindFirstAncestor("PurchasePrompt")).Parent
local LoggingProtocol = require(Parent.LoggingProtocol)
local u9 = {
    eventName = "PurchasePromptEngineGcsChallenge",
    description = "Counts GCS challenges that the engine returns from PerformPurchase and PerformPurchaseV2, by outcome. Shown: the purchase prompt renders the challenge. Solved: the user completed it and the purchase is retried with the solution. ChallengedAgain: the retry returned another challenge, which fails the purchase. Cancelled: the user closed the challenge. Failed: the challenge failed to load or reported an error.",
    links = "https://roblox.atlassian.net/browse/CLI-227166",
}
u9.backends = {LoggingProtocol.TelemetryBackends.Counter}
u9.lastUpdated = {2026, 12, 8}

return function(a1, a2) -- Line: 16; upvalues: LoggingProtocol (val), u9 (val); types: a1: string, a2: string?
    LoggingProtocol.default:logRobloxTelemetryCounter(
        u9,
        1,
        {outcome = a1, challengeType = a2 or ""}
    )
end