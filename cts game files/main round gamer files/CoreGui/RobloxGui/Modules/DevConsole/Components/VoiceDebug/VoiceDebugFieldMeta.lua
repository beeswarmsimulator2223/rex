-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.VoiceDebugFieldMeta
-- Decompile time: 1.00 ms

local v1 = {warn = 30, error = 50}
local v2 = {warn = 3, error = (1 / 0)}
local u4 = nil
u4 = {
    rttMs = {
        label = "Round-trip time",
        unit = "ms",
        plottable = true,
        group = "Connection",
        thresholds = {warn = 150, error = 300},
    },
    incomingStreams = {label = "Incoming streams", group = "Connection"},
    outgoingStreams = {label = "Outgoing streams", group = "Connection"},
    incomingJitterMs = {
        label = "Incoming jitter",
        unit = "ms",
        plottable = true,
        group = "Incoming",
        thresholds = v1,
    },
    outgoingJitterMs = {
        label = "Outgoing jitter",
        unit = "ms",
        plottable = true,
        group = "Outgoing",
        thresholds = v1,
    },
    incomingPackets = {label = "Incoming packets", group = "Incoming"},
    outgoingPackets = {label = "Outgoing packets", group = "Outgoing"},
    incomingPacketsLost = {label = "Incoming packets lost", group = "Incoming"},
    outgoingPacketsLost = {label = "Outgoing packets lost", group = "Outgoing"},
    incomingPacketsDiscarded = {label = "Incoming packets discarded", group = "Incoming"},
    outgoingPacketsDiscarded = {label = "Outgoing packets discarded", group = "Outgoing"},
    jitterBufferDelayMs = {
        label = "Jitter buffer delay",
        unit = "ms",
        plottable = true,
        group = "Incoming",
        thresholds = {warn = 60, error = 150},
    },
    incomingFecPackets = {label = "Incoming FEC packets", group = "Incoming"},
    incomingFecPacketsDiscarded = {label = "Incoming FEC packets discarded", group = "Incoming"},
    totalConcealmentEvents = {label = "Concealment events", group = "Incoming"},
    incomingBytes = {label = "Incoming bytes", group = "Incoming"},
    outgoingBytes = {label = "Outgoing bytes", group = "Outgoing"},
    lastPublisherAudioLevelDbov = {label = "Publisher audio level", unit = "dBov", group = "Outgoing"},
    lastSubscriberAudioLevelDbov = {label = "Subscriber audio level", unit = "dBov", group = "Incoming"},
    incomingBitrateKbps = {label = "Incoming bitrate", unit = "kbps", plottable = true, group = "Incoming"},
    outgoingBitrateKbps = {label = "Outgoing bitrate", unit = "kbps", plottable = true, group = "Outgoing"},
    outgoingCodec = {label = "Outgoing codec", group = "Outgoing"},
    incomingLossPercent = {
        label = "Incoming loss",
        unit = "%",
        plottable = true,
        group = "Incoming",
        thresholds = v2,
    },
    outgoingLossPercent = {
        label = "Outgoing loss",
        unit = "%",
        plottable = true,
        group = "Outgoing",
        thresholds = v2,
    },
    getFieldSeverity = function(a1, a2) -- Line: 32; upvalues: u4 (ref); types: a1: string
        local v1 = u4[a1]
        local thresholds = v1 and v1.thresholds

        if thresholds and type(a2) == "number" then
            if thresholds.error <= a2 then
                return "error"
            end

            if thresholds.warn <= a2 then
                return "warn"
            end

            return "ok"
        end

        return nil
    end,
}

return u4