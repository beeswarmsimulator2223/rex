-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.LoginByCode
-- Decompile time: 9.07 ms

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
local LoggingProtocol = require(Parent.LoggingProtocol)
local LoginByUsernameSSOErrorsTelemetry = require(AuthCommon.Utils.LoginByUsernameSSOErrorsTelemetry)
local GetLoginByUsernameErrorMessage = require(AuthCommon.Utils.GetLoginByUsernameErrorMessage)
local LoginMethods = require(AuthCommon.Enums.LoginMethods)
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)
local recordLogin = require(AuthCommon.Utils.recordLogin)
local getAppFeaturePolicies = require(Parent.UniversalAppPolicy).getAppFeaturePolicies
local GetDxBlob = require(AuthCommon.Utils.GetDxBlob)
local GetCaptchaDataJson = require(AuthCommon.Utils.GetCaptchaDataJson)
local GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin = require(Parent.SharedFlags).GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin
local FFlagEnableLastLoginMethodTracking = require(Parent.SharedFlags).FFlagEnableLastLoginMethodTracking
local FFlagEnableRecordLogin = require(Parent.SharedFlags).FFlagEnableRecordLogin
local u99 = game:DefineFastFlag("EnableIllegalChildAccountLinkingErrorMessageOnLoginByCode", false)
local FFlagEnableQuickLoginNetworkChangedError = require(AuthCommon.Flags.FFlagEnableQuickLoginNetworkChangedError)

local function loginRequest(a1, a2, a3, a4, a5)
    -- Line: 36
    -- upvalues: getAppFeaturePolicies (val), LoginRequests (val)
    if getAppFeaturePolicies().getUseSingleSignOn() then
        return LoginRequests.singleSignOnConnectWithCode(a1, a2, a3)
    end

    return LoginRequests.loginWithCode(a1, a2, a3, a4, a5)
end

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 45
    -- upvalues: getAppFeaturePolicies (val), LoginRequests (val), LoginResult (val)
    -- upvalues: FFlagEnableLastLoginMethodTracking (val), AppStorageUtilities (val), LoginMethods (val)
    -- upvalues: FFlagEnableRecordLogin (val), recordLogin (val), HttpService (val), LoginErrorCodes (val)
    -- upvalues: GetDxBlob (val), GetCaptchaDataJson (val), AppPage (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val), GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin (val)
    -- upvalues: u99 (val), FFlagEnableQuickLoginNetworkChangedError (val), GetLoginByUsernameErrorMessage (val)
    -- upvalues: LoggingProtocol (val), LoginByUsernameSSOErrorsTelemetry (val), Promise (val)
    return function(a1_2)
        -- Line: 54
        -- upvalues: getAppFeaturePolicies (upval), a1 (val), a2 (val), a3 (val), a5 (val), a7 (val)
        -- upvalues: LoginRequests (upval), LoginResult (upval), FFlagEnableLastLoginMethodTracking (upval)
        -- upvalues: AppStorageUtilities (upval), LoginMethods (upval), FFlagEnableRecordLogin (upval)
        -- upvalues: recordLogin (upval), HttpService (upval), LoginErrorCodes (upval), GetDxBlob (upval)
        -- upvalues: GetCaptchaDataJson (upval), AppPage (upval), a4 (val), FFlagSignalsNavP3Dispatch (upval)
        -- upvalues: NavigationCommands (upval), NavigateDown (upval)
        -- upvalues: GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin (upval), u99 (upval)
        -- upvalues: FFlagEnableQuickLoginNetworkChangedError (upval), GetLoginByUsernameErrorMessage (upval)
        -- upvalues: LoggingProtocol (upval), LoginByUsernameSSOErrorsTelemetry (upval), Promise (upval), a6 (val)
        local u4 = getAppFeaturePolicies().getUseSingleSignOn()
        local v1 = a2

        return (if not getAppFeaturePolicies().getUseSingleSignOn() then LoginRequests.loginWithCode(a1, v1, a3, a5, a7) else LoginRequests.singleSignOnConnectWithCode(a1, v1, a3)):andThen(
            function(a1)
                -- Line: 57
                -- upvalues: LoginResult (upval), FFlagEnableLastLoginMethodTracking (upval)
                -- upvalues: AppStorageUtilities (upval), LoginMethods (upval), FFlagEnableRecordLogin (upval)
                -- upvalues: recordLogin (upval)
                assert(a1, "no login attempt result")
                assert(#a1 == 1, "no result or more than one result")
                assert(LoginResult.fromJsonData(a1[1]), "result invalid")

                if FFlagEnableLastLoginMethodTracking then
                    AppStorageUtilities.setLastSuccessfulSignInMethod(LoginMethods.QuickLogin)
                end

                local u30 = LoginResult.fromJsonData(a1[1])

                if FFlagEnableRecordLogin then
                    pcall(function() -- Line: 66; upvalues: recordLogin (upval), u30 (val), LoginMethods (upval)
                        recordLogin(u30, LoginMethods.QuickLogin, u30.user.name)
                    end)
                end

                return u30
            end,
            function(a1)
                -- Line: 72
                -- upvalues: HttpService (upval), LoginErrorCodes (upval), GetDxBlob (upval), GetCaptchaDataJson (upval)
                -- upvalues: AppPage (upval), a4 (upval), a2 (upval), FFlagSignalsNavP3Dispatch (upval)
                -- upvalues: NavigationCommands (upval), a1_2 (val), NavigateDown (upval)
                -- upvalues: GetFFlagLuaAppUsingSecurityQuestionsForLuaLogin (upval), u99 (upval)
                -- upvalues: FFlagEnableQuickLoginNetworkChangedError (upval), u4 (val)
                -- upvalues: GetLoginByUsernameErrorMessage (upval), LoggingProtocol (upval)
                -- upvalues: LoginByUsernameSSOErrorsTelemetry (upval), Promise (upval), a6 (upval)
                local v1
                local v2 = HttpService:JSONDecode(a1.Body)
                local errors = v2
                    and v2.errors and v2.errors[1] and v2.errors[1].code
                local v3 = nil
                local v4 = nil
                local errors_2 = v2
                    and v2.errors and v2.errors[1] and v2.errors[1].userFacingMessage

                if errors == LoginErrorCodes.Captcha then
                    GetDxBlob(v2)

                    local v5, v6 = GetCaptchaDataJson(v2)
                    v5 = {
                        detail = "",
                        name = AppPage.CaptchaNative,
                        extraProps = {
                            captchaType = "login",
                            cvalueType = "authToken",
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
                    if not u99 then
                        if FFlagEnableQuickLoginNetworkChangedError
                            and errors == LoginErrorCodes.NetworkChanged then
                            v4 = "Authentication.CrossDevice.Label.InvalidLocationError"
                        end
                    elseif errors == LoginErrorCodes.IllegalChildAccountLinking then
                        v4 = "Authentication.Login.LinkIllegalChildAccountLinking"
                    elseif FFlagEnableQuickLoginNetworkChangedError and errors == LoginErrorCodes.NetworkChanged then
                        v4 = "Authentication.CrossDevice.Label.InvalidLocationError"
                    end
                elseif errors == LoginErrorCodes.SecurityQuestions then
                    v4 = "Authentication.Login.Response.SomethingWentWrong"

                    if v2.errors[1].fieldData then
                        v1 = HttpService:JSONDecode(v2.errors[1].fieldData)

                        if v1.sessionId and v1.userId then
                            v3 = v1
                            v4 = nil
                        end
                    end
                elseif not u99 then
                    if FFlagEnableQuickLoginNetworkChangedError and errors == LoginErrorCodes.NetworkChanged then
                        v4 = "Authentication.CrossDevice.Label.InvalidLocationError"
                    end
                elseif errors == LoginErrorCodes.IllegalChildAccountLinking then
                    v4 = "Authentication.Login.LinkIllegalChildAccountLinking"
                elseif FFlagEnableQuickLoginNetworkChangedError and errors == LoginErrorCodes.NetworkChanged then
                    v4 = "Authentication.CrossDevice.Label.InvalidLocationError"
                end

                if u4 then
                    warn("Login ErrorCode:", errors)

                    v4 = GetLoginByUsernameErrorMessage(errors)
                    v1 = if type(v4) ~= "table" then v4 else v4[1]

                    LoggingProtocol.default:logRobloxTelemetryEvent(
                        LoginByUsernameSSOErrorsTelemetry,
                        nil,
                        {ssoErrorCode = errors, msgShown = v1}
                    )
                end

                return Promise.reject({
                    errorKey = v4,
                    errorCode = errors,
                    securityQuestionsData = v3,
                    securityQuestionsCallback = a6,
                    userFacingMessage = errors_2,
                })
            end
        )
    end
end