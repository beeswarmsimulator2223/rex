-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AuthAnalytics.AuthAnalytics.Events.authFormInteraction
-- Decompile time: 1.18 ms

local Parent_2 = script.Parent.Parent
local checkAndSendEvent = require(Parent_2.Utils.checkAndSendEvent)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 4
    -- upvalues: checkAndSendEvent (val)
    -- types: a1: string, a2: string?, a3: string?, a4: string?, a6: string?
    local v1 = {}

    if a2 then
        v1.field = a2
    end

    if a3 then
        v1.state = a3
    end

    if a4 then
        v1.origin = a4
    end

    if a5 ~= nil then
        v1.entered = tostring(a5)
    end

    if a6 then
        v1.associatedText = a6
    end

    checkAndSendEvent(a1, "authFormInteraction", v1)
end