-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AuthAnalytics.AuthAnalytics.Events.authClientError
-- Decompile time: 1.21 ms

local Parent_2 = script.Parent.Parent
local checkAndSendEvent = require(Parent_2.Utils.checkAndSendEvent)
local u12 = game:DefineFastFlag("ClientErrorAdditionalArgs", false)

return function(a1, a2, a3, a4)
    -- Line: 5
    -- upvalues: u12 (val), checkAndSendEvent (val)
    -- types: a1: string, a2: string, a3: string?, a4: string?
    local v1 = {}

    if a2 then
        v1.state = a2
    end

    if u12 and a3 then
        v1.url = a3
    end

    if u12 and a4 then
        v1.origin = a4
    end

    checkAndSendEvent(a1, "authClientError", v1)
end