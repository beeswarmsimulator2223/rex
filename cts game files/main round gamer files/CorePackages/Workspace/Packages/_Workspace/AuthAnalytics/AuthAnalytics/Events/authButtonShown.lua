-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AuthAnalytics.AuthAnalytics.Events.authButtonShown
-- Decompile time: 0.98 ms

local Parent_2 = script.Parent.Parent
local checkAndSendEvent = require(Parent_2.Utils.checkAndSendEvent)

return function(a1, a2, a3, a4)
    -- Line: 4
    -- upvalues: checkAndSendEvent (val)
    -- types: a1: string, a2: string, a3: string?, a4: string?
    local v1 = {btn = a2}

    if a3 then
        v1.state = a3
    end

    if a4 then
        v1.origin = a4
    end

    checkAndSendEvent(a1, "authButtonShown", v1)
end