-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DiscoveryAnalytics.DiscoveryAnalytics.Events.unlockPlayIntent
-- Decompile time: 1.32 ms

local Parent = script:FindFirstAncestor("DiscoveryAnalytics").Parent
local t = require(Parent.t)
local flaggedMutedError = require(Parent.Loggers).flaggedMutedError
local u23 = t.strictInterface({
    universeId = t.string,
    upsellName = t.string,
    playabilityStatus = t.optional(t.string),
    pageName = t.optional(t.string),
})

return function(a1, a2) -- Line: 14; upvalues: u23 (val), flaggedMutedError (val)
    local v1, v2 = u23(a2)

    if not v1 then
        flaggedMutedError("UnlockPlayIntentEventInterface", v2)
    end

    a1:sendEventDeferred("PlayButton", "unlockPlayIntent", a2)
end