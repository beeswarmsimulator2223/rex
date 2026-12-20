-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AuthAnalytics.AuthAnalytics.Events.pioneerAgeRestrictedBlocked
-- Decompile time: 0.83 ms

local Parent_2 = script.Parent.Parent
local checkAndSendEvent = require(Parent_2.Utils.checkAndSendEvent)

return function(a1, a2, a3)
    -- Line: 6
    -- upvalues: checkAndSendEvent (val)
    -- types: a1: string, a2: string, a3: string?
    checkAndSendEvent(
        a1,
        "pioneerAgeRestrictedBlocked",
        {source = a2, playabilityStatus = a3}
    )
end