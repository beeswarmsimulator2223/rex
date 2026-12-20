-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AuthAnalytics.AuthAnalytics.Events.authModalShown
-- Decompile time: 1.58 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Logging = require(Parent.AppCommonLib).Logging
local checkAndSendEvent = require(Parent_2.Utils.checkAndSendEvent)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 6
    -- upvalues: Logging (val), checkAndSendEvent (val)
    -- types: a1: string, a2: string?, a3: string?, a4: string?, a5: string?, a6: string?
    local v1 = {}

    if a2 then
        v1.state = a2
    end

    if a3 then
        v1.field = a3
    end

    if a4 then
        v1.origin = a4
    end

    if a5 then
        v1.associatedText = a5
    end

    if a6 ~= nil then
        if type(a6) ~= "string" then
            Logging.warn("Failure logging authModalShown: Expected errorCode to be a string but got " .. type(a6))
        end

        v1.errorCode = tostring(a6)
    end

    checkAndSendEvent(a1, "authModalShown", v1)
end