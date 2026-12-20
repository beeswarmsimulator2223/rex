-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.LoginByUsername
-- Decompile time: 11.49 ms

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
local LoginByUsernameSSOErrorsTelemetry = require(AuthCommon.Utils.LoginByUsernameSSOErrorsTelemetry)
local GetLoginByUsernameErrorMessage = require(AuthCommon.Utils.GetLoginByUsernameErrorMessage)
local LoginMethods = require(AuthCommon.Enums.LoginMethods)
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)
local recordLogin = require(AuthCommon.Utils.recordLogin)
local LoggingProtocol = require(Parent.LoggingProtocol)
local getAppFeaturePolicies = require(Parent.UniversalAppPolicy).getAppFeaturePolicies
local GetDxBlob = require(AuthCommon.Utils.GetDxBlob)
local GetCaptchaDataJson = require(AuthCommon.Utils.GetCaptchaDataJson)
local GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin = require(Parent.SharedFlags).GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin
local FFlagEnableLastLoginMethodTracking = require(Parent.SharedFlags).FFlagEnableLastLoginMethodTracking
local u95 = game:DefineFastFlag("EnablePasskeyOnlyUserErrorMessage", false)
local FFlagEnableRecordLogin = require(Parent.SharedFlags).FFlagEnableRecordLogin
local u105 = game:DefineFastFlag("EnableIllegalChildAccountLinkingErrorMessageOnLoginByUsername", false)
local SetNetworkingErrorToast = (require(Parent.RobloxAppToastsRodux)).Thunks.SetNetworkingErrorToast

local function loginRequest(a1, a2, a3, a4, a5)
    -- Line: 38
    -- upvalues: getAppFeaturePolicies (val), LoginRequests (val)
    if getAppFeaturePolicies().getUseSingleSignOn() then
        return LoginRequests.singleSignOnConnectWithCredential(a1, a2, a3, "Username")
    end

    return LoginRequests.logByUsername(a1, a2, a3, a4, a5)
end

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 48
    -- upvalues: getAppFeaturePolicies (val), LoginRequests (val), LoginResult (val), Promise (val)
    -- upvalues: LoginErrorCodes (val), FFlagEnableLastLoginMethodTracking (val), AppStorageUtilities (val)
    -- upvalues: LoginMethods (val), FFlagEnableRecordLogin (val), recordLogin (val), SetNetworkingErrorToast (val)
    -- upvalues: HttpService (val), GetDxBlob (val), GetCaptchaDataJson (val), AppPage (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
    -- upvalues: GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin (val), u105 (val), u95 (val)
    -- upvalues: GetLoginByUsernameErrorMessage (val), LoggingProtocol (val), LoginByUsernameSSOErrorsTelemetry (val)
    return function(a1_2)
        -- Line: 57
        -- upvalues: getAppFeaturePolicies (upval), a1 (val), a2 (val), a3 (val), a5 (val), a7 (val)
        -- upvalues: LoginRequests (upval), LoginResult (upval), Promise (upval), LoginErrorCodes (upval)
        -- upvalues: FFlagEnableLastLoginMethodTracking (upval), AppStorageUtilities (upval), LoginMethods (upval)
        -- upvalues: FFlagEnableRecordLogin (upval), recordLogin (upval), SetNetworkingErrorToast (upval)
        -- upvalues: HttpService (upval), GetDxBlob (upval), GetCaptchaDataJson (upval), AppPage (upval), a4 (val)
        -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), NavigateDown (upval)
        -- upvalues: GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin (upval), u105 (upval), u95 (upval)
        -- upvalues: GetLoginByUsernameErrorMessage (upval), LoggingProtocol (upval)
        -- upvalues: LoginByUsernameSSOErrorsTelemetry (upval), a6 (val)
        local u4 = getAppFeaturePolicies().getUseSingleSignOn()
        local v1 = a2

        return (if not getAppFeaturePolicies().getUseSingleSignOn() then LoginRequests.logByUsername(a1, v1, a3, a5, a7) else LoginRequests.singleSignOnConnectWithCredential(a1, v1, a3, "Username")):andThen(
            function(a1)
                -- Line: 59
                -- upvalues: LoginResult (upval), getAppFeaturePolicies (upval), u4 (val), Promise (upval)
                -- upvalues: LoginErrorCodes (upval), FFlagEnableLastLoginMethodTracking (upval)
                -- upvalues: AppStorageUtilities (upval), LoginMethods (upval), FFlagEnableRecordLogin (upval)
                -- upvalues: recordLogin (upval), a2 (upval)
                assert(a1, "no login attempt result")
                assert(#a1 == 1, "no result or more than one result")

                local u16 = LoginResult.fromJsonData(a1[1])
                assert(u16, "result invalid")

                local v1 = getAppFeaturePolicies()

                if (u4 and not v1.getLinkedAuthEndpointsEnabled()
                        or not v1.getWebViewSupport())
                    and u16
                    and LoginResult.hasTwoStepData(u16) then
                    return Promise.reject({
                        errorKey = "Authentication.Login.Response.Require2FAGeneric",
                        errorCode = LoginErrorCodes.ServiceUnavailable,
                    })
                end

                if FFlagEnableLastLoginMethodTracking then
                    AppStorageUtilities.setLastSuccessfulSignInMethod(LoginMethods.Username)
                end

                if FFlagEnableRecordLogin then
                    pcall(function()
                        -- Line: 83
                        -- upvalues: recordLogin (upval), u16 (val), LoginMethods (upval), a2 (upval)
                        recordLogin(u16, LoginMethods.Username, a2)
                    end)
                end

                return u16
            end,
            function(a1)
                -- Line: 89
                -- upvalues: a1_2 (val), SetNetworkingErrorToast (upval), Promise (upval), HttpService (upval)
                -- upvalues: LoginErrorCodes (upval), GetDxBlob (upval), GetCaptchaDataJson (upval), AppPage (upval)
                -- upvalues: a4 (upval), a2 (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
                -- upvalues: NavigateDown (upval), GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin (upval), u105 (upval)
                -- upvalues: u95 (upval), u4 (val), GetLoginByUsernameErrorMessage (upval), LoggingProtocol (upval)
                -- upvalues: LoginByUsernameSSOErrorsTelemetry (upval), a6 (upval)
                local v1

                if a1.Body == nil
                    and a1.HttpError ~= nil
                    and a1.HttpError ~= Enum.HttpError.OK then
                    a1_2:dispatch((SetNetworkingErrorToast(a1)))
                    return Promise.reject({})
                end

                local v2 = HttpService:JSONDecode(a1.Body)
                local v3 = nil
                local code = v2.errors[1].code
                local v4 = nil
                local errors = v2
                    and v2.errors and v2.errors[1] and v2.errors[1].userFacingMessage

                if code == LoginErrorCodes.IncorrectCValueOrPassword then
                    v3 = "Authentication.Login.Response.IncorrectUsernamePassword"
                elseif code == LoginErrorCodes.Captcha then
                    GetDxBlob(v2)

                    local v5, v6 = GetCaptchaDataJson(v2)
                    v5 = {
                        detail = "",
                        name = AppPage.CaptchaNative,
                        extraProps = {
                            captchaType = "login",
                            cvalueType = "username",
                            backNavigationDisabledWhileLoading = true,
                            captchaCallback = a4,
                            captchaId = v5,
                            cvalue = a2,
                            dxBlob = v6,
                        },
                    }

                    if not FFlagSignalsNavP3Dispatch then
                        a1_2:dispatch((NavigateDown(v5)))
                    else
                        NavigationCommands.down(NavigationCommands.fromLegacyPage(v5))
                    end
                elseif not GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin() then
                    if code == LoginErrorCodes.ServiceUnavailable then
                        v3 = "Authentication.Login.Response.ServiceUnavailable"
                    elseif not u105 then
                        if not u95 then
                            if code ~= LoginErrorCodes.AccountLocked then
                                v3 = "Authentication.Login.Response.SomethingWentWrong"
                            end
                        elseif code == LoginErrorCodes.PasskeyOnlyUser then
                            v3 = "Authentication.Login.Error.PasskeyOnlyAccount"
                        elseif code ~= LoginErrorCodes.AccountLocked then
                            v3 = "Authentication.Login.Response.SomethingWentWrong"
                        end
                    elseif code == LoginErrorCodes.IllegalChildAccountLinking then
                        v3 = "Authentication.Login.LinkIllegalChildAccountLinking"
                    elseif not u95 then
                        if code ~= LoginErrorCodes.AccountLocked then
                            v3 = "Authentication.Login.Response.SomethingWentWrong"
                        end
                    elseif code == LoginErrorCodes.PasskeyOnlyUser then
                        v3 = "Authentication.Login.Error.PasskeyOnlyAccount"
                    elseif code ~= LoginErrorCodes.AccountLocked then
                        v3 = "Authentication.Login.Response.SomethingWentWrong"
                    end
                elseif code == LoginErrorCodes.SecurityQuestions then
                    v3 = "Authentication.Login.Response.SomethingWentWrong"

                    if v2.errors[1].fieldData then
                        v1 = HttpService:JSONDecode(v2.errors[1].fieldData)

                        if v1.sessionId and v1.userId then
                            v4 = v1
                            v3 = nil
                        end
                    end
                elseif code == LoginErrorCodes.ServiceUnavailable then
                    v3 = "Authentication.Login.Response.ServiceUnavailable"
                elseif not u105 then
                    if not u95 then
                        if code ~= LoginErrorCodes.AccountLocked then
                            v3 = "Authentication.Login.Response.SomethingWentWrong"
                        end
                    elseif code == LoginErrorCodes.PasskeyOnlyUser then
                        v3 = "Authentication.Login.Error.PasskeyOnlyAccount"
                    elseif code ~= LoginErrorCodes.AccountLocked then
                        v3 = "Authentication.Login.Response.SomethingWentWrong"
                    end
                elseif code == LoginErrorCodes.IllegalChildAccountLinking then
                    v3 = "Authentication.Login.LinkIllegalChildAccountLinking"
                elseif not u95 then
                    if code ~= LoginErrorCodes.AccountLocked then
                        v3 = "Authentication.Login.Response.SomethingWentWrong"
                    end
                elseif code == LoginErrorCodes.PasskeyOnlyUser then
                    v3 = "Authentication.Login.Error.PasskeyOnlyAccount"
                elseif code ~= LoginErrorCodes.AccountLocked then
                    v3 = "Authentication.Login.Response.SomethingWentWrong"
                end

                if u4 then
                    warn("Login ErrorCode:", code)

                    v3 = GetLoginByUsernameErrorMessage(code)
                    v1 = if type(v3) ~= "table" then v3 else v3[1]

                    LoggingProtocol.default:logRobloxTelemetryEvent(
                        LoginByUsernameSSOErrorsTelemetry,
                        nil,
                        {ssoErrorCode = code, msgShown = v1}
                    )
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