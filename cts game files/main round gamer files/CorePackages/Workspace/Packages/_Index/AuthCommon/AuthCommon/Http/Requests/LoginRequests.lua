-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Http.Requests.LoginRequests
-- Decompile time: 7.05 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Promise = require(Parent.Promise)
local Url = require(Parent.Http).Url
local getSingleSignOnUrls = require(AuthCommon.Utils.getSingleSignOnUrls)
local ConsoleAuthRequestWrapper = require(Parent.Http).Utils.ConsoleAuthRequestWrapper
local HttpService = game:GetService("HttpService")
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)
local LoginErrorCodes = require(AuthCommon.Enums.LoginErrorCodes)
local GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin = require(Parent.SharedFlags).GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin
local GetFFlagEnableLoginAccountSelector = require(Parent.SharedFlags).GetFFlagEnableLoginAccountSelector
local FFlagEnableLuaAccountSwitch = require(Parent.SharedFlags).FFlagEnableLuaAccountSwitch
local FFlagClearAccountBlobForPioneerLogin = require(AuthCommon.Flags.FFlagClearAccountBlobForPioneerLogin)
local isPioneerLaunch = require(Parent.PioneerUtils).isPioneerLaunch
local v1 = {}

local function getLoginUrl() -- Line: 34; upvalues: Url (val)
    return string.format("%sv2/login", Url.AUTH_URL)
end

local function getAccountBlobForLogin()
    -- Line: 38
    -- upvalues: FFlagClearAccountBlobForPioneerLogin (val), isPioneerLaunch (val), AppStorageUtilities (val)
    -- upvalues: FFlagEnableLuaAccountSwitch (val)
    if FFlagClearAccountBlobForPioneerLogin and isPioneerLaunch() then
        AppStorageUtilities.setAccountBlob("")
        AppStorageUtilities.flush()
    end

    return FFlagEnableLuaAccountSwitch and AppStorageUtilities.getAccountBlob() or nil
end

function v1.logByPasskey(a1, a2, a3)
    -- Line: 46
    -- upvalues: HttpService (val), FFlagClearAccountBlobForPioneerLogin (val), isPioneerLaunch (val)
    -- upvalues: AppStorageUtilities (val), FFlagEnableLuaAccountSwitch (val), Url (val)
    local v1 = {ctype = "Passkey", cvalue = HttpService:JSONEncode(a2), password = a3}

    if FFlagClearAccountBlobForPioneerLogin and isPioneerLaunch() then
        AppStorageUtilities.setAccountBlob("")
        AppStorageUtilities.flush()
    end

    v1.accountBlob = FFlagEnableLuaAccountSwitch and AppStorageUtilities.getAccountBlob() or nil

    return a1(
        string.format("%sv2/login", Url.AUTH_URL),
        "POST",
        {maxRetryCount = 0, postBody = HttpService:JSONEncode(v1)}
    )
end

function v1.logByUsername(a1, a2, a3, a4, a5)
    -- Line: 56
    -- upvalues: HttpService (val), GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin (val)
    -- upvalues: FFlagClearAccountBlobForPioneerLogin (val), isPioneerLaunch (val), AppStorageUtilities (val)
    -- upvalues: FFlagEnableLuaAccountSwitch (val), Url (val)
    -- types: a4: table?, a5: table?
    local v1 = {ctype = "Username", cvalue = a2, password = a3}
    v1.captchaToken = a4 and a4.captchaToken or nil
    v1.captchaProvider = a4 and a4.captchaProvider or nil
    v1.captchaId = a4 and a4.captchaId or nil
    v1.securityQuestionSessionId = GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin()
        and a5 and a5.sessionId
        or nil
    v1.securityQuestionRedemptionToken = GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin()
        and a5 and a5.redemptionToken
        or nil

    if FFlagClearAccountBlobForPioneerLogin and isPioneerLaunch() then
        AppStorageUtilities.setAccountBlob("")
        AppStorageUtilities.flush()
    end

    v1.accountBlob = FFlagEnableLuaAccountSwitch and AppStorageUtilities.getAccountBlob() or nil

    return a1(
        string.format("%sv2/login", Url.AUTH_URL),
        "POST",
        {maxRetryCount = 0, postBody = HttpService:JSONEncode(v1)}
    )
end

function v1.logByEmail(a1, a2, a3, a4, a5, a6)
    -- Line: 83
    -- upvalues: HttpService (val), GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin (val)
    -- upvalues: GetFFlagEnableLoginAccountSelector (val), FFlagClearAccountBlobForPioneerLogin (val)
    -- upvalues: isPioneerLaunch (val), AppStorageUtilities (val), FFlagEnableLuaAccountSwitch (val), Url (val)
    -- types: a4: table?, a5: table?
    local v1 = {ctype = "Email", cvalue = a2, password = a3}
    v1.captchaToken = a4 and a4.captchaToken or nil
    v1.captchaProvider = a4 and a4.captchaProvider or nil
    v1.captchaId = a4 and a4.captchaId or nil
    v1.securityQuestionSessionId = GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin()
        and a5 and a5.sessionId
        or nil
    v1.securityQuestionRedemptionToken = GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin()
        and a5 and a5.redemptionToken
        or nil
    v1.userId = GetFFlagEnableLoginAccountSelector() and a6 or nil

    if FFlagClearAccountBlobForPioneerLogin and isPioneerLaunch() then
        AppStorageUtilities.setAccountBlob("")
        AppStorageUtilities.flush()
    end

    v1.accountBlob = FFlagEnableLuaAccountSwitch and AppStorageUtilities.getAccountBlob() or nil

    return a1(
        string.format("%sv2/login", Url.AUTH_URL),
        "POST",
        {maxRetryCount = 0, postBody = HttpService:JSONEncode(v1)}
    )
end

function v1.logByPhone(a1, a2, a3, a4, a5, a6)
    -- Line: 112
    -- upvalues: HttpService (val), GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin (val)
    -- upvalues: GetFFlagEnableLoginAccountSelector (val), FFlagClearAccountBlobForPioneerLogin (val)
    -- upvalues: isPioneerLaunch (val), AppStorageUtilities (val), FFlagEnableLuaAccountSwitch (val), Url (val)
    -- types: a4: table?, a5: table?
    local v1 = {ctype = "PhoneNumber", cvalue = a2, password = a3}
    v1.captchaToken = a4 and a4.captchaToken or nil
    v1.captchaProvider = a4 and a4.captchaProvider or nil
    v1.captchaId = a4 and a4.captchaId or nil
    v1.securityQuestionSessionId = GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin()
        and a5 and a5.sessionId
        or nil
    v1.securityQuestionRedemptionToken = GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin()
        and a5 and a5.redemptionToken
        or nil
    v1.userId = GetFFlagEnableLoginAccountSelector() and a6 or nil

    if FFlagClearAccountBlobForPioneerLogin and isPioneerLaunch() then
        AppStorageUtilities.setAccountBlob("")
        AppStorageUtilities.flush()
    end

    v1.accountBlob = FFlagEnableLuaAccountSwitch and AppStorageUtilities.getAccountBlob() or nil

    return a1(
        string.format("%sv2/login", Url.AUTH_URL),
        "POST",
        {maxRetryCount = 0, postBody = HttpService:JSONEncode(v1)}
    )
end

function v1.loginWithCode(a1, a2, a3, a4, a5)
    -- Line: 141
    -- upvalues: HttpService (val), GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin (val)
    -- upvalues: FFlagClearAccountBlobForPioneerLogin (val), isPioneerLaunch (val), AppStorageUtilities (val)
    -- upvalues: FFlagEnableLuaAccountSwitch (val), Url (val)
    -- types: a4: table?, a5: table?
    local v1 = {ctype = "AuthToken", cvalue = a2, password = a3}
    v1.captchaToken = a4 and a4.captchaToken or nil
    v1.captchaProvider = a4 and a4.captchaProvider or nil
    v1.captchaId = a4 and a4.captchaId or nil
    v1.securityQuestionSessionId = GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin()
        and a5 and a5.sessionId
        or nil
    v1.securityQuestionRedemptionToken = GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin()
        and a5 and a5.redemptionToken
        or nil

    if FFlagClearAccountBlobForPioneerLogin and isPioneerLaunch() then
        AppStorageUtilities.setAccountBlob("")
        AppStorageUtilities.flush()
    end

    v1.accountBlob = FFlagEnableLuaAccountSwitch and AppStorageUtilities.getAccountBlob() or nil

    return a1(
        string.format("%sv2/login", Url.AUTH_URL),
        "POST",
        {maxRetryCount = 0, postBody = HttpService:JSONEncode(v1)}
    )
end

function v1.logByOtp(a1, a2, a3, a4, a5)
    -- Line: 168
    -- upvalues: HttpService (val), GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin (val)
    -- upvalues: GetFFlagEnableLoginAccountSelector (val), FFlagClearAccountBlobForPioneerLogin (val)
    -- upvalues: isPioneerLaunch (val), AppStorageUtilities (val), FFlagEnableLuaAccountSwitch (val), Url (val)
    -- types: a4: table?
    local v1 = {ctype = "EmailOtpSessionToken", cvalue = a2, password = a3}
    v1.securityQuestionSessionId = GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin()
        and a4 and a4.sessionId
        or nil
    v1.securityQuestionRedemptionToken = GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin()
        and a4 and a4.redemptionToken
        or nil
    v1.userId = GetFFlagEnableLoginAccountSelector() and a5 or nil

    if FFlagClearAccountBlobForPioneerLogin and isPioneerLaunch() then
        AppStorageUtilities.setAccountBlob("")
        AppStorageUtilities.flush()
    end

    v1.accountBlob = FFlagEnableLuaAccountSwitch and AppStorageUtilities.getAccountBlob() or nil

    return a1(
        string.format("%sv2/login", Url.AUTH_URL),
        "POST",
        {maxRetryCount = 0, postBody = HttpService:JSONEncode(v1)}
    )
end

function v1.singleSignOnLogin(a1)
    -- Line: 193
    -- upvalues: getSingleSignOnUrls (val), HttpService (val), ConsoleAuthRequestWrapper (val), Promise (val)
    -- upvalues: LoginErrorCodes (val)
    local v1 = getSingleSignOnUrls()
    local login = v1.login

    if not login then
        return Promise.reject({errorCode = LoginErrorCodes.ServiceUnavailable})
    end

    return ConsoleAuthRequestWrapper(
        a1,
        login(),
        "POST",
        {
            maxRetryCount = 0,
            postBody = if not v1.linkingPlatform then
                "{}"
            else
                HttpService:JSONEncode({identityProvider = v1.linkingPlatform}),
        },
        true
    )
end

function v1.singleSignOnConnectWithCode(a1, a2, a3)
    -- Line: 217
    -- upvalues: getSingleSignOnUrls (val), HttpService (val), ConsoleAuthRequestWrapper (val), Promise (val)
    -- upvalues: LoginErrorCodes (val)
    local v1 = getSingleSignOnUrls()
    local connect = v1.connect
    local v2 = HttpService:JSONEncode({
        ctype = "AuthToken",
        cvalue = a2,
        password = a3,
        accountLinkParameters = if not v1.linkingPlatform then nil else {LinkingPlatform = v1.linkingPlatform},
    })

    if connect then
        return ConsoleAuthRequestWrapper(
            a1,
            connect(),
            "POST",
            {maxRetryCount = 0, postBody = v2}
        )
    end

    return Promise.reject({errorCode = LoginErrorCodes.ServiceUnavailable})
end

function v1.singleSignOnConnectWithCredential(a1, a2, a3, a4)
    -- Line: 246
    -- upvalues: getSingleSignOnUrls (val), HttpService (val), ConsoleAuthRequestWrapper (val), Promise (val)
    -- upvalues: LoginErrorCodes (val)
    local v1 = getSingleSignOnUrls()
    local connect = v1.connect
    local v2 = HttpService:JSONEncode({
        ctype = a4,
        cvalue = a2,
        password = a3,
        accountLinkParameters = if not v1.linkingPlatform then nil else {LinkingPlatform = v1.linkingPlatform},
    })

    if connect then
        return ConsoleAuthRequestWrapper(
            a1,
            connect(),
            "POST",
            {maxRetryCount = 0, postBody = v2}
        )
    end

    return Promise.reject({errorCode = LoginErrorCodes.ServiceUnavailable})
end

return v1