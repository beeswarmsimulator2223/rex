-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Utils.getPasskeyAssertion
-- Decompile time: 6.08 ms

local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local Base64 = require(AuthCommon.Utils.Base64)
local CredentialsProtocol = require(Parent.CredentialsProtocol)

require(Parent.LuauPolyfill)

local Promise = require(Parent.Promise)
local CredentialsProtocolErrorCodes = CredentialsProtocol.CredentialsProtocolErrorCodes
local CREDENTIALSPROTOCOL_GETCREDENTIALS_DEFAULTTIMEOUT = CredentialsProtocol.Constants.Defaults.CREDENTIALSPROTOCOL_GETCREDENTIALS_DEFAULTTIMEOUT

local function parseCredentialsResult(a1, a2)
    -- Line: 59
    -- upvalues: HttpService (val), CredentialsProtocolErrorCodes (val), Base64 (val)
    -- types: a1: string, a2: string?
    if a2 == nil then
        return {status = "noCredential"}
    end

    local v1 = HttpService:JSONDecode(a2)

    if v1 ~= nil and next(v1) ~= nil then
        if v1.errorCode ~= nil then
            local v2 = CredentialsProtocolErrorCodes.GetCredentialsErrorCodes[tonumber(v1.errorCode) or -1]
                or string.format(CredentialsProtocolErrorCodes.UNMAPPED_ERROR_CODE, (tostring(v1.errorCode)))
            return {
                status = "credentialError",
                errorCode = tostring(v1.errorCode),
                errorMsg = if type(v1.errorMsg) ~= "string" then nil else v1.errorMsg,
                errorName = v2,
                cancelled = v2 == "CANCELLATION_ERROR",
            }
        end

        v1.id = Base64.ToUrlSafeBase64(v1.id)
        v1.rawId = Base64.ToUrlSafeBase64(v1.rawId)
        v1.response.signature = Base64.ToUrlSafeBase64(v1.response.signature)

        if v1.response.userHandle ~= nil then
            v1.response.userHandle = Base64.ToUrlSafeBase64(v1.response.userHandle)
        end

        v1.response.authenticatorData = Base64.ToUrlSafeBase64(v1.response.authenticatorData)
        v1.response.clientDataJSON = Base64.ToUrlSafeBase64(v1.response.clientDataJSON)

        return {status = "asserted", sessionId = a1, credential = v1}
    end

    return {status = "noCredential"}
end

return function(a1)
    -- Line: 99
    -- upvalues: CredentialsProtocol (val), UserInputService (val), Promise (val), HttpService (val)
    -- upvalues: CREDENTIALSPROTOCOL_GETCREDENTIALS_DEFAULTTIMEOUT (val), Base64 (val), parseCredentialsResult (val)
    -- types: a1: table
    local credentialsProtocol = a1.credentialsProtocol

    if not credentialsProtocol then
        credentialsProtocol = CredentialsProtocol.CredentialsProtocol.default
    end

    local platform = a1.platform

    if not platform then
        platform = UserInputService:GetPlatform()
    end

    return Promise.new(function(a1_2)
        -- Line: 104
        -- upvalues: a1 (val), HttpService (upval), CREDENTIALSPROTOCOL_GETCREDENTIALS_DEFAULTTIMEOUT (upval)
        -- upvalues: platform (val), Base64 (upval), credentialsProtocol (val), parseCredentialsResult (upval)
        local function settle(a1) -- Line: 105; upvalues: a1_2 (val); types: a1: table
            a1_2(a1)
        end

        local success, err, u6 = pcall(function() -- Line: 109; upvalues: a1 (upval)
            return a1.startAuthentication():await()
        end)

        if not success then
            a1_2({status = "startFailed"})
            return
        end

        if not err then
            a1_2({
                status = "startFailed",
                errorCode = if typeof(u6) ~= "table" then nil else u6.errorCode,
            })
            return
        end

        local sessionId = if typeof(u6) ~= "table" then nil else u6.sessionId

        if typeof(sessionId) == "string" and sessionId ~= "" then
            local success_2, err_2 = pcall(function()
                -- Line: 129
                -- upvalues: HttpService (upval), u6 (val), CREDENTIALSPROTOCOL_GETCREDENTIALS_DEFAULTTIMEOUT (upval)
                -- upvalues: a1 (upval), platform (upval), Base64 (upval), credentialsProtocol (upval)
                -- upvalues: parseCredentialsResult (upval), sessionId (val), a1_2 (val)
                local v1 = HttpService:JSONDecode(u6.authenticationOptions)
                local v2 = tonumber(v1.publicKey.timeout)
                local v3 = if not v2 then CREDENTIALSPROTOCOL_GETCREDENTIALS_DEFAULTTIMEOUT else v2 / 1000
                v1.keyType = "platform"
                v1.deviceBoundOnly = a1.deviceBoundOnly

                if platform ~= Enum.Platform.Android then
                    local publicKey_2 = v1.publicKey
                    publicKey_2.challenge = Base64.FromUrlSafeBase64(publicKey_2.challenge)

                    if publicKey_2.allowCredentials then
                        for i, v in ipairs(publicKey_2.allowCredentials) do
                            v.id = Base64.FromUrlSafeBase64(v.id)
                        end
                    end
                end

                local v4, v5 = credentialsProtocol:getCredentials(credentialsProtocol.CredentialsTypes.FIDO2, HttpService:JSONEncode(v1), v3):await()

                if v4 then
                    a1_2((parseCredentialsResult(sessionId, v5)))
                    return
                end

                a1_2({status = "failed", error = v5})
            end)

            if not success_2 then
                a1_2({status = "failed", error = err_2})
            end

            return
        end

        a1_2({status = "startFailed"})
    end)
end