-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.LoginByOtp
-- Decompile time: 9.37 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local HttpService = game:GetService("HttpService")
local Promise = require(Parent.Promise)
local LoginRequests = require(AuthCommon.Http.Requests.LoginRequests)
local LoginResult = require(AuthCommon.Models.LoginResult)
local LoginErrorCodes = require(AuthCommon.Enums.LoginErrorCodes)
local LoginMethods = require(AuthCommon.Enums.LoginMethods)
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)
local GetMultipleUsersPerCredentialErrorData = require(AuthCommon.Utils.GetMultipleUsersPerCredentialErrorData)
local GetLoginByCredentialSsoErrorMessage = require(AuthCommon.Utils.GetLoginByCredentialSsoErrorMessage)
local LoginByOtpSSOErrorsTelemetry = require(AuthCommon.Utils.LoginByOtpSSOErrorsTelemetry)
local GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin = require(Parent.SharedFlags).GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin
local GetFFlagEnableLoginAccountSelector = require(Parent.SharedFlags).GetFFlagEnableLoginAccountSelector
local FFlagEnableLastLoginMethodTracking = require(Parent.SharedFlags).FFlagEnableLastLoginMethodTracking
local LoggingProtocol = require(Parent.LoggingProtocol)
local getAppFeaturePolicies = require(Parent.UniversalAppPolicy).getAppFeaturePolicies
local FFlagEnableEmailOtpSsoConnect = require(AuthCommon.Flags.FFlagEnableEmailOtpSsoConnect)
local u75 = game:DefineFastFlag("EnableIllegalChildAccountLinkingErrorMessageOnLoginByOtp", false)

local function loginRequest(a1, a2, a3, a4, a5)
    -- Line: 28
    -- upvalues: FFlagEnableEmailOtpSsoConnect (val), getAppFeaturePolicies (val), LoginRequests (val)
    if FFlagEnableEmailOtpSsoConnect and getAppFeaturePolicies().getUseSingleSignOn() then
        return LoginRequests.singleSignOnConnectWithCredential(a1, a2, a3, "EmailOtpSessionToken")
    end

    return LoginRequests.logByOtp(a1, a2, a3, a4, a5)
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 41
    -- upvalues: FFlagEnableEmailOtpSsoConnect (val), getAppFeaturePolicies (val), LoginRequests (val)
    -- upvalues: LoginResult (val), Promise (val), LoginErrorCodes (val), FFlagEnableLastLoginMethodTracking (val)
    -- upvalues: AppStorageUtilities (val), LoginMethods (val), HttpService (val)
    -- upvalues: GetLoginByCredentialSsoErrorMessage (val), LoggingProtocol (val), LoginByOtpSSOErrorsTelemetry (val)
    -- upvalues: GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin (val), GetFFlagEnableLoginAccountSelector (val)
    -- upvalues: GetMultipleUsersPerCredentialErrorData (val), u75 (val)
    return function()
        -- Line: 49
        -- upvalues: FFlagEnableEmailOtpSsoConnect (upval), getAppFeaturePolicies (upval), a1 (val), a2 (val), a3 (val)
        -- upvalues: a5 (val), a6 (val), LoginRequests (upval), LoginResult (upval), Promise (upval)
        -- upvalues: LoginErrorCodes (upval), FFlagEnableLastLoginMethodTracking (upval), AppStorageUtilities (upval)
        -- upvalues: LoginMethods (upval), HttpService (upval), GetLoginByCredentialSsoErrorMessage (upval)
        -- upvalues: LoggingProtocol (upval), LoginByOtpSSOErrorsTelemetry (upval), a4 (val)
        -- upvalues: GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin (upval), GetFFlagEnableLoginAccountSelector (upval)
        -- upvalues: GetMultipleUsersPerCredentialErrorData (upval), u75 (upval)
        local u4 = FFlagEnableEmailOtpSsoConnect

        if u4 then
            u4 = getAppFeaturePolicies().getUseSingleSignOn()
        end

        local v1 = a1
        local v2 = a2
        local v3 = a3
        local v4 = a5
        local v5 = a6

        return (if not FFlagEnableEmailOtpSsoConnect then LoginRequests.logByOtp(v1, v2, v3, v4, v5) else if not getAppFeaturePolicies().getUseSingleSignOn() then LoginRequests.logByOtp(v1, v2, v3, v4, v5) else LoginRequests.singleSignOnConnectWithCredential(v1, v2, v3, "EmailOtpSessionToken")):andThen(
            function(a1)
                -- Line: 52
                -- upvalues: LoginResult (upval), u4 (val), getAppFeaturePolicies (upval), Promise (upval)
                -- upvalues: LoginErrorCodes (upval), FFlagEnableLastLoginMethodTracking (upval)
                -- upvalues: AppStorageUtilities (upval), LoginMethods (upval)
                assert(a1, "no login attempt result")
                assert(#a1 == 1, "no result or more than one result")

                local v1 = LoginResult.fromJsonData(a1[1])
                assert(v1, "result invalid")

                if u4 then
                    local v2 = getAppFeaturePolicies()

                    if (not v2.getLinkedAuthEndpointsEnabled() or not v2.getWebViewSupport())
                        and LoginResult.hasTwoStepData(v1) then
                        return Promise.reject({
                            errorKey = "Authentication.Login.Response.Require2FAGeneric",
                            errorCode = LoginErrorCodes.ServiceUnavailable,
                        })
                    end
                end

                if FFlagEnableLastLoginMethodTracking then
                    AppStorageUtilities.setLastSuccessfulSignInMethod(LoginMethods.EmailOtp)
                end

                return v1
            end,
            function(a1)
                -- Line: 72
                -- upvalues: HttpService (upval), u4 (val), GetLoginByCredentialSsoErrorMessage (upval)
                -- upvalues: LoggingProtocol (upval), LoginByOtpSSOErrorsTelemetry (upval), Promise (upval), a4 (upval)
                -- upvalues: LoginErrorCodes (upval), GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin (upval)
                -- upvalues: GetFFlagEnableLoginAccountSelector (upval), GetMultipleUsersPerCredentialErrorData (upval)
                -- upvalues: u75 (upval)
                local v1
                local v2 = HttpService:JSONDecode(a1.Body)
                local v3 = nil
                local code = v2.errors[1].code
                local v4 = nil
                local errors = v2
                    and v2.errors and v2.errors[1] and v2.errors[1].userFacingMessage

                if u4 then
                    warn("Login ErrorCode:", code)

                    v3 = GetLoginByCredentialSsoErrorMessage.getMessage(code, "Authentication.Login.Response.IncorrectOtpCode", "Authentication.Login.Response.UnknownErrorLoginWithDifferentMethod")
                    v1 = if type(v3) ~= "table" then v3 else v3[1]

                    LoggingProtocol.default:logRobloxTelemetryEvent(
                        LoginByOtpSSOErrorsTelemetry,
                        nil,
                        {ssoErrorCode = code, msgShown = v1}
                    )

                    return Promise.reject({
                        errorKey = v3,
                        errorCode = GetLoginByCredentialSsoErrorMessage.getUiErrorCode(code),
                        securityQuestionsCallback = a4,
                        userFacingMessage = errors,
                    })
                end

                if code == LoginErrorCodes.IncorrectCValueOrPassword then
                    return Promise.reject({
                        errorKey = "Authentication.Login.Response.IncorrectOtpCode",
                        errorCode = code,
                        securityQuestionsData = v4,
                        securityQuestionsCallback = a4,
                        userFacingMessage = errors,
                    })
                end

                if GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin()
                    and code == LoginErrorCodes.SecurityQuestions then
                    v3 = "Authentication.Login.Response.SomethingWentWrong"

                    if v2.errors[1].fieldData then
                        v1 = HttpService:JSONDecode(v2.errors[1].fieldData)

                        if v1.sessionId and v1.userId then
                            v4 = v1
                            v3 = nil
                        end
                    end

                    return Promise.reject({
                        errorKey = v3,
                        errorCode = code,
                        securityQuestionsData = v4,
                        securityQuestionsCallback = a4,
                        userFacingMessage = errors,
                    })
                end

                if GetFFlagEnableLoginAccountSelector()
                    and code == LoginErrorCodes.MultipleUsersPerCredential then
                    return Promise.reject({
                        errorKey = v3,
                        errorCode = code,
                        usersData = GetMultipleUsersPerCredentialErrorData(v2),
                    })
                end

                if code == LoginErrorCodes.ServiceUnavailable then
                    v3 = "Authentication.Login.Response.ServiceUnavailable"
                elseif not u75 then
                    if code ~= LoginErrorCodes.AccountLocked then
                        v3 = "Authentication.Login.Response.UnknownErrorLoginWithDifferentMethod"
                    end
                elseif code == LoginErrorCodes.IllegalChildAccountLinking then
                    v3 = "Authentication.Login.LinkIllegalChildAccountLinking"
                elseif code ~= LoginErrorCodes.AccountLocked then
                    v3 = "Authentication.Login.Response.UnknownErrorLoginWithDifferentMethod"
                end

                return Promise.reject({
                    errorKey = v3,
                    errorCode = code,
                    securityQuestionsData = v4,
                    securityQuestionsCallback = a4,
                    userFacingMessage = errors,
                })
            end
        )
    end
end