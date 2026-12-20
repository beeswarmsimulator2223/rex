-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.RegisterPasskey
-- Decompile time: 11.58 ms

local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Base64 = require(AuthCommon.Utils.Base64)
local Promise = require(Parent.Promise)
local Url = require(Parent.Http).Url
local default = require(Parent.CredentialsProtocol).CredentialsProtocol.default
local Logger = require(Parent.Loggers).Logger
local PasskeyConstants = require(AuthCommon.Common.PasskeyConstants)
local FFlagEmitPasskeyRegistrationSourceOnFinish = (require(Parent.SharedFlags)).FFlagEmitPasskeyRegistrationSourceOnFinish
local FFlagPasskeyRegistrationTimeoutGuard = require(AuthCommon.Flags.FFlagPasskeyRegistrationTimeoutGuard)

local function getFinishRegistrationUrl() -- Line: 20; upvalues: Url (val)
    return string.format("%sv1/passkey/FinishRegistration", Url.AUTH_URL)
end

local function finishPasskeyRegistration(a1, a2)
    -- Line: 24
    -- upvalues: Url (val), Promise (val), HttpService (val), PasskeyConstants (val)
    -- types: a2: string
    return (a1(
        string.format("%sv1/passkey/FinishRegistration", Url.AUTH_URL),
        "POST",
        {postBody = a2}
    )):andThen(
        function(a1) -- Line: 25; upvalues: Promise (upval)
            return Promise.resolve(a1)
        end,
        function(a1) -- Line: 27; upvalues: HttpService (upval), Promise (upval), PasskeyConstants (upval)
            return Promise.reject({
                body = if type(a1) ~= "table" then nil else HttpService:JSONEncode(a1),
                name = PasskeyConstants.BACKEND_CREATION_ERROR_NAME,
                source = PasskeyConstants.FINISH_STEP,
            })
        end
    )
end

local function getStartRegistrationUrl(a1) -- Line: 38; upvalues: Url (val); types: a1: string?
    local v1 = string.format("%sv1/passkey/StartRegistration", Url.AUTH_URL)

    if a1 then
        return string.format("%s?flow=%s", v1, a1)
    end

    return v1
end

local function startPasskeyRegistration(a1, a2, a3)
    -- Line: 54
    -- upvalues: HttpService (val), Url (val), Promise (val), PasskeyConstants (val)
    -- types: a2: string?, a3: boolean?
    local v1 = {postBody = HttpService:JSONEncode({isSilentUpgrade = a3})}
    local v2 = string.format("%sv1/passkey/StartRegistration", Url.AUTH_URL)

    return (a1(if not a2 then v2 else string.format("%s?flow=%s", v2, a2), "POST", v1, a3)):andThen(
        function(a1) -- Line: 70; upvalues: Promise (upval)
            return Promise.resolve(a1[1])
        end,
        function(a1) -- Line: 73; upvalues: HttpService (upval), Promise (upval), PasskeyConstants (upval)
            return Promise.reject({
                body = if type(a1) ~= "table" then nil else HttpService:JSONEncode(a1),
                name = PasskeyConstants.BACKEND_CREATION_ERROR_NAME,
                source = PasskeyConstants.START_STEP,
            })
        end
    )
end

return function(a1, a2, a3, a4)
    -- Line: 85
    -- upvalues: startPasskeyRegistration (val), HttpService (val), UserInputService (val), Base64 (val), default (val)
    -- upvalues: FFlagPasskeyRegistrationTimeoutGuard (val), Promise (val), PasskeyConstants (val), Logger (val)
    -- upvalues: FFlagEmitPasskeyRegistrationSourceOnFinish (val), finishPasskeyRegistration (val)
    -- types: a2: string?, a3: boolean?, a4: string?
    return (startPasskeyRegistration(a1, a2, a3)):andThen(
        function(a1_2)
            -- Line: 91
            -- upvalues: HttpService (upval), a3 (val), UserInputService (upval), Base64 (upval), default (upval)
            -- upvalues: FFlagPasskeyRegistrationTimeoutGuard (upval), Promise (upval), PasskeyConstants (upval)
            -- upvalues: Logger (upval), FFlagEmitPasskeyRegistrationSourceOnFinish (upval), a4 (val)
            -- upvalues: finishPasskeyRegistration (upval), a1 (val)
            local v1 = HttpService:JSONDecode(a1_2.creationOptions)
            local sessionId = a1_2.sessionId
            local v2 = tonumber(v1.publicKey.timeout)
            v1.keyType = "platform"
            v1.deviceBoundOnly = true
            v1.isSilentPasskeyUpgrade = a3

            if (UserInputService:GetPlatform()) ~= Enum.Platform.Android then
                v1.publicKey.challenge = Base64.FromUrlSafeBase64(v1.publicKey.challenge)
                v1.publicKey.user.id = Base64.FromUrlSafeBase64(v1.publicKey.user.id)
            end

            local v3 = HttpService:JSONEncode(v1)

            return (default:registerCredentials(default.CredentialsTypes.FIDO2, v3, v2 / 1000)):andThen(
                function(a1_2)
                    -- Line: 110
                    -- upvalues: FFlagPasskeyRegistrationTimeoutGuard (upval), Promise (upval), PasskeyConstants (upval)
                    -- upvalues: HttpService (upval), Logger (upval), Base64 (upval), sessionId (val)
                    -- upvalues: FFlagEmitPasskeyRegistrationSourceOnFinish (upval), a4 (upval)
                    -- upvalues: finishPasskeyRegistration (upval), a1 (upval)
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

                        return finishPasskeyRegistration(
                            a1,
                            (HttpService:JSONEncode({
                                credentialNickname = "Passkey",
                                sessionId = sessionId,
                                attestationResponse = HttpService:JSONEncode(v1),
                                source = if not FFlagEmitPasskeyRegistrationSourceOnFinish then nil else a4,
                            }))
                        )
                    end

                    return Promise.reject({
                        body = "Null resultTable",
                        name = PasskeyConstants.USER_OS_DIALOG_ERROR_NAME,
                        source = PasskeyConstants.CREDENTIALS_PROTOCOL_REGISTER_CREDENTIALS_EMPTY_RESPONSE,
                    })
                end,
                function(a1) -- Line: 154; upvalues: Promise (upval), PasskeyConstants (upval)
                    return Promise.reject({
                        body = a1,
                        name = PasskeyConstants.USER_OS_DIALOG_ERROR_NAME,
                        source = PasskeyConstants.CREDENTIALS_PROTOCOL_REGISTER_CREDENTIALS_OTHER_ERR,
                    })
                end
            )
        end,
        function(a1) -- Line: 161; upvalues: Promise (upval), PasskeyConstants (upval)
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