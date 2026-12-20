-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.MessageBus.MessageBus.MessageBus
-- Decompile time: 10.14 ms

local MessageBusService = game:GetService("MessageBusService")
require(script.Parent.MessageBusTypes)

local u15 = game:DefineFastFlag("DisableMessageBusUnSubscribeError", false)
local u21 = game:DefineFastFlag("EnableMessageBusUnSubscribeErrorTelemetry", false)
local u22 = {}
u22.__index = u22

function u22.publish(a1, a2) -- Line: 41; upvalues: MessageBusService (val)
    assert((a1.validateParams(a2)))
    MessageBusService:Publish(a1.mid, a2)
end

function u22.publishProtocolMethodRequest(a1, a2, a3) -- Line: 46; upvalues: MessageBusService (val)
    assert((a1.validateParams(a2)))
    MessageBusService:PublishProtocolMethodRequest(a1.protocolName, a1.methodName, a2, a3)
end

function u22.publishProtocolMethodResponse(a1, a2, a3, a4)
    -- Line: 55
    -- upvalues: MessageBusService (val)
    -- types: a3: number
    assert((a1.validateParams(a2)))
    MessageBusService:PublishProtocolMethodResponse(a1.protocolName, a1.methodName, a2, a3, a4)
end

function u22.getLast(a1) -- Line: 71; upvalues: MessageBusService (val)
    local Last = MessageBusService:GetLast(a1.mid)

    if Last == nil then
        return nil
    end

    assert((a1.validateParams(Last)))

    return Last
end

function u22.getMessageId(a1, a2) -- Line: 80; upvalues: MessageBusService (val); types: a1: string, a2: string
    return MessageBusService:GetMessageId(a1, a2)
end

function u22.getProtocolMethodRequestMessageId(a1, a2)
    -- Line: 84
    -- upvalues: MessageBusService (val)
    -- types: a1: string, a2: string
    return MessageBusService:GetProtocolMethodRequestMessageId(a1, a2)
end

function u22.getProtocolMethodResponseMessageId(a1, a2)
    -- Line: 88
    -- upvalues: MessageBusService (val)
    -- types: a1: string, a2: string
    return MessageBusService:GetProtocolMethodResponseMessageId(a1, a2)
end

function u22.call(a1, a2) -- Line: 92; upvalues: MessageBusService (val)
    assert((a1.validateParams(a2)))
    return MessageBusService:Call(a1.fid, a2)
end

local u31 = {}
u31.__index = u31

function u31.new() -- Line: 100; upvalues: u31 (val)
    return (setmetatable(
        {connections = {}},
        u31
    ))
end

function u31.getSubscriptionCount(a1) -- Line: 107
    local v1 = 0

    for k in pairs(a1.connections) do
        v1 = v1 + 1
    end

    return v1
end

function u31.subscribe(a1, a2, a3, a4, a5)
    -- Line: 115
    -- upvalues: MessageBusService (val)
    -- types: a1: table, a3: function, a4: boolean?, a5: boolean?
    local v1 = true

    if a4 ~= nil then
        v1 = a4
    end

    local v2 = false

    if a5 ~= nil then
        v2 = a5
    end

    local mid = a2.mid

    if a1.connections[mid] ~= nil then
        a1:unsubscribe(a2)
    end

    local v3 = MessageBusService:Subscribe(mid, a3, v2, v1)
    a1.connections[mid] = v3
end

function u31.subscribeProtocolMethodRequest(a1, a2, a3, a4, a5)
    -- Line: 128
    -- upvalues: u22 (val), MessageBusService (val)
    -- types: a1: table, a3: function, a4: boolean?, a5: boolean?
    local v1 = true

    if a4 ~= nil then
        v1 = a4
    end

    local v2 = false

    if a5 ~= nil then
        v2 = a5
    end

    local protocolName = a2.protocolName
    local methodName = a2.methodName
    local v3 = u22.getProtocolMethodRequestMessageId(protocolName, methodName)

    if a1.connections[v3] ~= nil then
        a1:unsubscribeWithMsgId(v3)
    end

    local v4 = MessageBusService:SubscribeToProtocolMethodRequest(protocolName, methodName, a3, v2, v1)
    a1.connections[v3] = v4
end

function u31.subscribeProtocolMethodResponse(a1, a2, a3, a4, a5)
    -- Line: 148
    -- upvalues: u22 (val), MessageBusService (val)
    -- types: a1: table, a3: function, a4: boolean?, a5: boolean?
    local v1 = true

    if a4 ~= nil then
        v1 = a4
    end

    local v2 = false

    if a5 ~= nil then
        v2 = a5
    end

    local protocolName = a2.protocolName
    local methodName = a2.methodName
    local v3 = u22.getProtocolMethodResponseMessageId(protocolName, methodName)

    if a1.connections[v3] ~= nil then
        a1:unsubscribeWithMsgId(v3)
    end

    local v4 = MessageBusService:SubscribeToProtocolMethodResponse(protocolName, methodName, a3, v2, v1)
    a1.connections[v3] = v4
end

function u31.unsubscribeToProtocolMethodRequest(a1, a2) -- Line: 168; upvalues: MessageBusService (val)
    a1:unsubscribeWithMsgId((MessageBusService:GetProtocolMethodRequestMessageId(a2.protocolName, a2.methodName)))
end

function u31.unsubscribeToProtocolMethodResponse(a1, a2) -- Line: 172; upvalues: MessageBusService (val)
    a1:unsubscribeWithMsgId((MessageBusService:GetProtocolMethodResponseMessageId(a2.protocolName, a2.methodName)))
end

function u31:unsubscribe(a2) -- Line: 176
    self:unsubscribeWithMsgId(a2.mid)
end

function u31:unsubscribeWithMsgId(a2)
    -- Line: 180
    -- upvalues: u15 (val), u21 (val), MessageBusService (val)
    -- types: self: table, a2: string
    local v1 = self.connections[a2]

    if v1 == nil then
        if u15 then
            if u21 then
                MessageBusService:Call(
                    "Telemetry.logEventFromLua",
                    {
                        eventType = "RobloxTelemetry",
                        config = {
                            eventName = "MessageBusErrorEvent",
                            throttlingPercentage = 10000,
                            description = "Report MessageBus errors to Points\"",
                            links = "",
                            backends = {"Points"},
                            lastUpdated = {24, 11, 20},
                        },
                        data = {
                            customFields = {err = "unsubscribing from a message id not subscribed to: " .. a2},
                        },
                    }
                )
            end

            return
        end

        error("unsubscribing from a message id not subscribed to: " .. a2)
    end

    self.connections[a2] = nil
    v1:Disconnect()
end

function u31.unsubscribeFromAllMessages(a1) -- Line: 223
    for k, v in pairs(a1.connections) do
        a1.connections[k] = nil
        v:Disconnect()
    end
end

u22.Subscriber = u31

return u22