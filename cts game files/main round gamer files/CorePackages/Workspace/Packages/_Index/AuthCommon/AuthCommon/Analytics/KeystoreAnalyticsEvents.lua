-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Analytics.KeystoreAnalyticsEvents
-- Decompile time: 1.11 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local dependencies = require(AuthCommon.dependencies)
local KeystoreEventConstants = require(script.Parent.KeystoreEventConstants)
local u23 = dependencies.Analytics.AnalyticsReporters.EventIngest.new((game:GetService("EventIngestService")))

return {
    sendPageLoadEvent = function(a1, a2) -- Line: 8; upvalues: u23 (val), KeystoreEventConstants (val); types: a1: string, a2: string?
        u23:sendEventDeferred(
            KeystoreEventConstants.ctx.keystoreLogin,
            KeystoreEventConstants.eventNames.pageLoad,
            {origin = a1, state = a2 or ""}
        )
    end,
}