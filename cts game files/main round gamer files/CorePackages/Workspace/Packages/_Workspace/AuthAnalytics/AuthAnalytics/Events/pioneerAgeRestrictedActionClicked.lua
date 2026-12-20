-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AuthAnalytics.AuthAnalytics.Events.pioneerAgeRestrictedActionClicked
-- Decompile time: 1.13 ms

local Parent_2 = script.Parent.Parent
local checkAndSendEvent = require(Parent_2.Utils.checkAndSendEvent)

return function(a1, a2, a3) -- Line: 4; upvalues: checkAndSendEvent (val); types: a1: string, a2: string, a3: string
    checkAndSendEvent(
        a1,
        "pioneerAgeRestrictedActionClicked",
        {source = a2, action = a3}
    )
end