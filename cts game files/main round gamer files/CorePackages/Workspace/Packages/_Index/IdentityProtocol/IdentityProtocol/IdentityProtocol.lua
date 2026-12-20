-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IdentityProtocol.IdentityProtocol.IdentityProtocol
-- Decompile time: 5.23 ms

local Parent = script.Parent.Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local Promise = require(Parent.Promise)
local t = require(Parent.t)
local getFFlagLuaIdentityProtocol = require(script.Parent.Flags.getFFlagLuaIdentityProtocol)
local GetFFlagLuaIdentityGetSMSOTP = require(Parent.SharedFlags).GetFFlagLuaIdentityGetSMSOTP
local GetFFlagLuaIdentityGetPhoneNumber = require(Parent.SharedFlags).GetFFlagLuaIdentityGetPhoneNumber
local GetFFlagLuaIdentityVerifySNA = require(Parent.SharedFlags).GetFFlagLuaIdentityVerifySNA

require(script.Parent.IdentityProtocolTypes)

local v1 = t.strictInterface({result = t.optional(t.string)})
local u42 = {}
u42.GET_PHONE_NUMBER_METHOD_REQUEST_DESCRIPTOR = {protocolName = "IdentityProtocol", methodName = "getPhoneNumber", validateParams = t.table}
u42.GET_PHONE_NUMBER_METHOD_RESPONSE_DESCRIPTOR = {protocolName = "IdentityProtocol", methodName = "getPhoneNumber", validateParams = v1}
u42.SUPPORTS_GET_PHONE_NUMBER_METHOD_REQUEST_DESCRIPTOR = {
    protocolName = "IdentityProtocol",
    methodName = "supportsGetPhoneNumber",
    validateParams = t.table,
}
u42.SUPPORTS_GET_PHONE_NUMBER_METHOD_RESPONSE_DESCRIPTOR = {
    protocolName = "IdentityProtocol",
    methodName = "supportsGetPhoneNumber",
    validateParams = t.table,
}
u42.GET_SMS_OTP_METHOD_REQUEST_DESCRIPTOR = {protocolName = "IdentityProtocol", methodName = "getSMSOTP", validateParams = t.table}
u42.GET_SMS_OTP_METHOD_RESPONSE_DESCRIPTOR = {protocolName = "IdentityProtocol", methodName = "getSMSOTP", validateParams = v1}
u42.SUPPORTS_GET_SMS_OTP_METHOD_REQUEST_DESCRIPTOR = {protocolName = "IdentityProtocol", methodName = "supportsGetSMSOTP", validateParams = t.table}
u42.SUPPORTS_GET_SMS_OTP_METHOD_RESPONSE_DESCRIPTOR = {protocolName = "IdentityProtocol", methodName = "supportsGetSMSOTP", validateParams = t.table}
u42.SUPPORTS_VERIFY_SNA_METHOD_REQUEST_DESCRIPTOR = {protocolName = "IdentityProtocol", methodName = "supportsVerifySNA", validateParams = t.table}
u42.SUPPORTS_VERIFY_SNA_METHOD_RESPONSE_DESCRIPTOR = {protocolName = "IdentityProtocol", methodName = "supportsVerifySNA", validateParams = t.table}
u42.VERIFY_SNA_METHOD_REQUEST_DESCRIPTOR = {protocolName = "IdentityProtocol", methodName = "verifySNA", validateParams = t.table}
u42.VERIFY_SNA_METHOD_RESPONSE_DESCRIPTOR = {protocolName = "IdentityProtocol", methodName = "verifySNA", validateParams = t.table}
u42.__index = u42

function u42.new() -- Line: 101; upvalues: MessageBus (val), u42 (val)
    return (setmetatable(
        {subscriber = MessageBus.Subscriber.new()},
        u42
    ))
end

function u42.supportsVerifySNA(a1)
    -- Line: 113
    -- upvalues: getFFlagLuaIdentityProtocol (val), GetFFlagLuaIdentityVerifySNA (val), Promise (val), MessageBus (val)
    if getFFlagLuaIdentityProtocol() and GetFFlagLuaIdentityVerifySNA() then
        local v1 = Promise.new(function(a1_2, a2) -- Line: 118; upvalues: a1 (val)
            local SUPPORTS_VERIFY_SNA_METHOD_RESPONSE_DESCRIPTOR = a1.SUPPORTS_VERIFY_SNA_METHOD_RESPONSE_DESCRIPTOR
            a1.subscriber:subscribeProtocolMethodResponse(
                SUPPORTS_VERIFY_SNA_METHOD_RESPONSE_DESCRIPTOR,
                function(a1_3)
                    -- Line: 120
                    -- upvalues: a1 (upval), SUPPORTS_VERIFY_SNA_METHOD_RESPONSE_DESCRIPTOR (val), a1_2 (val)
                    -- types: a1_3: table
                    a1.subscriber:unsubscribeToProtocolMethodResponse(SUPPORTS_VERIFY_SNA_METHOD_RESPONSE_DESCRIPTOR)
                    a1_2(a1_3.support)
                end
            )
        end)
        MessageBus.publishProtocolMethodRequest(
            a1.SUPPORTS_VERIFY_SNA_METHOD_REQUEST_DESCRIPTOR,
            {},
            {}
        )

        return v1
    end

    return Promise.resolve(false)
end

function u42.verifySNA(a1, a2)
    -- Line: 142
    -- upvalues: getFFlagLuaIdentityProtocol (val), GetFFlagLuaIdentityVerifySNA (val), Promise (val), MessageBus (val)
    if getFFlagLuaIdentityProtocol() and GetFFlagLuaIdentityVerifySNA() then
        local v1 = Promise.new(function(a1_2, a2) -- Line: 147; upvalues: a1 (val)
            local VERIFY_SNA_METHOD_RESPONSE_DESCRIPTOR = a1.VERIFY_SNA_METHOD_RESPONSE_DESCRIPTOR
            a1.subscriber:subscribeProtocolMethodResponse(
                VERIFY_SNA_METHOD_RESPONSE_DESCRIPTOR,
                function(a1_3)
                    -- Line: 149
                    -- upvalues: a1 (upval), VERIFY_SNA_METHOD_RESPONSE_DESCRIPTOR (val), a1_2 (val)
                    -- types: a1_3: table
                    a1.subscriber:unsubscribeToProtocolMethodResponse(VERIFY_SNA_METHOD_RESPONSE_DESCRIPTOR)
                    a1_2(a1_3.result)
                end
            )
        end)
        MessageBus.publishProtocolMethodRequest(
            a1.VERIFY_SNA_METHOD_REQUEST_DESCRIPTOR,
            a2,
            {}
        )

        return v1
    end

    return Promise.resolve(false)
end

function u42.getPhoneNumber(a1)
    -- Line: 168
    -- upvalues: getFFlagLuaIdentityProtocol (val), GetFFlagLuaIdentityGetPhoneNumber (val), Promise (val)
    -- upvalues: MessageBus (val)
    if getFFlagLuaIdentityProtocol() and GetFFlagLuaIdentityGetPhoneNumber() then
        local v1 = Promise.new(function(a1_2, a2) -- Line: 172; upvalues: a1 (val)
            local GET_PHONE_NUMBER_METHOD_RESPONSE_DESCRIPTOR = a1.GET_PHONE_NUMBER_METHOD_RESPONSE_DESCRIPTOR
            a1.subscriber:subscribeProtocolMethodResponse(
                GET_PHONE_NUMBER_METHOD_RESPONSE_DESCRIPTOR,
                function(a1_3)
                    -- Line: 174
                    -- upvalues: a1 (upval), GET_PHONE_NUMBER_METHOD_RESPONSE_DESCRIPTOR (val), a1_2 (val)
                    -- types: a1_3: table
                    a1.subscriber:unsubscribeToProtocolMethodResponse(GET_PHONE_NUMBER_METHOD_RESPONSE_DESCRIPTOR)
                    a1_2(a1_3.result)
                end
            )
        end)
        MessageBus.publishProtocolMethodRequest(
            a1.GET_PHONE_NUMBER_METHOD_REQUEST_DESCRIPTOR,
            {includeStatus = false},
            {}
        )

        return v1
    end

    return Promise.resolve()
end

function u42.supportsGetPhoneNumber(a1)
    -- Line: 197
    -- upvalues: getFFlagLuaIdentityProtocol (val), GetFFlagLuaIdentityGetPhoneNumber (val), Promise (val)
    -- upvalues: MessageBus (val)
    if getFFlagLuaIdentityProtocol() and GetFFlagLuaIdentityGetPhoneNumber() then
        local v1 = Promise.new(function(a1_2, a2) -- Line: 202; upvalues: a1 (val)
            local SUPPORTS_GET_PHONE_NUMBER_METHOD_RESPONSE_DESCRIPTOR = a1.SUPPORTS_GET_PHONE_NUMBER_METHOD_RESPONSE_DESCRIPTOR
            a1.subscriber:subscribeProtocolMethodResponse(
                SUPPORTS_GET_PHONE_NUMBER_METHOD_RESPONSE_DESCRIPTOR,
                function(a1_3)
                    -- Line: 204
                    -- upvalues: a1 (upval), SUPPORTS_GET_PHONE_NUMBER_METHOD_RESPONSE_DESCRIPTOR (val), a1_2 (val)
                    -- types: a1_3: table
                    a1.subscriber:unsubscribeToProtocolMethodResponse(SUPPORTS_GET_PHONE_NUMBER_METHOD_RESPONSE_DESCRIPTOR)
                    a1_2(a1_3.support)
                end
            )
        end)
        MessageBus.publishProtocolMethodRequest(
            a1.SUPPORTS_GET_PHONE_NUMBER_METHOD_REQUEST_DESCRIPTOR,
            {includeStatus = false},
            {}
        )

        return v1
    end

    return Promise.resolve()
end

function u42.getSMSOTP(a1)
    -- Line: 227
    -- upvalues: getFFlagLuaIdentityProtocol (val), GetFFlagLuaIdentityGetSMSOTP (val), Promise (val), MessageBus (val)
    if getFFlagLuaIdentityProtocol() and GetFFlagLuaIdentityGetSMSOTP() then
        local v1 = Promise.new(function(a1_2, a2) -- Line: 231; upvalues: a1 (val)
            local GET_SMS_OTP_METHOD_RESPONSE_DESCRIPTOR = a1.GET_SMS_OTP_METHOD_RESPONSE_DESCRIPTOR
            a1.subscriber:subscribeProtocolMethodResponse(
                GET_SMS_OTP_METHOD_RESPONSE_DESCRIPTOR,
                function(a1_3)
                    -- Line: 233
                    -- upvalues: a1 (upval), GET_SMS_OTP_METHOD_RESPONSE_DESCRIPTOR (val), a1_2 (val)
                    -- types: a1_3: table
                    a1.subscriber:unsubscribeToProtocolMethodResponse(GET_SMS_OTP_METHOD_RESPONSE_DESCRIPTOR)
                    a1_2(a1_3.result)
                end
            )
        end)
        MessageBus.publishProtocolMethodRequest(
            a1.GET_SMS_OTP_METHOD_REQUEST_DESCRIPTOR,
            {includeStatus = false},
            {}
        )

        return v1
    end

    return Promise.resolve()
end

function u42.supportsGetSMSOTP(a1)
    -- Line: 256
    -- upvalues: getFFlagLuaIdentityProtocol (val), GetFFlagLuaIdentityGetSMSOTP (val), Promise (val), MessageBus (val)
    if getFFlagLuaIdentityProtocol() and GetFFlagLuaIdentityGetSMSOTP() then
        local v1 = Promise.new(function(a1_2, a2) -- Line: 261; upvalues: a1 (val)
            local SUPPORTS_GET_SMS_OTP_METHOD_RESPONSE_DESCRIPTOR = a1.SUPPORTS_GET_SMS_OTP_METHOD_RESPONSE_DESCRIPTOR
            a1.subscriber:subscribeProtocolMethodResponse(
                SUPPORTS_GET_SMS_OTP_METHOD_RESPONSE_DESCRIPTOR,
                function(a1_3)
                    -- Line: 263
                    -- upvalues: a1 (upval), SUPPORTS_GET_SMS_OTP_METHOD_RESPONSE_DESCRIPTOR (val), a1_2 (val)
                    -- types: a1_3: table
                    a1.subscriber:unsubscribeToProtocolMethodResponse(SUPPORTS_GET_SMS_OTP_METHOD_RESPONSE_DESCRIPTOR)
                    a1_2(a1_3.support)
                end
            )
        end)
        MessageBus.publishProtocolMethodRequest(
            a1.SUPPORTS_GET_SMS_OTP_METHOD_REQUEST_DESCRIPTOR,
            {includeStatus = false},
            {}
        )

        return v1
    end

    return Promise.resolve()
end

u42.default = u42.new()

return u42