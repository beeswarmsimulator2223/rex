-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CallProtocol.CallProtocol.CallProtocol
-- Decompile time: 7.82 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Promise = require(Parent.Promise)
local CallProtocolConstants = require(Parent_2.CallProtocolConstants)

require(Parent_2.CallProtocolTypes)

local MessageBusService = game:GetService("MessageBusService")
local u17 = {}
u17.__index = u17

function u17.new() -- Line: 35; upvalues: u17 (val)
    return (setmetatable(
        {},
        u17
    ))
end

function u17.initCall(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 40
    -- upvalues: MessageBusService (val), CallProtocolConstants (val)
    -- types: a1: table, a2: number, a3: number, a4: string, a5: string, a6: boolean, a7: boolean, a8: string
    -- types: a9: string?
    MessageBusService:Publish(
        CallProtocolConstants.MESSAGE_INIT_CALL,
        {
            callerId = a2,
            calleeId = a3,
            callerCombinedName = a4,
            calleeCombinedName = a5,
            muted = a6,
            camEnabled = a7,
            callerUniqueIdentifier = a8,
            tag = a9 or "",
        }
    )
end

function u17.answerCall(a1, a2)
    -- Line: 64
    -- upvalues: MessageBusService (val), CallProtocolConstants (val)
    -- types: a1: table, a2: string
    MessageBusService:Publish(
        CallProtocolConstants.MESSAGE_ANSWER_CALL,
        {callId = a2}
    )
end

function u17.answerSuccessCall(a1, a2)
    -- Line: 73
    -- upvalues: MessageBusService (val), CallProtocolConstants (val)
    -- types: a1: table, a2: string
    MessageBusService:Publish(
        CallProtocolConstants.MESSAGE_ANSWER_SUCCESS_CALL,
        {callId = a2}
    )
end

function u17.rejectCall(a1, a2)
    -- Line: 82
    -- upvalues: MessageBusService (val), CallProtocolConstants (val)
    -- types: a1: table, a2: string
    MessageBusService:Publish(
        CallProtocolConstants.MESSAGE_REJECT_CALL,
        {callId = a2}
    )
end

function u17.cancelCall(a1, a2)
    -- Line: 91
    -- upvalues: MessageBusService (val), CallProtocolConstants (val)
    -- types: a1: table, a2: string
    MessageBusService:Publish(
        CallProtocolConstants.MESSAGE_CANCEL_CALL,
        {callId = a2}
    )
end

function u17.teleportSuccessCall(a1, a2)
    -- Line: 100
    -- upvalues: MessageBusService (val), CallProtocolConstants (val)
    -- types: a1: table, a2: string
    MessageBusService:Publish(
        CallProtocolConstants.MESSAGE_TELEPORT_SUCCESS_CALL,
        {callId = a2}
    )
end

function u17.finishCall(a1, a2)
    -- Line: 109
    -- upvalues: MessageBusService (val), CallProtocolConstants (val)
    -- types: a1: table, a2: string
    MessageBusService:Publish(
        CallProtocolConstants.MESSAGE_FINISH_CALL,
        {callId = a2}
    )
end

function u17.getCallState(a1)
    -- Line: 118
    -- upvalues: Promise (val), MessageBusService (val), CallProtocolConstants (val)
    return (Promise.new(function(a1, a2)
        -- Line: 119
        -- upvalues: MessageBusService (upval), CallProtocolConstants (upval)
        MessageBusService:MakeRequest(
            CallProtocolConstants.NAME,
            CallProtocolConstants.METHOD_GET_CALL_STATE,
            {},
            function(a1_2) -- Line: 124; upvalues: a1 (val)
                a1(a1_2)
            end,
            {}
        )
    end))
end

function u17.updateMicAndCamState(a1, a2, a3)
    -- Line: 133
    -- upvalues: MessageBusService (val), CallProtocolConstants (val)
    local v1 = {}

    if a2 ~= nil then
        v1.muted = a2
    end

    if a3 ~= nil then
        v1.camEnabled = a3
    end

    MessageBusService:Publish(CallProtocolConstants.MESSAGE_UDPATE_MIC_AND_CAM_STATE, v1)
end

function u17.listenToHandleInitCall(a1, a2)
    -- Line: 145
    -- upvalues: MessageBusService (val), CallProtocolConstants (val)
    -- types: a1: table, a2: function
    return MessageBusService:Subscribe(CallProtocolConstants.MESSAGE_HANDLE_INIT_CALL, a2, false, true)
end

function u17.listenToHandleConnectingCall(a1, a2)
    -- Line: 149
    -- upvalues: MessageBusService (val), CallProtocolConstants (val)
    -- types: a1: table, a2: function
    return MessageBusService:Subscribe(CallProtocolConstants.MESSAGE_HANDLE_CONNECTING_CALL, a2, false, true)
end

function u17.listenToHandleTeleportingCall(a1, a2)
    -- Line: 153
    -- upvalues: MessageBusService (val), CallProtocolConstants (val)
    -- types: a1: table, a2: function
    return MessageBusService:Subscribe(CallProtocolConstants.MESSAGE_HANDLE_TELEPORTING_CALL, a2, false, true)
end

function u17.listenToHandleActiveCall(a1, a2)
    -- Line: 157
    -- upvalues: MessageBusService (val), CallProtocolConstants (val)
    -- types: a1: table, a2: function
    return MessageBusService:Subscribe(CallProtocolConstants.MESSAGE_HANDLE_ACTIVE_CALL, a2, false, true)
end

function u17.listenToHandleEndCall(a1, a2)
    -- Line: 161
    -- upvalues: MessageBusService (val), CallProtocolConstants (val)
    -- types: a1: table, a2: function
    return MessageBusService:Subscribe(CallProtocolConstants.MESSAGE_HANDLE_END_CALL, a2, false, true)
end

function u17.listenToHandleCallMessage(a1, a2)
    -- Line: 165
    -- upvalues: MessageBusService (val), CallProtocolConstants (val)
    -- types: a1: table, a2: function
    return MessageBusService:Subscribe(CallProtocolConstants.MESSAGE_HANDLE_CALL_MESSAGE, a2, false, true)
end

function u17.listenToHandleMicAndCamChanged(a1, a2)
    -- Line: 169
    -- upvalues: MessageBusService (val), CallProtocolConstants (val)
    -- types: a1: table, a2: function
    return MessageBusService:Subscribe(CallProtocolConstants.MESSAGE_HANDLE_MIC_AND_CAM_CHANGED, a2, false, true)
end

function u17.listenToHandleTransferCallTeleportLeave(a1, a2)
    -- Line: 173
    -- upvalues: MessageBusService (val), CallProtocolConstants (val)
    -- types: a1: table, a2: function
    return MessageBusService:Subscribe(CallProtocolConstants.MESSAGE_HANDLE_TRANSFER_CALL_TELEPORT_LEAVE, a2, false, true)
end

function u17.listenToHandleTransferCallTeleportJoin(a1, a2)
    -- Line: 177
    -- upvalues: MessageBusService (val), CallProtocolConstants (val)
    -- types: a1: table, a2: function
    return MessageBusService:Subscribe(CallProtocolConstants.MESSAGE_HANDLE_TRANSFER_CALL_TELEPORT_JOIN, a2, false, true)
end

u17.default = u17.new()

return u17