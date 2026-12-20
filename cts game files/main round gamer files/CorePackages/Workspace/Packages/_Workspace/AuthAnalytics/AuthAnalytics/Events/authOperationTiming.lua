-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AuthAnalytics.AuthAnalytics.Events.authOperationTiming
-- Decompile time: 2.99 ms

local AuthAnalytics = script:FindFirstAncestor("AuthAnalytics")
local checkAndSendEvent = require(AuthAnalytics.Utils.checkAndSendEvent)

return function(a1, a2, a3) -- Line: 4; upvalues: checkAndSendEvent (val); types: a1: string, a2: number, a3: string
    checkAndSendEvent(
        a1,
        "authOperationTiming",
        {elapsedTime = a2, state = a3}
    )
end