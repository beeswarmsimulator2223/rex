-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.RedeemAuthenticationTicket
-- Decompile time: 0.89 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local HttpService = game:GetService("HttpService")
local Http = require(Parent.Http)
local SharedFlags = require(Parent.SharedFlags)
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)
local FFlagEnableLuaAccountSwitch = SharedFlags.FFlagEnableLuaAccountSwitch

return function(a1, a2)
    -- Line: 16
    -- upvalues: HttpService (val), FFlagEnableLuaAccountSwitch (val), AppStorageUtilities (val), Http (val)
    -- types: a1: function, a2: string
    local v1 = {retainCurrentSession = true, authenticationTicket = a2}
    v1.accountBlob = FFlagEnableLuaAccountSwitch and AppStorageUtilities.getAccountBlob() or nil

    return (a1(
        string.format("%sv1/authentication-ticket/redeem", Http.Url.AUTH_URL),
        "POST",
        {postBody = HttpService:JSONEncode(v1)}
    ))
end