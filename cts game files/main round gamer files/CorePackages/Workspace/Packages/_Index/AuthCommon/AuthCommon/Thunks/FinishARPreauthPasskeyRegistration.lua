-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.FinishARPreauthPasskeyRegistration
-- Decompile time: 3.20 ms

local HttpService = game:GetService("HttpService")
local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Base64 = require(AuthCommon.Utils.Base64)
local Promise = require(Parent.Promise)
local Url = require(Parent.Http).Url
local PasskeyConstants = require(AuthCommon.Common.PasskeyConstants)
local FFlagEmitPasskeyRegistrationSourceOnFinish = (require(Parent.SharedFlags)).FFlagEmitPasskeyRegistrationSourceOnFinish

local function getFinishRegistrationUrl() -- Line: 15; upvalues: Url (val)
    return string.format("%sv1/passkey/finish-ar-preauth-registration", Url.AUTH_URL)
end

local function finishARPreauthPasskeyRegistration(a1, a2)
    -- Line: 19
    -- upvalues: Url (val), Promise (val), HttpService (val), PasskeyConstants (val)
    return (a1(
        string.format("%sv1/passkey/finish-ar-preauth-registration", Url.AUTH_URL),
        "POST",
        {postBody = a2}
    )):andThen(
        function(a1) -- Line: 20; upvalues: Promise (upval)
            return Promise.resolve(a1)
        end,
        function(a1) -- Line: 22; upvalues: HttpService (upval), Promise (upval), PasskeyConstants (upval)
            return Promise.reject({
                body = if type(a1) ~= "table" then nil else HttpService:JSONEncode(a1),
                name = PasskeyConstants.BACKEND_CREATION_ERROR_NAME,
            })
        end
    )
end

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 28
    -- upvalues: HttpService (val), Base64 (val), FFlagEmitPasskeyRegistrationSourceOnFinish (val)
    -- upvalues: finishARPreauthPasskeyRegistration (val)
    local v1 = HttpService:JSONDecode(a5)
    v1.id = Base64.ToUrlSafeBase64(v1.id)
    v1.rawId = Base64.ToUrlSafeBase64(v1.rawId)
    v1.response.attestationObject = Base64.ToUrlSafeBase64(v1.response.attestationObject)
    v1.response.clientDataJSON = Base64.ToUrlSafeBase64(v1.response.clientDataJSON)

    return finishARPreauthPasskeyRegistration(
        a1,
        (HttpService:JSONEncode({
            recoverySession = a2,
            passkeySessionId = a3,
            passkeyRegistrationResponse = HttpService:JSONEncode(v1),
            userId = a4,
            isPostRecovery = a6,
            source = if not FFlagEmitPasskeyRegistrationSourceOnFinish then nil else a7,
        }))
    )
end