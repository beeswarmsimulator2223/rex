-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.LoggingProtocol.LoggingProtocol.LoggingProtocol
-- Decompile time: 11.85 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local MessageBus = require(Parent.MessageBus).MessageBus
local t = require(Parent.t)
local ArgCheck = require(Parent.ArgCheck)

require(Parent_2.LoggingProtocolTypes)

local AppCommonLib = require(Parent.AppCommonLib)
local callOnce = AppCommonLib.callOnce
local callOncePerDM = require(Parent_2.callOncePerDM)
local Signal = AppCommonLib.Signal
local v1 = {
    UNSPECIFIED = "UNSPECIFIED",
    EventIngest = "EventIngest",
    Points = "Points",
    EphemeralCounter = "EphemeralCounter",
    EphemeralStat = "EphemeralStat",
    Counter = "RobloxTelemetryCounter",
    Stats = "RobloxTelemetryStat",
}
local v2 = {
    addPlaceId = Enum.TelemetryStandardizedField.AddPlaceId,
    addUniverseId = Enum.TelemetryStandardizedField.AddUniverseId,
    addPlaceInstanceId = Enum.TelemetryStandardizedField.AddPlaceInstanceId,
    addOsInfo = Enum.TelemetryStandardizedField.AddOsInfo,
    addPlaySessionId = Enum.TelemetryStandardizedField.AddPlaySessionId,
    addSessionInfo = Enum.TelemetryStandardizedField.AddSessionInfo,
}
local u32 = {
    [Enum.TelemetryStandardizedField.AddPlaceId] = "addPlaceId",
    [Enum.TelemetryStandardizedField.AddUniverseId] = "addUniverseId",
    [Enum.TelemetryStandardizedField.AddPlaceInstanceId] = "addPlaceInstanceId",
    [Enum.TelemetryStandardizedField.AddOsInfo] = "addOSInfo",
    [Enum.TelemetryStandardizedField.AddPlaySessionId] = "addPlaySessionId",
    [Enum.TelemetryStandardizedField.AddSessionInfo] = "addSessionInfo",
}

local function toWireNames(a1) -- Line: 115; upvalues: u32 (val)
    local v1

    if a1 == nil then
        return nil
    end

    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = if type(j) ~= "string" then u32[j] else j

        if v1 then
            table.insert(v2, v1)
        end
    end

    return v2
end

local v3 = t.strictInterface({
    eventName = t.string,
    timestamp = t.optional(t.number),
    metadata = t.optional(t.keys(t.string)),
})
local u58 = {TelemetryBackends = v1, StandardizedFields = v2}
u58.LOG_EVENT_WITH_TIMESTAMP_DESCRIPTOR = {fid = MessageBus.getMessageId("Telemetry", "logEventWithTimestamp"), validateParams = v3}
u58.GET_TIMESTAMP_DESCRIPTOR = {fid = MessageBus.getMessageId("Telemetry", "getTimestamp"), validateParams = t.table}
u58.LOG_EVENT_FROM_LUA_DESCRIPTOR = {
    fid = MessageBus.getMessageId("Telemetry", "logEventFromLua"),
    validateParams = t.interface({
        eventType = t.string,
        config = t.optional(
            t.strictInterface({
                eventName = t.string,
                backends = t.array(t.valueOf(v1)),
                throttlingPercentage = t.optional(t.number),
                lastUpdated = t.optional(t.array(t.integer)),
                description = t.optional(t.string),
                links = t.optional(t.string),
            })
        ),
        data = t.optional(t.table),
    }),
}
u58.__index = u58

function u58.new(a1) -- Line: 168; upvalues: MessageBus (val), Signal (val), u58 (val)
    local v1 = {messageBus = a1 or MessageBus, durationLoggerSignal = Signal.new()}
    setmetatable(v1, u58)

    return v1
end

function u58.setDurationLoggerListener(a1, a2) -- Line: 177; types: a1: table, a2: function
    return a1.durationLoggerSignal:connect(a2)
end

function u58:logEventWithTimestamp(a2, a3, a4)
    -- Line: 181
    -- upvalues: ArgCheck (val)
    -- types: self: table, a2: string, a3: number
    ArgCheck.isType(a2, "string", "eventName")
    ArgCheck.isType(a3, "number", "timestamp")

    self.messageBus.call(
        self.LOG_EVENT_WITH_TIMESTAMP_DESCRIPTOR,
        {eventName = a2, timestamp = a3, metadata = a4}
    )

    self.durationLoggerSignal:fire(a2)
end

function u58:logEvent(a2, a3) -- Line: 193; upvalues: ArgCheck (val); types: self: table, a2: string
    ArgCheck.isType(a2, "string", "eventName")
    self:logEventWithTimestamp(a2, 0, a3)
end

function u58.logEventOnce(a1, a2, a3)
    -- Line: 198
    -- upvalues: ArgCheck (val), callOncePerDM (val), callOnce (val)
    -- types: a1: table, a2: string
    ArgCheck.isType(a2, "string", "eventName")

    if game:DefineFastFlag("LuaAppSendTTIEventsPerDM", false) then
        callOncePerDM(
            string.format("logging_protocol_key-%s", a2),
            function() -- Line: 202; upvalues: a1 (val), a2 (val), a3 (val)
                a1:logEvent(a2, a3)
            end
        )
        return
    end

    callOnce(
        string.format("logging_protocol_key-%s", a2),
        function() -- Line: 206; upvalues: a1 (val), a2 (val), a3 (val)
            a1:logEvent(a2, a3)
        end
    )
end

function u58.getTimestamp(a1) -- Line: 213
    return a1.messageBus.call(
        a1.GET_TIMESTAMP_DESCRIPTOR,
        {}
    )
end

function u58.logRobloxTelemetryCounter(a1, a2, a3, a4) -- Line: 217; types: a1: table, a3: number?
    a1.messageBus.call(
        a1.LOG_EVENT_FROM_LUA_DESCRIPTOR,
        {
            eventType = "RobloxTelemetryCounter",
            config = a2,
            data = if a3 then
                {incrementValue = a3, customFields = a4}
            else
                if not a4 then nil else {customFields = a4},
        }
    )
end

function u58.logRobloxTelemetryStat(a1, a2, a3, a4) -- Line: 239; types: a1: table, a3: number
    a1.messageBus.call(
        a1.LOG_EVENT_FROM_LUA_DESCRIPTOR,
        {
            eventType = "RobloxTelemetryStat",
            config = a2,
            data = {statValue = a3, customFields = a4},
        }
    )
end

function u58.logRobloxTelemetryEvent(a1, a2, a3, a4, a5)
    -- Line: 255
    -- upvalues: toWireNames (val)
    -- types: a1: table, a5: string?
    a1.messageBus.call(
        a1.LOG_EVENT_FROM_LUA_DESCRIPTOR,
        {
            eventType = "RobloxTelemetry",
            config = a2,
            data = {standardizedFields = toWireNames(a3), customFields = a4, eventContext = a5},
        }
    )
end

function u58.logEphemeralCounterEvent(a1, a2, a3) -- Line: 273; types: a1: table, a3: number?
    a1.messageBus.call(
        a1.LOG_EVENT_FROM_LUA_DESCRIPTOR,
        {
            eventType = "EphemeralCounter",
            config = a2,
            data = if not a3 then nil else {incrementValue = a3},
        }
    )
end

function u58.logEphemeralStatEvent(a1, a2, a3) -- Line: 287; types: a1: table, a3: number
    a1.messageBus.call(
        a1.LOG_EVENT_FROM_LUA_DESCRIPTOR,
        {eventType = "EphemeralStat", config = a2, data = {statValue = a3}}
    )
end

u58.default = u58.new()

return u58