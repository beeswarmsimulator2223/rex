-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AuthAnalytics.AuthAnalytics.Events.authMsgShown
-- Decompile time: 2.48 ms

local Parent = script.Parent.Parent
local checkAndSendEvent = require(Parent.Utils.checkAndSendEvent)
local FFlagLuaAppSsoLinkCandidate = require(Parent.Flags.FFlagLuaAppSsoLinkCandidate)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 5
    -- upvalues: FFlagLuaAppSsoLinkCandidate (val), checkAndSendEvent (val)
    -- types: a1: string, a2: string, a3: string, a4: string?, a5: string?, a6: string?
    local v1 = {}

    if a2 then
        v1.state = a2
    end

    if a3 then
        v1.field = a3
    end

    if a4 then
        v1.errorCode = a4
    end

    if a5 then
        v1.associatedText = a5
    end

    if FFlagLuaAppSsoLinkCandidate and a6 then
        v1.origin = a6
    end

    checkAndSendEvent(a1, "authMsgShown", v1)
end