-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SMSProtocol.SMSProtocol.SMSProtocol
-- Decompile time: 2.84 ms

local Parent = script.Parent.Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local Promise = require(Parent.Promise)
local t = require(Parent.t)

require(script.Parent.SMSProtocolTypes)

local v1 = t.strictInterface({sent = t.optional(t.boolean)})
local u29 = {
    SEND_SMS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {
        protocolName = "SMSProtocol",
        methodName = "sendSMS",
        validateParams = t.strictInterface({address = t.string, message = t.string}),
    },
}
u29.SEND_SMS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {protocolName = "SMSProtocol", methodName = "sendSMS", validateParams = v1}
u29.SUPPORTS_SMS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {protocolName = "SMSProtocol", methodName = "supportsSMS", validateParams = t.table}
u29.SUPPORTS_SMS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {protocolName = "SMSProtocol", methodName = "supportsSMS", validateParams = t.table}
u29.__index = u29

function u29.new() -- Line: 59; upvalues: MessageBus (val), u29 (val)
    return (setmetatable(
        {subscriber = MessageBus.Subscriber.new()},
        u29
    ))
end

function u29.sendSMS(a1, a2) -- Line: 72; upvalues: Promise (val), MessageBus (val)
    local v1 = Promise.new(function(a1_2, a2) -- Line: 73; upvalues: a1 (val)
        local SEND_SMS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = a1.SEND_SMS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR
        a1.subscriber:subscribeProtocolMethodResponse(
            SEND_SMS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR,
            function(a1_3)
                -- Line: 75
                -- upvalues: a1 (upval), SEND_SMS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR (val), a1_2 (val)
                a1.subscriber:unsubscribeToProtocolMethodResponse(SEND_SMS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR)
                a1_2(a1_3)
            end
        )
    end)
    MessageBus.publishProtocolMethodRequest(
        a1.SEND_SMS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR,
        a2,
        {}
    )

    return v1
end

function u29.supportsSMS(a1) -- Line: 93; upvalues: Promise (val), MessageBus (val)
    local v1 = Promise.new(function(a1_2, a2) -- Line: 94; upvalues: a1 (val)
        local SUPPORTS_SMS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = a1.SUPPORTS_SMS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR
        a1.subscriber:subscribeProtocolMethodResponse(
            SUPPORTS_SMS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR,
            function(a1_3)
                -- Line: 96
                -- upvalues: a1 (upval), SUPPORTS_SMS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR (val), a1_2 (val)
                -- types: a1_3: table
                a1.subscriber:unsubscribeToProtocolMethodResponse(SUPPORTS_SMS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR)
                a1_2(a1_3.support)
            end
        )
    end)
    MessageBus.publishProtocolMethodRequest(
        a1.SUPPORTS_SMS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR,
        {includeStatus = false},
        {}
    )

    return v1
end

u29.default = u29.new()

return u29