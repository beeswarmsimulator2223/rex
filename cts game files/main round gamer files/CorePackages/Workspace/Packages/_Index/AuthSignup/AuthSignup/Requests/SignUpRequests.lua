-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Requests.SignUpRequests
-- Decompile time: 5.73 ms

local AuthSignup = script:FindFirstAncestor("AuthSignup")
local Parent = AuthSignup.Parent
local HttpService = game:GetService("HttpService")
local Promise = require(Parent.Promise)

require(Parent.Http)

local Url = require(Parent.Http).Url
local AuthCommon = require(Parent.AuthCommon)
local getSingleSignOnUrls = AuthCommon.Utils.getSingleSignOnUrls
local AppStorageUtilities = AuthCommon.Utils.AppStorageUtilities
local ConsoleAuthRequestWrapper = require(Parent.Http).Utils.ConsoleAuthRequestWrapper
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableLuaAccountSwitch = SharedFlags.FFlagEnableLuaAccountSwitch
local FFlagEnableKoreaKISACompliance = SharedFlags.FFlagEnableKoreaKISACompliance
local GetFFlagEnableAuditForSinglePageSignUp = SharedFlags.GetFFlagEnableAuditForSinglePageSignUp
local GetFFlagEnableAuditForSso = SharedFlags.GetFFlagEnableAuditForSso
local SignUpV2ErrorCodes = require(AuthSignup.Enums.SignUpV2ErrorCodes)
local t = require(Parent.t)
local v1 = {
    signUp = function(a1, a2, a3, a4, a5, a6)
        -- Line: 40
        -- upvalues: Url (val), HttpService (val), FFlagEnableLuaAccountSwitch (val), AppStorageUtilities (val)
        assert(type(a2) == "string", "invalid username has been passed into SignUpRequests.signUp")
        assert(type(a3) == "string", "invalid password has been passed into SignUpRequests.signUp")
        assert(type(a4) == "string", "invalid birthdate has been passed into SignUpRequests.signUp")
        assert(tonumber(a5) and type(a5) == "string", "invalid bundleId has been passed into SignUpRequests.signUp")

        local v1 = string.format("%sv3/signup", Url.AUTH_URL)
        local v2 = {username = a2, password = a3, birthdate = a4, bundleId = a5}
        v2.captchaId = a6 and a6.captchaId or nil
        v2.captchaToken = a6 and a6.captchaToken or nil
        v2.captchaProvider = a6 and a6.captchaProvider or nil
        v2.accountBlob = FFlagEnableLuaAccountSwitch and AppStorageUtilities.getAccountBlob() or nil

        return a1(
            v1,
            "POST",
            {maxRetryCount = 0, postBody = HttpService:JSONEncode(v2)}
        )
    end,
}
local u75 = t.union(
    t.interface({
        username = t.string,
        password = t.string,
        gender = t.string,
        birthday = t.string,
        displayName = t.optional(t.string),
        locale = t.optional(t.string),
        email = t.optional(t.string),
    }),
    (t.interface({username = t.string, isExpressSignup = t.literal(true)}))
)

function v1.signUpV2(a1, a2, a3)
    -- Line: 121
    -- upvalues: u75 (val), Url (val), HttpService (val), FFlagEnableKoreaKISACompliance (val)
    -- upvalues: FFlagEnableLuaAccountSwitch (val), AppStorageUtilities (val)
    -- upvalues: GetFFlagEnableAuditForSinglePageSignUp (val)
    assert((u75(a2)))

    local captchaId = a3 and a3.captchaId or nil
    local captchaToken = a3 and a3.captchaToken or nil
    local captchaProvider = a3 and a3.captchaProvider or nil
    local v1 = string.format("%sv2/signup", Url.AUTH_URL)
    local v2 = {
        isTosAgreementBoxChecked = true,
        username = a2.username,
        password = a2.password,
        gender = a2.gender,
        birthday = a2.birthday,
        locale = a2.locale,
        email = a2.email,
    }
    v2.otpSession = if not FFlagEnableKoreaKISACompliance then nil else a2.otpSession
    v2.agreementIds = a2.agreementIds
    v2.displayName = a2.displayName
    v2.captchaId = captchaId
    v2.captchaToken = captchaToken
    v2.captchaProvider = captchaProvider
    v2.accountBlob = FFlagEnableLuaAccountSwitch and AppStorageUtilities.getAccountBlob() or nil
    v2.passkeySessionId = a2.passkeySessionId
    v2.passkeyRegistrationResponse = a2.passkeyRegistrationResponse
    v2.isExpressSignup = a2.isExpressSignup
    v2.auditSystemContent = if not GetFFlagEnableAuditForSinglePageSignUp()
        or not a2.capturedAuditContent or next(a2.capturedAuditContent) == nil then
        nil
    else
        {
            capturedAuditContent = a2.capturedAuditContent,
            additionalAuditContent = a2.additionalAuditContent,
        }

    return a1(
        v1,
        "POST",
        {maxRetryCount = 0, postBody = HttpService:JSONEncode(v2)}
    )
end

local u84 = t.interface({
    username = t.string,
    password = t.string,
    gender = t.string,
    birthday = t.string,
    verifiedSignupVoucher = t.string,
})

function v1.verifiedSignup(a1, a2, a3)
    -- Line: 169
    -- upvalues: u84 (val), Url (val), HttpService (val), FFlagEnableLuaAccountSwitch (val), AppStorageUtilities (val)
    assert((u84(a2)))

    local captchaId = a3 and a3.captchaId or nil
    local captchaToken = a3 and a3.captchaToken or nil
    local captchaProvider = a3 and a3.captchaProvider or nil
    local v1 = string.format("%sv1/verified-signup", Url.AUTH_URL)
    local v2 = {
        isTosAgreementBoxChecked = true,
        username = a2.username,
        password = a2.password,
        gender = a2.gender,
        birthday = a2.birthday,
        voucher = a2.verifiedSignupVoucher,
        agreementIds = a2.agreementIds,
        captchaId = captchaId,
        captchaToken = captchaToken,
        captchaProvider = captchaProvider,
    }
    v2.accountBlob = FFlagEnableLuaAccountSwitch and AppStorageUtilities.getAccountBlob() or nil

    return a1(
        v1,
        "POST",
        {maxRetryCount = 0, postBody = HttpService:JSONEncode(v2)}
    )
end

function v1.singleSignOnSignup(a1, a2)
    -- Line: 194
    -- upvalues: getSingleSignOnUrls (val), GetFFlagEnableAuditForSso (val), HttpService (val)
    -- upvalues: ConsoleAuthRequestWrapper (val), Promise (val), SignUpV2ErrorCodes (val)
    local v1 = getSingleSignOnUrls()
    local signup = v1.signup
    local v2 = {
        isTosAgreementBoxChecked = true,
        username = a2.username,
        password = a2.password,
        gender = a2.gender,
        birthday = a2.birthday,
        locale = a2.locale,
        email = a2.email,
        agreementIds = a2.agreementIds,
        isExpressSignup = a2.isExpressSignup,
    }
    v2.accountLinkParameters = if not v1.linkingPlatform then
        nil
    else
        {LinkingPlatform = v1.linkingPlatform}
    v2.auditSystemContent = if not GetFFlagEnableAuditForSso()
        or not a2.capturedAuditContent or next(a2.capturedAuditContent) == nil then
        nil
    else
        {
            capturedAuditContent = a2.capturedAuditContent,
            additionalAuditContent = a2.additionalAuditContent,
        }
    local v3 = HttpService:JSONEncode(v2)

    if signup then
        return ConsoleAuthRequestWrapper(
            a1,
            signup(),
            "POST",
            {maxRetryCount = 0, postBody = v3}
        )
    end

    return Promise.reject(SignUpV2ErrorCodes.TokenValidationFailed)
end

function v1.expressLinkedSignup(a1, a2, a3)
    -- Line: 236
    -- upvalues: getSingleSignOnUrls (val), Promise (val), SignUpV2ErrorCodes (val), HttpService (val)
    -- upvalues: ConsoleAuthRequestWrapper (val)
    local v1 = getSingleSignOnUrls()
    local signup = v1.signup
    local linkingPlatform = v1.linkingPlatform

    if signup and linkingPlatform ~= nil and type(a2) == "string" then
        return ConsoleAuthRequestWrapper(
            a1,
            signup(),
            "POST",
            {
                maxRetryCount = 0,
                postBody = HttpService:JSONEncode({
                    signupType = "Express",
                    locale = a2,
                    agreementIds = a3,
                    accountLinkParameters = {LinkingPlatform = linkingPlatform},
                }),
            },
            true
        )
    end

    return Promise.reject(SignUpV2ErrorCodes.TokenValidationFailed)
end

return v1