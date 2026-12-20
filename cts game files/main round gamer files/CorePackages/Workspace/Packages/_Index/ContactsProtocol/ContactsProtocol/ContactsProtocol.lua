-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactsProtocol.ContactsProtocol.ContactsProtocol
-- Decompile time: 1.91 ms

local Parent = script.Parent.Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local Promise = require(Parent.Promise)
local t = require(Parent.t)

require(script.Parent.ContactsProtocolTypes)

local v1 = t.strictInterface({
    firstName = t.optional(t.string),
    lastName = t.optional(t.string),
    phoneNumbers = t.optional(t.table),
})
local u30 = {}
u30.GET_CONTACTS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {protocolName = "ContactsProtocol", methodName = "getContacts", validateParams = t.table}
u30.GET_CONTACTS_REQUEST_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {protocolName = "ContactsProtocol", methodName = "getContacts", validateParams = v1}
u30.SUPPORTS_CONTACTS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR = {protocolName = "ContactsProtocol", methodName = "SupportsContacts", validateParams = t.table}
u30.SUPPORTS_CONTACTS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = {protocolName = "ContactsProtocol", methodName = "SupportsContacts", validateParams = t.table}
u30.__index = u30

function u30.new() -- Line: 55; upvalues: MessageBus (val), u30 (val)
    return (setmetatable(
        {subscriber = MessageBus.Subscriber.new()},
        u30
    ))
end

function u30.getContacts(a1) -- Line: 68; upvalues: Promise (val), MessageBus (val)
    local v1 = Promise.new(function(a1_2, a2) -- Line: 69; upvalues: a1 (val)
        local GET_CONTACTS_REQUEST_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = a1.GET_CONTACTS_REQUEST_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR
        a1.subscriber:subscribeProtocolMethodResponse(
            GET_CONTACTS_REQUEST_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR,
            function(a1_3)
                -- Line: 71
                -- upvalues: a1 (upval), GET_CONTACTS_REQUEST_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR (val), a1_2 (val)
                a1.subscriber:unsubscribeToProtocolMethodResponse(GET_CONTACTS_REQUEST_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR)
                a1_2(a1_3)
            end
        )
    end)
    MessageBus.publishProtocolMethodRequest(
        a1.GET_CONTACTS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR,
        {includeVariable = false},
        {}
    )

    return v1
end

function u30.supportsContacts(a1) -- Line: 96; upvalues: Promise (val), MessageBus (val)
    local v1 = Promise.new(function(a1_2, a2) -- Line: 97; upvalues: a1 (val)
        local SUPPORTS_CONTACTS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR = a1.SUPPORTS_CONTACTS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR
        a1.subscriber:subscribeProtocolMethodResponse(
            SUPPORTS_CONTACTS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR,
            function(a1_3)
                -- Line: 99
                -- upvalues: a1 (upval), SUPPORTS_CONTACTS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR (val), a1_2 (val)
                -- types: a1_3: table
                a1.subscriber:unsubscribeToProtocolMethodResponse(SUPPORTS_CONTACTS_PROTOCOL_METHOD_RESPONSE_DESCRIPTOR)
                a1_2(a1_3.support)
            end
        )
    end)
    MessageBus.publishProtocolMethodRequest(
        a1.SUPPORTS_CONTACTS_PROTOCOL_METHOD_REQUEST_DESCRIPTOR,
        {includeStatus = false},
        {}
    )

    return v1
end

u30.default = u30.new()

return u30