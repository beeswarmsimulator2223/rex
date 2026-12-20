-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PeekView.PeekView.analytics.peekViewDismissedEvent
-- Decompile time: 1.33 ms

local Parent = script:FindFirstAncestor("PeekView").Parent
local t = require(Parent.t)
local mutedError = require(Parent.Loggers).mutedError
local u32 = t.union(
    t.strictInterface({page = t.string, dismissMethod = t.string}),
    (t.strictInterface({
        page = t.string,
        dismissMethod = t.string,
        locale = t.optional(t.string),
        universeId = t.string,
        source = t.string,
        index = t.number,
    }))
)

return {
    dismissMethodEnum = {topBarTap = "topBarTap", scrimTap = "scrimTap", swipe = "swipe", handleTap = "handleTap"},
    logEvent = function(a1, a2, a3) -- Line: 31; upvalues: u32 (val), mutedError (val); types: a2: string
        local v1, v2 = u32(a3)

        if not v1 then
            mutedError(v2)
        end

        a1:sendEventDeferred(a2, "uiPeekViewDismissed", a3)
    end,
}