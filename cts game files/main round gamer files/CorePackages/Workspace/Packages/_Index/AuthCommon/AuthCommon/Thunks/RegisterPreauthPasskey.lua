-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.RegisterPreauthPasskey
-- Decompile time: 6.62 ms

local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Base64 = require(AuthCommon.Utils.Base64)
local Promise = require(Parent.Promise)
local Url = require(Parent.Http).Url
local default = require(Parent.CredentialsProtocol).CredentialsProtocol.default
local Logger = require(Parent.Loggers).Logger
local FFlagPasskeyRegistrationTimeoutGuard = require(AuthCommon.Flags.FFlagPasskeyRegistrationTimeoutGuard)
local PasskeyConstants = require(AuthCommon.Common.PasskeyConstants)

local function getStartPreauthRegistrationUrl() -- Line: 20; upvalues: Url (val)
    return string.format("%sv1/passkey/start-preauth-registration", Url.AUTH_URL)
end

local function startPreauthPasskeyRegistration(a1, a2)
    -- Line: 24
    -- upvalues: HttpService (val), Url (val), Promise (val), PasskeyConstants (val)
    -- types: a2: string?
    local v1 = HttpService:JSONEncode({username = a2})
    return (a1(
        string.format("%sv1/passkey/start-preauth-registration", Url.AUTH_URL),
        "POST",
        {postBody = v1}
    )):andThen(
        function(a1) -- Line: 29; upvalues: Promise (upval)
            return Promise.resolve(a1[1])
        end,
        function(a1) -- Line: 31; upvalues: HttpService (upval), Promise (upval), PasskeyConstants (upval)
            return Promise.reject({
                body = if type(a1) ~= "table" then nil else HttpService:JSONEncode(a1),
                name = PasskeyConstants.BACKEND_CREATION_ERROR_NAME,
                source = PasskeyConstants.START_STEP,
            })
        end
    )
end

return function(a1, a2)
    -- Line: 42
    -- upvalues: startPreauthPasskeyRegistration (val), HttpService (val), PasskeyConstants (val)
    -- upvalues: UserInputService (val), Base64 (val), default (val), FFlagPasskeyRegistrationTimeoutGuard (val)
    -- upvalues: Promise (val), Logger (val)
    -- types: a2: string?
    return (startPreauthPasskeyRegistration(a1, a2)):andThen(
        function(a1)
            -- Line: 43
            -- upvalues: HttpService (upval), PasskeyConstants (upval), UserInputService (upval), Base64 (upval)
            -- upvalues: default (upval), FFlagPasskeyRegistrationTimeoutGuard (upval), Promise (upval), Logger (upval)
            local v1 = HttpService:JSONDecode(a1.creationOptions)
            local v2 = tonumber(v1.publicKey.timeout)
            v1.keyType = PasskeyConstants.PLATFORM
            v1.deviceBoundOnly = true

            if (UserInputService:GetPlatform()) ~= Enum.Platform.Android then
                v1.publicKey.challenge = Base64.FromUrlSafeBase64(v1.publicKey.challenge)
                v1.publicKey.user.id = Base64.FromUrlSafeBase64(v1.publicKey.user.id)
            end

            local v3 = HttpService:JSONEncode(v1)

            return (default:registerCredentials(default.CredentialsTypes.FIDO2, v3, v2 / PasskeyConstants.PASSKEY_TIMEOUT_DURATION)):andThen(
                function(a1_2)
                    -- Line: 62
                    -- upvalues: FFlagPasskeyRegistrationTimeoutGuard (upval), Promise (upval), PasskeyConstants (upval)
                    -- upvalues: HttpService (upval), Logger (upval), Base64 (upval), a1 (val)
                    if FFlagPasskeyRegistrationTimeoutGuard and a1_2 == nil then
                        return Promise.reject({
                            body = "Null result",
                            name = PasskeyConstants.USER_OS_DIALOG_ERROR_NAME,
                            source = PasskeyConstants.CREDENTIALS_PROTOCOL_REGISTER_CREDENTIALS_EMPTY_RESPONSE,
                        })
                    end

                    local v1 = HttpService:JSONDecode(a1_2)

                    if v1 ~= nil and next(v1) ~= nil then
                        if v1.errorCode ~= nil then
                            Logger:warning("Passkey credential signing failed. Error {} ({}) returned.", v1.errorCode, v1.errorMsg)
                            return Promise.reject({
                                body = v1.errorMsg,
                                name = PasskeyConstants.USER_OS_DIALOG_ERROR_NAME,
                                source = PasskeyConstants.CREDENTIALS_PROTOCOL_REGISTER_CREDENTIALS_ERROR_CODE,
                            })
                        end

                        v1.id = Base64.ToUrlSafeBase64(v1.id)
                        v1.rawId = Base64.ToUrlSafeBase64(v1.rawId)
                        v1.response.attestationObject = Base64.ToUrlSafeBase64(v1.response.attestationObject)
                        v1.response.clientDataJSON = Base64.ToUrlSafeBase64(v1.response.clientDataJSON)

                        return Promise.resolve({result = HttpService:JSONEncode(v1), sessionId = a1.sessionId})
                    end

                    return Promise.reject({
                        body = "Null resultTable",
                        name = PasskeyConstants.USER_OS_DIALOG_ERROR_NAME,
                        source = PasskeyConstants.CREDENTIALS_PROTOCOL_REGISTER_CREDENTIALS_EMPTY_RESPONSE,
                    })
                end,
                function(a1) -- Line: 98; upvalues: Promise (upval), PasskeyConstants (upval)
                    return Promise.reject({
                        body = a1,
                        name = PasskeyConstants.USER_OS_DIALOG_ERROR_NAME,
                        source = PasskeyConstants.CREDENTIALS_PROTOCOL_REGISTER_CREDENTIALS_OTHER_ERR,
                    })
                end
            )
        end,
        function(a1) -- Line: 105; upvalues: Promise (upval), PasskeyConstants (upval)
            if type(a1) == "table" and a1.name then
                return Promise.reject(a1)
            end

            return Promise.reject({
                body = a1,
                name = PasskeyConstants.BACKEND_CREATION_ERROR_NAME,
                source = PasskeyConstants.UNKNOWN_BACKEND_ERROR,
            })
        end
    )
end