-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AuthAnalytics.AuthAnalytics.Events.pioneerAgeRestrictedLinkOutFailed
-- Decompile time: 0.77 ms

local Parent_2 = script.Parent.Parent
local checkAndSendEvent = require(Parent_2.Utils.checkAndSendEvent)

return function(a1, a2) -- Line: 4; upvalues: checkAndSendEvent (val); types: a1: string, a2: string
    checkAndSendEvent(
        a1,
        "pioneerAgeRestrictedLinkOutFailed",
        {source = a2}
    )
end