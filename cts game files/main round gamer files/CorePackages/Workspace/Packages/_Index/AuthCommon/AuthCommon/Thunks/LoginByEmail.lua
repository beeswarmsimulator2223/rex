-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.LoginByEmail
-- Decompile time: 10.30 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local HttpService = game:GetService("HttpService")
local Promise = require(Parent.Promise)
local LoginRequests = require(AuthCommon.Http.Requests.LoginRequests)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local LoginResult = require(AuthCommon.Models.LoginResult)
local LoginErrorCodes = require(AuthCommon.Enums.LoginErrorCodes)
local LoginMethods = require(AuthCommon.Enums.LoginMethods)
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)
local GetMultipleUsersPerCredentialErrorData = require(AuthCommon.Utils.GetMultipleUsersPerCredentialErrorData)
local GetDxBlob = require(AuthCommon.Utils.GetDxBlob)
local GetCaptchaDataJson = require(AuthCommon.Utils.GetCaptchaDataJson)
local GetLoginByCredentialSsoErrorMessage = require(AuthCommon.Utils.GetLoginByCredentialSsoErrorMessage)
local LoginByEmailSSOErrorsTelemetry = require(AuthCommon.Utils.LoginByEmailSSOErrorsTelemetry)
local GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin = require(Parent.SharedFlags).GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin
local GetFFlagEnableLoginAccountSelector = require(Parent.SharedFlags).GetFFlagEnableLoginAccountSelector
local FFlagEnableLastLoginMethodTracking = require(Parent.SharedFlags).FFlagEnableLastLoginMethodTracking
local recordLogin = require(AuthCommon.Utils.recordLogin)
local FFlagEnableRecordLogin = require(Parent.SharedFlags).FFlagEnableRecordLogin
local LoggingProtocol = require(Parent.LoggingProtocol)
local getAppFeaturePolicies = require(Parent.UniversalAppPolicy).getAppFeaturePolicies
local u107 = game:DefineFastFlag("EnableIllegalChildAccountLinkingErrorMessageOnLoginByEmail", false)
local FFlagEnableEmailSsoConnect = require(AuthCommon.Flags.FFlagEnableEmailSsoConnect)

local function loginRequest(a1, a2, a3, a4, a5, a6)
    -- Line: 38
    -- upvalues: FFlagEnableEmailSsoConnect (val), getAppFeaturePolicies (val), LoginRequests (val)
    if FFlagEnableEmailSsoConnect and getAppFeaturePolicies().getUseSingleSignOn() then
        return LoginRequests.singleSignOnConnectWithCredential(a1, a2, a3, "Email")
    end

    return LoginRequests.logByEmail(a1, a2, a3, a4, a5, a6)
end

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 53
    -- upvalues: FFlagEnableEmailSsoConnect (val), getAppFeaturePolicies (val), loginRequest (val), LoginResult (val)
    -- upvalues: Promise (val), LoginErrorCodes (val), FFlagEnableLastLoginMethodTracking (val)
    -- upvalues: AppStorageUtilities (val), LoginMethods (val), FFlagEnableRecordLogin (val), recordLogin (val)
    -- upvalues: HttpService (val), GetLoginByCredentialSsoErrorMessage (val), LoggingProtocol (val)
    -- upvalues: LoginByEmailSSOErrorsTelemetry (val), GetMultipleUsersPerCredentialErrorData (val), GetDxBlob (val)
    -- upvalues: GetCaptchaDataJson (val), AppPage (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
    -- upvalues: NavigateDown (val), GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin (val)
    -- upvalues: GetFFlagEnableLoginAccountSelector (val), u107 (val)
    -- types: a9: boolean?
    return function(a1_2)
        -- Line: 64
        -- upvalues: FFlagEnableEmailSsoConnect (upval), getAppFeaturePolicies (upval), loginRequest (upval), a1 (val)
        -- upvalues: a2 (val), a3 (val), a5 (val), a7 (val), a8 (val), LoginResult (upval), Promise (upval)
        -- upvalues: LoginErrorCodes (upval), FFlagEnableLastLoginMethodTracking (upval), AppStorageUtilities (upval)
        -- upvalues: LoginMethods (upval), FFlagEnableRecordLogin (upval), recordLogin (upval), HttpService (upval)
        -- upvalues: GetLoginByCredentialSsoErrorMessage (upval), LoggingProtocol (upval)
        -- upvalues: LoginByEmailSSOErrorsTelemetry (upval), a6 (val), a9 (val)
        -- upvalues: GetMultipleUsersPerCredentialErrorData (upval), GetDxBlob (upval), GetCaptchaDataJson (upval)
        -- upvalues: AppPage (upval), a4 (val), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
        -- upvalues: NavigateDown (upval), GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin (upval)
        -- upvalues: GetFFlagEnableLoginAccountSelector (upval), u107 (upval)
        local u5 = FFlagEnableEmailSsoConnect

        if u5 then
            u5 = getAppFeaturePolicies().getUseSingleSignOn()
        end

        return (loginRequest(a1, a2, a3, a5, a7, a8)):andThen(
            function(a1)
                -- Line: 67
                -- upvalues: LoginResult (upval), u5 (val), getAppFeaturePolicies (upval), Promise (upval)
                -- upvalues: LoginErrorCodes (upval), FFlagEnableLastLoginMethodTracking (upval)
                -- upvalues: AppStorageUtilities (upval), LoginMethods (upval), FFlagEnableRecordLogin (upval)
                -- upvalues: recordLogin (upval), a2 (upval)
                assert(a1, "no login attempt result")
                assert(#a1 == 1, "no result or more than one result")

                local u16 = LoginResult.fromJsonData(a1[1])
                assert(u16, "result invalid")

                if u5 then
                    local v1 = getAppFeaturePolicies()

                    if (not v1.getLinkedAuthEndpointsEnabled() or not v1.getWebViewSupport())
                        and LoginResult.hasTwoStepData(u16) then
                        return Promise.reject({
                            errorKey = "Authentication.Login.Response.Require2FAGeneric",
                            errorCode = LoginErrorCodes.ServiceUnavailable,
                        })
                    end
                end

                if FFlagEnableLastLoginMethodTracking then
                    AppStorageUtilities.setLastSuccessfulSignInMethod(LoginMethods.Email)
                end

                if FFlagEnableRecordLogin then
                    pcall(function()
                        -- Line: 86
                        -- upvalues: recordLogin (upval), u16 (val), LoginMethods (upval), a2 (upval)
                        recordLogin(u16, LoginMethods.Email, a2)
                    end)
                end

                return u16
            end,
            function(a1)
                -- Line: 92
                -- upvalues: HttpService (upval), u5 (val), GetLoginByCredentialSsoErrorMessage (upval)
                -- upvalues: LoggingProtocol (upval), LoginByEmailSSOErrorsTelemetry (upval), a6 (upval), a9 (upval)
                -- upvalues: GetMultipleUsersPerCredentialErrorData (upval), Promise (upval), LoginErrorCodes (upval)
                -- upvalues: GetDxBlob (upval), GetCaptchaDataJson (upval), AppPage (upval), a4 (upval), a2 (upval)
                -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), a1_2 (val)
                -- upvalues: NavigateDown (upval), GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin (upval)
                -- upvalues: GetFFlagEnableLoginAccountSelector (upval), u107 (upval)
                local v1
                local v2 = HttpService:JSONDecode(a1.Body)
                local v3 = nil
                local code = v2.errors[1].code
                local v4 = nil
                local errors = v2
                    and v2.errors and v2.errors[1] and v2.errors[1].userFacingMessage

                if u5 then
                    warn("Login ErrorCode:", code)

                    v3 = GetLoginByCredentialSsoErrorMessage.getMessage(code, "Authentication.Login.Response.IncorrectEmailOrPassword", "Authentication.Login.Response.UnverifiedEmailLoginWithUsername")
                    v1 = if type(v3) ~= "table" then v3 else v3[1]

                    LoggingProtocol.default:logRobloxTelemetryEvent(
                        LoginByEmailSSOErrorsTelemetry,
                        nil,
                        {ssoErrorCode = code, msgShown = v1}
                    )

                    local v5 = {
                        errorKey = v3,
                        errorCode = GetLoginByCredentialSsoErrorMessage.getUiErrorCode(code),
                        securityQuestionsCallback = a6,
                        userFacingMessage = errors,
                    }

                    if a9 and GetLoginByCredentialSsoErrorMessage.isMultipleAccountsError(code) then
                        v5.errorCode = code
                        v5.usersData = GetMultipleUsersPerCredentialErrorData(v2)
                    end

                    return Promise.reject(v5)
                end

                if code == LoginErrorCodes.IncorrectCValueOrPassword then
                    return Promise.reject({
                        errorKey = "Authentication.Login.Response.IncorrectEmailOrPassword",
                        errorCode = code,
                        securityQuestionsData = v4,
                        securityQuestionsCallback = a6,
                        userFacingMessage = errors,
                    })
                end

                if code == LoginErrorCodes.Captcha then
                    GetDxBlob(v2)

                    local v6, v7 = GetCaptchaDataJson(v2)
                    v6 = {
                        detail = "",
                        name = AppPage.CaptchaNative,
                        extraProps = {
                            captchaType = "login",
                            cvalueType = "email",
                            backNavigationDisabledWhileLoading = true,
                            captchaCallback = a4,
                            captchaId = v6,
                            cvalue = a2,
                            dxBlob = v7,
                        },
                    }

                    if not FFlagSignalsNavP3Dispatch then
                        a1_2:dispatch((NavigateDown(v6)))
                    else
                        NavigationCommands.down(NavigationCommands.fromLegacyPage(v6))
                    end

                    return Promise.reject({
                        errorKey = v3,
                        errorCode = code,
                        securityQuestionsData = v4,
                        securityQuestionsCallback = a6,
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
                        securityQuestionsCallback = a6,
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

                if code == LoginErrorCodes.MoreThanOneUsername then
                    v3 = "Authentication.Login.Response.MoreThanOneUsername"
                elseif code == LoginErrorCodes.ServiceUnavailable then
                    v3 = "Authentication.Login.Response.ServiceUnavailable"
                elseif code == LoginErrorCodes.AccountNotVerified then
                    v3 = "Authentication.Login.Response.UnverifiedEmailLoginWithUsername"
                elseif not u107 then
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
                    securityQuestionsCallback = a6,
                    userFacingMessage = errors,
                })
            end
        )
    end
end