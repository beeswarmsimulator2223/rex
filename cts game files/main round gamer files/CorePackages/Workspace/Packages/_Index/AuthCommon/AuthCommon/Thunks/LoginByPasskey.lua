-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.LoginByPasskey
-- Decompile time: 3.73 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local HttpService = game:GetService("HttpService")
local Promise = require(Parent.Promise)
local LoginRequests = require(AuthCommon.Http.Requests.LoginRequests)
local LoginResult = require(AuthCommon.Models.LoginResult)
local LoginErrorCodes = require(AuthCommon.Enums.LoginErrorCodes)
local LoginMethods = require(AuthCommon.Enums.LoginMethods)
local AppStorageUtilities = require(AuthCommon.Utils.AppStorageUtilities)
local FFlagEnableLastLoginMethodTracking = require(Parent.SharedFlags).FFlagEnableLastLoginMethodTracking
local FFlagEnableRecordLogin = require(Parent.SharedFlags).FFlagEnableRecordLogin
local Logger = require(Parent.Loggers).Logger
local recordLogin = require(AuthCommon.Utils.recordLogin)

return function(a1, a2, a3)
    -- Line: 19
    -- upvalues: LoginRequests (val), LoginResult (val), FFlagEnableLastLoginMethodTracking (val)
    -- upvalues: AppStorageUtilities (val), LoginMethods (val), FFlagEnableRecordLogin (val), recordLogin (val)
    -- upvalues: Logger (val), HttpService (val), LoginErrorCodes (val), Promise (val)
    return function(a1_2)
        -- Line: 20
        -- upvalues: LoginRequests (upval), a1 (val), a2 (val), a3 (val), LoginResult (upval)
        -- upvalues: FFlagEnableLastLoginMethodTracking (upval), AppStorageUtilities (upval), LoginMethods (upval)
        -- upvalues: FFlagEnableRecordLogin (upval), recordLogin (upval), Logger (upval), HttpService (upval)
        -- upvalues: LoginErrorCodes (upval), Promise (upval)
        return (LoginRequests.logByPasskey(a1, a2, a3)):andThen(
            function(a1)
                -- Line: 21
                -- upvalues: LoginResult (upval), FFlagEnableLastLoginMethodTracking (upval)
                -- upvalues: AppStorageUtilities (upval), LoginMethods (upval), FFlagEnableRecordLogin (upval)
                -- upvalues: recordLogin (upval)
                assert(a1, "no login attempt result")
                assert(#a1 == 1, "no result or more than one result")

                local u16 = LoginResult.fromJsonData(a1[1])
                assert(u16, "result invalid")

                if FFlagEnableLastLoginMethodTracking then
                    AppStorageUtilities.setLastSuccessfulSignInMethod(LoginMethods.Passkey)
                end

                if FFlagEnableRecordLogin then
                    pcall(function() -- Line: 30; upvalues: recordLogin (upval), u16 (val), LoginMethods (upval)
                        recordLogin(u16, LoginMethods.Passkey, u16.user.name)
                    end)
                end

                return u16
            end,
            function(a1)
                -- Line: 36
                -- upvalues: Logger (upval), HttpService (upval), LoginErrorCodes (upval), Promise (upval)
                Logger:error("Error logging in by passkey. Error: {}", a1.Body)

                local v1 = HttpService:JSONDecode(a1.Body)
                local code = v1.errors[1].code
                local v2 = "Authentication.Login.Response.SomethingWentWrong"
                local errors = v1
                    and v1.errors and v1.errors[1] and v1.errors[1].userFacingMessage

                if code == LoginErrorCodes.IncorrectCValueOrPassword then
                    v2 = "Authentication.Login.Response.InvalidPasskeyCredential"
                end

                return Promise.reject({errorCode = code, errorKey = v2, userFacingMessage = errors})
            end
        )
    end
end