-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CredentialsProtocol.CredentialsProtocol.CredentialsProtocol
-- Decompile time: 19.37 ms

local HttpService = game:GetService("HttpService")
local Parent = script.Parent.Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local t = require(Parent.t)
local Promise = require(Parent.Promise)

require(script.Parent.CredentialsProtocolTypes)

local Constants = require(script.Parent.Constants)
local normalizeUnifiedGetCredentialsResponse = require(script.Parent.normalizeUnifiedGetCredentialsResponse)
local FFlagLuaAppNormalizeUnifiedPasskeyResponse = require(script.Parent.Flags.FFlagLuaAppNormalizeUnifiedPasskeyResponse)
local FFlagCacheCredentialsProtocolIsAvailable = require(script.Parent.Flags.FFlagCacheCredentialsProtocolIsAvailable)
local CredentialsTypes = Constants.CredentialsTypes

local function isNativeIsAvailableReply(a1) -- Line: 46
    local v1 = true

    if a1.isAvailable == nil then
        v1 = true

        if a1.FIDO2 == nil then
            v1 = true

            if a1.password == nil then
                v1 = true

                if a1.iosKeychainPassword == nil then
                    v1 = a1.keystore ~= nil
                end
            end
        end
    end

    return v1
end

local v1 = t.strictInterface({
    keyType = t.optional(t.string),
    publicKey = t.interface({
        challenge = t.string,
        timeout = t.optional(t.number),
        rpId = t.optional(t.string),
        allowCredentials = t.optional(t.table),
        userVerification = t.optional(t.string),
        attestation = t.optional(t.string),
        extensions = t.optional(t.table),
    }),
    deviceBoundOnly = t.optional(t.boolean),
})
local v2 = {}
v2[CredentialsTypes.FIDO2] = (t.strictInterface({credentialType = t.string, parameters = v1}))
v2[CredentialsTypes.all] = (t.strictInterface({
    FIDO2 = t.optional(v1),
    password = t.optional(
        t.strictInterface({username = t.optional(t.string)})
    ),
}))
v2[CredentialsTypes.iosKeychainPassword] = (t.strictInterface({
    credentialType = t.string,
    parameters = t.interface({server = t.optional(t.string)}),
}))
v2[CredentialsTypes.keystore] = (t.strictInterface({
    credentialType = t.string,
    parameters = t.interface({server = t.optional(t.string), key = t.optional(t.string)}),
}))
local v3 = t.strictInterface({
    id = t.optional(t.string),
    rawId = t.optional(t.string),
    type = t.optional(t.string),
    response = t.interface({
        authenticatorData = t.string,
        clientDataJSON = t.string,
        signature = t.string,
        userHandle = t.optional(t.string),
    }),
    errorCode = t.optional(t.string),
    errorMsg = t.optional(t.string),
})
local v4 = t.strictInterface({
    credentialType = t.string,
    response = t.union(
        v3,
        t.strictInterface({
            username = t.optional(t.string),
            password = t.optional(t.string),
            errorCode = t.optional(t.string),
            errorMsg = t.optional(t.string),
        })
    ),
})
local v5 = {[CredentialsTypes.FIDO2] = v3}
local all_2 = CredentialsTypes.all
v5[all_2] = if not FFlagLuaAppNormalizeUnifiedPasskeyResponse then v4 else t.union(v4, v3)
v5[CredentialsTypes.iosKeychainPassword] = (t.array(
    t.strictInterface({
        experimentGroup = t.optional(t.string),
        username = t.optional(t.string),
        userId = t.optional(t.string),
        password = t.optional(t.string),
        errorCode = t.optional(t.string),
        errorMsg = t.optional(t.string),
    })
))
v5[CredentialsTypes.keystore] = (t.array(
    t.strictInterface({
        experimentGroup = t.optional(t.string),
        username = t.optional(t.string),
        userId = t.optional(t.string),
        password = t.optional(t.string),
        errorCode = t.optional(t.string),
        errorMsg = t.optional(t.string),
    })
))
local v6 = {}
v6[CredentialsTypes.FIDO2] = (t.strictInterface({
    credentialType = t.string,
    parameters = t.interface({
        keyType = t.optional(t.string),
        isSilentPasskeyUpgrade = t.optional(t.boolean),
        publicKey = t.interface({
            rp = t.interface({name = t.string, id = t.string}),
            user = t.interface({name = t.string, displayName = t.string, id = t.string}),
            challenge = t.string,
            pubKeyCredParams = t.optional(t.table),
            timeout = t.optional(t.number),
            excludeCredentials = t.optional(t.table),
            authenticationSelection = t.optional(t.table),
            attestation = t.optional(t.string),
            extensions = t.optional(t.table),
        }),
    }),
}))
v6[CredentialsTypes.password] = (t.strictInterface({
    credentialType = t.string,
    parameters = t.strictInterface({username = t.string, password = t.string}),
}))
v6[CredentialsTypes.iosKeychainPassword] = (t.strictInterface({
    credentialType = t.string,
    parameters = t.strictInterface({
        server = t.string,
        username = t.string,
        userId = t.string,
        password = t.string,
        experimentGroup = t.optional(t.string),
    }),
}))
v6[CredentialsTypes.keystore] = (t.strictInterface({
    credentialType = t.string,
    parameters = t.strictInterface({
        server = t.string,
        key = t.optional(t.string),
        username = t.string,
        userId = t.string,
        password = t.string,
        experimentGroup = t.optional(t.string),
    }),
}))
local v7 = {}
v7[CredentialsTypes.FIDO2] = (t.strictInterface({
    id = t.optional(t.string),
    rawId = t.optional(t.string),
    type = t.optional(t.string),
    response = t.interface({clientDataJSON = t.string, attestationObject = t.string}),
    authenticatorAttachment = t.optional(t.string),
    clientExtensionResults = t.optional(t.table),
    errorCode = t.optional(t.string),
    errorMsg = t.optional(t.string),
}))
v7[CredentialsTypes.password] = (t.strictInterface({errorCode = t.optional(t.string), errorMsg = t.optional(t.string)}))
v7[CredentialsTypes.iosKeychainPassword] = (t.strictInterface({errorCode = t.optional(t.string), errorMsg = t.optional(t.string)}))
v7[CredentialsTypes.keystore] = (t.strictInterface({errorCode = t.optional(t.string), errorMsg = t.optional(t.string)}))
local u386 = {CredentialsTypes = CredentialsTypes}
local v8 = {}
v8[CredentialsTypes.FIDO2] = {
    mid = MessageBus.getMessageId("Credentials", "getCredentialsRequest"),
    validateParams = v2[CredentialsTypes.FIDO2],
}
v8[CredentialsTypes.all] = {
    mid = MessageBus.getMessageId("Credentials", "getCredentialsRequest"),
    validateParams = v2[CredentialsTypes.all],
}
v8[CredentialsTypes.iosKeychainPassword] = {
    mid = MessageBus.getMessageId("Credentials", "getCredentialsRequest"),
    validateParams = v2[CredentialsTypes.iosKeychainPassword],
}
v8[CredentialsTypes.keystore] = {
    mid = MessageBus.getMessageId("Credentials", "getCredentialsRequest"),
    validateParams = v2[CredentialsTypes.keystore],
}
u386.GET_CREDENTIALS_REQUEST_DESCRIPTOR = v8
v8 = {}
v8[CredentialsTypes.FIDO2] = {
    mid = MessageBus.getMessageId("Credentials", "getCredentialsResponse"),
    validateParams = v5[CredentialsTypes.FIDO2],
}
v8[CredentialsTypes.all] = {
    mid = MessageBus.getMessageId("Credentials", "getCredentialsResponse"),
    validateParams = v5[CredentialsTypes.all],
}
v8[CredentialsTypes.iosKeychainPassword] = {
    mid = MessageBus.getMessageId("Credentials", "getCredentialsResponse"),
    validateParams = v5[CredentialsTypes.iosKeychainPassword],
}
v8[CredentialsTypes.keystore] = {
    mid = MessageBus.getMessageId("Credentials", "getCredentialsResponse"),
    validateParams = v5[CredentialsTypes.keystore],
}
u386.GET_CREDENTIALS_RESPONSE_DESCRIPTOR = v8
v8 = {}
v8[CredentialsTypes.iosKeychainPassword] = {
    mid = MessageBus.getMessageId("Credentials", "deleteIosKeychainCredentialsRequest"),
    validateParams = t.strictInterface({
        credentialType = t.string,
        parameters = t.strictInterface({server = t.string}),
    }),
}
u386.DELETE_IOS_KEYCHAIN_CREDENTIALS_REQUEST_DESCRIPTOR = v8
v8 = {}
v8[CredentialsTypes.keystore] = {
    mid = MessageBus.getMessageId("Credentials", "deleteKeystoreCredentialsRequest"),
    validateParams = t.strictInterface({
        credentialType = t.string,
        parameters = t.strictInterface({server = t.string, key = t.optional(t.string)}),
    }),
}
u386.DELETE_KEYSTORE_CREDENTIALS_REQUEST_DESCRIPTOR = v8
v8 = {}
v8[CredentialsTypes.iosKeychainPassword] = {
    mid = MessageBus.getMessageId("Credentials", "deleteIosKeychainCredentialsResponse"),
    validateParams = t.strictInterface({
        credentialType = t.string,
        response = t.array(
            t.strictInterface({
                errorCode = t.optional(t.string),
                errorMsg = t.optional(t.string),
            })
        ),
    }),
}
u386.DELETE_IOS_KEYCHAIN_CREDENTIALS_RESPONSE_DESCRIPTOR = v8
v8 = {}
v8[CredentialsTypes.keystore] = {
    mid = MessageBus.getMessageId("Credentials", "deleteKeystoreCredentialsResponse"),
    validateParams = t.strictInterface({
        credentialType = t.string,
        response = t.array(
            t.strictInterface({
                errorCode = t.optional(t.string),
                errorMsg = t.optional(t.string),
            })
        ),
    }),
}
u386.DELETE_KEYSTORE_CREDENTIALS_RESPONSE_DESCRIPTOR = v8
v8 = {}
v8[CredentialsTypes.FIDO2] = {
    mid = MessageBus.getMessageId("Credentials", "registerCredentialsRequest"),
    validateParams = v6[CredentialsTypes.FIDO2],
}
v8[CredentialsTypes.password] = {
    mid = MessageBus.getMessageId("Credentials", "registerCredentialsRequest"),
    validateParams = v6[CredentialsTypes.password],
}
v8[CredentialsTypes.iosKeychainPassword] = {
    mid = MessageBus.getMessageId("Credentials", "registerCredentialsRequest"),
    validateParams = v6[CredentialsTypes.iosKeychainPassword],
}
v8[CredentialsTypes.keystore] = {
    mid = MessageBus.getMessageId("Credentials", "registerCredentialsRequest"),
    validateParams = v6[CredentialsTypes.keystore],
}
u386.REGISTER_CREDENTIALS_REQUEST_DESCRIPTOR = v8
v8 = {}
v8[CredentialsTypes.FIDO2] = {
    mid = MessageBus.getMessageId("Credentials", "registerCredentialsResponse"),
    validateParams = v7[CredentialsTypes.FIDO2],
}
v8[CredentialsTypes.password] = {
    mid = MessageBus.getMessageId("Credentials", "registerCredentialsResponse"),
    validateParams = v7[CredentialsTypes.password],
}
v8[CredentialsTypes.iosKeychainPassword] = {
    mid = MessageBus.getMessageId("Credentials", "registerCredentialsResponse"),
    validateParams = v7[CredentialsTypes.iosKeychainPassword],
}
v8[CredentialsTypes.keystore] = {
    mid = MessageBus.getMessageId("Credentials", "registerCredentialsResponse"),
    validateParams = v7[CredentialsTypes.keystore],
}
u386.REGISTER_CREDENTIALS_RESPONSE_DESCRIPTOR = v8
u386.IS_AVAILABLE_REQUEST_DESCRIPTOR = {
    mid = MessageBus.getMessageId("Credentials", "isAvailableRequest"),
    validateParams = t.strictInterface({credentialType = t.optional(t.valueOf(CredentialsTypes))}),
}
u386.IS_AVAILABLE_RESPONSE_DESCRIPTOR = {
    mid = MessageBus.getMessageId("Credentials", "isAvailableResponse"),
    validateParams = t.strictInterface({
        isAvailable = t.optional(t.boolean),
        supportsDeviceBoundOnly = t.optional(t.boolean),
        FIDO2 = t.optional(
            t.strictInterface({
                isAvailable = t.boolean,
                supportsDeviceBoundOnly = t.boolean,
                supportsSilentPasskeyUpgrade = t.optional(t.boolean),
                supportsPasskeyCreationOnDevice = t.optional(t.boolean),
            })
        ),
        password = t.optional(
            t.strictInterface({isAvailable = t.boolean})
        ),
        iosKeychainPassword = t.optional(
            t.strictInterface({isAvailable = t.boolean})
        ),
        keystore = t.optional(
            t.strictInterface({isAvailable = t.boolean})
        ),
    }),
}
u386.__index = u386

function u386.new() -- Line: 436; upvalues: MessageBus (val), u386 (val)
    return (setmetatable(
        {
            getCredentialsRequestInFlight = false,
            registerCredentialsRequestInFlight = false,
            deleteIosKeychainCredentialsRequestInFlight = false,
            deleteKeystoreCredentialsRequestInFlight = false,
            subscriber = MessageBus.Subscriber.new(),
        },
        u386
    ))
end

function u386.getCredentials(a1, a2, a3, a4)
    -- Line: 450
    -- upvalues: Promise (val), FFlagLuaAppNormalizeUnifiedPasskeyResponse (val), CredentialsTypes (val)
    -- upvalues: normalizeUnifiedGetCredentialsResponse (val), HttpService (val), MessageBus (val)
    -- types: a1: table, a2: string, a3: string, a4: number
    if a1.getCredentialsRequestInFlight then
        return Promise.reject()
    end

    local v1 = Promise.race({
        Promise.new(function(a1_2, a2_2)
            -- Line: 454
            -- upvalues: a1 (val), a2 (val), FFlagLuaAppNormalizeUnifiedPasskeyResponse (upval)
            -- upvalues: CredentialsTypes (upval), normalizeUnifiedGetCredentialsResponse (upval), HttpService (upval)
            a1.subscriber:subscribe(
                a1.GET_CREDENTIALS_RESPONSE_DESCRIPTOR[a2],
                function(a1_3)
                    -- Line: 455
                    -- upvalues: a1 (upval), a2 (upval), FFlagLuaAppNormalizeUnifiedPasskeyResponse (upval)
                    -- upvalues: CredentialsTypes (upval), normalizeUnifiedGetCredentialsResponse (upval)
                    -- upvalues: HttpService (upval), a1_2 (val)
                    local v1 = a2
                    a1.subscriber:unsubscribe(a1.GET_CREDENTIALS_RESPONSE_DESCRIPTOR[v1])

                    a1.getCredentialsRequestInFlight = false
                    local v2 = if not FFlagLuaAppNormalizeUnifiedPasskeyResponse then
                        a1_3
                    else
                        if a2 ~= CredentialsTypes.all then
                            a1_3
                        else
                            normalizeUnifiedGetCredentialsResponse(a1_3)

                    a1_2((HttpService:JSONEncode(v2)))
                end
            )
        end),
        ((Promise.delay(a4)):andThen(function() -- Line: 466; upvalues: a1 (val), a2 (val)
            a1.subscriber:unsubscribe(a1.GET_CREDENTIALS_RESPONSE_DESCRIPTOR[a2])

            a1.getCredentialsRequestInFlight = false
        end)),
    })
    a1.getCredentialsRequestInFlight = true

    if a2 == CredentialsTypes.all then
        MessageBus.publish(a1.GET_CREDENTIALS_REQUEST_DESCRIPTOR[a2], HttpService:JSONDecode(a3))
        return v1
    end

    MessageBus.publish(
        a1.GET_CREDENTIALS_REQUEST_DESCRIPTOR[a2],
        {credentialType = a2, parameters = HttpService:JSONDecode(a3)}
    )

    return v1
end

function u386.registerCredentials(a1, a2, a3, a4)
    -- Line: 492
    -- upvalues: Promise (val), HttpService (val), MessageBus (val)
    -- types: a1: table, a2: string, a3: string, a4: number
    if a1.registerCredentialsRequestInFlight then
        return Promise.reject()
    end

    local v1 = Promise.race({
        Promise.new(function(a1_2, a2_2) -- Line: 500; upvalues: a1 (val), a2 (val), HttpService (upval)
            a1.subscriber:subscribe(
                a1.REGISTER_CREDENTIALS_RESPONSE_DESCRIPTOR[a2],
                function(a1_3) -- Line: 503; upvalues: a1 (upval), a2 (upval), HttpService (upval), a1_2 (val)
                    local v1 = a2
                    a1.subscriber:unsubscribe(a1.REGISTER_CREDENTIALS_RESPONSE_DESCRIPTOR[v1])

                    a1.registerCredentialsRequestInFlight = false
                    a1_2((HttpService:JSONEncode(a1_3)))
                end
            )
        end),
        ((Promise.delay(a4)):andThen(function() -- Line: 511; upvalues: a1 (val), a2 (val)
            a1.subscriber:unsubscribe(a1.REGISTER_CREDENTIALS_RESPONSE_DESCRIPTOR[a2])

            a1.registerCredentialsRequestInFlight = false
        end)),
    })
    a1.registerCredentialsRequestInFlight = true

    MessageBus.publish(
        a1.REGISTER_CREDENTIALS_REQUEST_DESCRIPTOR[a2],
        {credentialType = a2, parameters = HttpService:JSONDecode(a3)}
    )

    return v1
end

function u386.deleteAllCredentialsFromiOSKeychain(a1, a2, a3, a4)
    -- Line: 528
    -- upvalues: Promise (val), HttpService (val), MessageBus (val)
    -- types: a1: table, a2: string, a3: string, a4: number
    if a1.deleteIosKeychainCredentialsRequestInFlight then
        return Promise.reject()
    end

    local v1 = Promise.race({
        Promise.new(function(a1_2, a2_2) -- Line: 536; upvalues: a1 (val), a2 (val), HttpService (upval)
            a1.subscriber:subscribe(
                a1.DELETE_IOS_KEYCHAIN_CREDENTIALS_RESPONSE_DESCRIPTOR[a2],
                function(a1_3) -- Line: 539; upvalues: a1 (upval), a2 (upval), HttpService (upval), a1_2 (val)
                    local v1 = a2
                    a1.subscriber:unsubscribe(a1.DELETE_IOS_KEYCHAIN_CREDENTIALS_RESPONSE_DESCRIPTOR[v1])

                    a1.deleteIosKeychainCredentialsRequestInFlight = false
                    a1_2((HttpService:JSONEncode(a1_3)))
                end
            )
        end),
        ((Promise.delay(a4)):andThen(function() -- Line: 547; upvalues: a1 (val), a2 (val)
            a1.subscriber:unsubscribe(a1.DELETE_IOS_KEYCHAIN_CREDENTIALS_RESPONSE_DESCRIPTOR[a2])

            a1.deleteIosKeychainCredentialsRequestInFlight = false
        end)),
    })
    a1.deleteIosKeychainCredentialsRequestInFlight = true

    MessageBus.publish(
        a1.DELETE_IOS_KEYCHAIN_CREDENTIALS_REQUEST_DESCRIPTOR[a2],
        {credentialType = a2, parameters = HttpService:JSONDecode(a3)}
    )

    return v1
end

function u386.deleteAllCredentialsFromKeystore(a1, a2, a3, a4)
    -- Line: 566
    -- upvalues: Promise (val), HttpService (val), MessageBus (val)
    -- types: a1: table, a2: string, a3: string, a4: number
    if a1.deleteKeystoreCredentialsRequestInFlight then
        return Promise.reject()
    end

    local v1 = Promise.race({
        Promise.new(function(a1_2, a2_2) -- Line: 574; upvalues: a1 (val), a2 (val), HttpService (upval)
            a1.subscriber:subscribe(
                a1.DELETE_KEYSTORE_CREDENTIALS_RESPONSE_DESCRIPTOR[a2],
                function(a1_3) -- Line: 577; upvalues: a1 (upval), a2 (upval), HttpService (upval), a1_2 (val)
                    local v1 = a2
                    a1.subscriber:unsubscribe(a1.DELETE_KEYSTORE_CREDENTIALS_RESPONSE_DESCRIPTOR[v1])

                    a1.deleteKeystoreCredentialsRequestInFlight = false
                    a1_2((HttpService:JSONEncode(a1_3)))
                end
            )
        end),
        ((Promise.delay(a4)):andThen(function() -- Line: 585; upvalues: a1 (val), a2 (val)
            a1.subscriber:unsubscribe(a1.DELETE_KEYSTORE_CREDENTIALS_RESPONSE_DESCRIPTOR[a2])

            a1.deleteKeystoreCredentialsRequestInFlight = false
        end)),
    })
    a1.deleteKeystoreCredentialsRequestInFlight = true

    MessageBus.publish(
        a1.DELETE_KEYSTORE_CREDENTIALS_REQUEST_DESCRIPTOR[a2],
        {credentialType = a2, parameters = HttpService:JSONDecode(a3)}
    )

    return v1
end

function u386:sendIsAvailableRequest(a2, a3)
    -- Line: 607
    -- upvalues: Promise (val), MessageBus (val)
    -- types: self: table, a2: string, a3: number
    local v1 = Promise.race({
        Promise.new(function(a1, a2) -- Line: 612; upvalues: self (val)
            self.subscriber:subscribe(
                self.IS_AVAILABLE_RESPONSE_DESCRIPTOR,
                function(a1_2) -- Line: 613; upvalues: self (upval), a1 (val)
                    self.subscriber:unsubscribe(self.IS_AVAILABLE_RESPONSE_DESCRIPTOR)
                    a1(a1_2)
                end
            )
        end),
        ((Promise.delay(a3)):andThen(function() -- Line: 618; upvalues: self (val), Promise (upval)
            self.subscriber:unsubscribe(self.IS_AVAILABLE_RESPONSE_DESCRIPTOR)
            return Promise.resolve({})
        end)),
    })
    MessageBus.publish(
        self.IS_AVAILABLE_REQUEST_DESCRIPTOR,
        {credentialType = a2}
    )

    return v1
end

function u386.isAvailable(a1, a2, a3)
    -- Line: 639
    -- upvalues: FFlagCacheCredentialsProtocolIsAvailable (val), Promise (val)
    -- types: a1: table, a2: string, a3: number
    if not FFlagCacheCredentialsProtocolIsAvailable then
        return a1:sendIsAvailableRequest(a2, a3)
    end

    local isAvailableCache = a1.isAvailableCache

    if isAvailableCache ~= nil and os.clock() - isAvailableCache.clock < 30 then
        return Promise.resolve(isAvailableCache.result)
    end

    if a1.isAvailableRequest ~= nil then
        return a1.isAvailableRequest
    end

    local v1 = a1:sendIsAvailableRequest(a2, a3)
    a1.isAvailableRequest = v1

    return (v1:andThen(function(a1_2) -- Line: 662; upvalues: a1 (val)
        a1.isAvailableRequest = nil
        local v1 = true

        if a1_2.isAvailable == nil then
            v1 = true

            if a1_2.FIDO2 == nil then
                v1 = true

                if a1_2.password == nil then
                    v1 = true

                    if a1_2.iosKeychainPassword == nil then
                        v1 = a1_2.keystore ~= nil
                    end
                end
            end
        end

        if v1 then
            a1.isAvailableCache = {result = a1_2, clock = os.clock()}
        end

        return a1_2
    end)):catch(function(a1_2) -- Line: 669; upvalues: a1 (val), Promise (upval)
        a1.isAvailableRequest = nil
        return Promise.reject(a1_2)
    end)
end

u386.default = u386.new()

return u386