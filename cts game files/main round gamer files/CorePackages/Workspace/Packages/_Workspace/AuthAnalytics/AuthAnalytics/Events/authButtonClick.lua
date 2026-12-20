-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AuthAnalytics.AuthAnalytics.Events.authButtonClick
-- Decompile time: 2.27 ms

local Parent_2 = script.Parent.Parent
local checkAndSendEvent = require(Parent_2.Utils.checkAndSendEvent)

return function(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 4
    -- upvalues: checkAndSendEvent (val)
    -- types: a1: string, a2: string, a3: string?, a4: string?, a5: boolean?, a6: string?, a7: string?, a8: string?
    local v1 = {}

    if a2 then
        v1.btn = a2
    end

    if a3 then
        v1.state = a3
    end

    if a4 then
        v1.url = a4
    end

    if a5 ~= nil then
        v1.is_alt_attempt = a5
    end

    if a6 then
        v1.origin = a6
    end

    if a7 then
        v1.ctype = a7
    end

    if a8 then
        v1.associatedText = a8
    end

    checkAndSendEvent(a1, "authButtonClick", v1)
end