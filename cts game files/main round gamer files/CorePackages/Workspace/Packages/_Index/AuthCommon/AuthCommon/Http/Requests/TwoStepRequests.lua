-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.TwoStepRequests
-- Decompile time: 2.19 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local HttpService = game:GetService("HttpService")
local Url = require(Parent.Http).Url
local ConsoleAuthRequestWrapper = require(Parent.Http).Utils.ConsoleAuthRequestWrapper
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)
local getAppFeaturePolicies = (require(Parent.UniversalAppPolicy)).getAppFeaturePolicies
local FFlagEnableLuaAccountSwitch = (require(Parent.SharedFlags)).FFlagEnableLuaAccountSwitch

return {
    configuration = function(a1, a2) -- Line: 24; upvalues: Url (val); types: a2: number
        return a1(string.format("%sv1/users/%d/configuration", Url.TWOSTEPVERIFICATION_URL, a2), "GET")
    end,
    resend = function(a1, a2, a3) -- Line: 30; upvalues: Url (val), HttpService (val)
        return a1(
            string.format("%sv1/twostepverification/resend", Url.AUTH_URL),
            "POST",
            {
                maxRetryCount = 0,
                postBody = HttpService:JSONEncode({actionType = "Login", username = a2, ticket = a3}),
            }
        )
    end,
    verify = function(a1, a2, a3, a4, a5) -- Line: 41; upvalues: Url (val), HttpService (val)
        return a1(
            string.format("%sv1/twostepverification/verify", Url.AUTH_URL),
            "POST",
            {
                maxRetryCount = 0,
                postBody = HttpService:JSONEncode({
                    actionType = "Login",
                    username = a2,
                    ticket = a3,
                    code = a4,
                    rememberDevice = a5,
                }),
            }
        )
    end,
    login = function(a1, a2, a3, a4, a5)
        -- Line: 54
        -- upvalues: Url (val), getAppFeaturePolicies (val), HttpService (val), FFlagEnableLuaAccountSwitch (val)
        -- upvalues: AppStorageUtilities (val), ConsoleAuthRequestWrapper (val)
        local v1 = string.format("%sv3/users/%s/two-step-verification/login", Url.AUTH_URL, a2)
        local v2 = getAppFeaturePolicies()
        local v3 = {challengeId = a3, verificationToken = a4, rememberDevice = a5}
        v3.accountBlob = FFlagEnableLuaAccountSwitch and AppStorageUtilities.getAccountBlob() or nil
        v3.accountLinkParameters = if not v2.getLinkingPlatform() then
            nil
        else
            {LinkingPlatform = v2.getLinkingPlatform()}
        local v4 = HttpService:JSONEncode(v3)

        if v2.getUseSingleSignOn() and v2.getLinkedAuthEndpointsEnabled() then
            return ConsoleAuthRequestWrapper(
                a1,
                v1,
                "POST",
                {maxRetryCount = 0, postBody = v4}
            )
        end

        return a1(
            v1,
            "POST",
            {maxRetryCount = 0, postBody = v4}
        )
    end,
}