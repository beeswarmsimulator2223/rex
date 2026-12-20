-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AuthAnalytics.AuthAnalytics.Events.authPageload
-- Decompile time: 2.07 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Logging = require(Parent.AppCommonLib).Logging
local checkAndSendEvent = require(Parent_2.Utils.checkAndSendEvent)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 6
    -- upvalues: Logging (val), checkAndSendEvent (val)
    -- types: a1: string, a2: string?, a3: boolean?, a4: string?, a5: string?, a6: string?
    local v1 = {}

    if a2 then
        if type(a2) ~= "string" then
            Logging.warn("Failure logging authPageLoad: Expected state to be a string but got " .. type(a2))
            return
        end

        v1.state = a2
    end

    if a3 ~= nil then
        if type(a3) ~= "boolean" then
            Logging.warn("Failure logging authPageLoad: Expected isAltAttempt to be a boolean but got " .. type(a3))
            return
        end

        v1.is_alt_attempt = a3
    end

    if a4 then
        if type(a4) ~= "string" then
            Logging.warn("Failure logging authPageLoad: Expected origin to be a string but got " .. type(a4))
            return
        end

        v1.origin = a4
    end

    if a5 ~= nil then
        if type(a5) ~= "string" then
            Logging.warn("Failure logging authPageLoad: Expected field to be a string but got " .. type(a5))
        end

        v1.field = tostring(a5)
    end

    if a6 ~= nil then
        if type(a6) ~= "string" then
            Logging.warn("Failure logging authPageLoad: Expected associatedText to be a string but got " .. type(a6))
        end

        v1.associatedText = tostring(a6)
    end

    checkAndSendEvent(a1, "authPageload", v1)
end