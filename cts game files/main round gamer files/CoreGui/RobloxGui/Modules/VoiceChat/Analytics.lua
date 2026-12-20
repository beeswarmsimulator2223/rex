-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Analytics
-- Decompile time: 6.29 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
game:DefineFastInt("LuaVoiceChatAnalyticsPointsThrottle", 0)
game:DefineFastFlag("LuaVoiceChatAnalyticsUsePointsV2", false)
game:DefineFastFlag("LuaVoiceChatAnalyticsUseCounterV2", false)
game:DefineFastFlag("LuaVoiceChatAnalyticsBanMessage", true)

local u29 = {}
u29.__index = u29
u29.INFO = "info"
u29.WARNING = "warning"
u29.ERROR = "error"

function u29.new(a1) -- Line: 112; upvalues: RbxAnalyticsService (val), u29 (val); types: a1: table?
    if not a1 then
        a1 = RbxAnalyticsService
    end

    assert(a1, "Analytics impl must not be nil.")

    return (setmetatable(
        {_impl = a1},
        u29
    ))
end

local function stub() -- Line: 125
end

function u29.stubService() -- Line: 127; upvalues: stub (val)
    return {
        SetRBXEvent = stub,
        SetRBXEventStream = stub,
        SendEventDeferred = stub,
        ReportCounter = stub,
        ReportStats = stub,
        ReportInfluxSeries = stub,
    }
end

function u29.setImpl(a1, a2) -- Line: 138
    a1._impl = a2
end

function u29:_report(a2, a3, a4, a5) -- Line: 142
    local v1 = a2 .. "-" .. a3

    if game:GetFastFlag("LuaVoiceChatAnalyticsUsePointsV2") then
        self._impl:ReportInfluxSeries(v1, a5, (game:GetFastInt("LuaVoiceChatAnalyticsPointsThrottle")))
    end

    if game:GetFastFlag("LuaVoiceChatAnalyticsUseCounterV2") then
        local v2 = v1

        if a4 then
            v2 = v2 .. "-" .. a4
        end

        local v3 = v2

        if a5 and a5.result then
            v3 = v3 .. "-" .. a5.result
        end

        self._impl:ReportCounter(v3, 1)
    end

    self._impl:SendEventDeferred("client", a2, a3, a5)
end

function u29.reportVoiceChatJoinResult(a1, a2, a3, a4) -- Line: 162; upvalues: u29 (val)
    a1:_report(
        "voiceChat",
        "defaultChannelJoinResults",
        a3,
        {success = a2, result = a3, logLevel = if not a4 then u29.INFO else a4}
    )
end

function u29.reportBanMessageEvent(a1, a2) -- Line: 170; types: a1: table, a2: string
    if game:GetFastFlag("LuaVoiceChatAnalyticsBanMessage") then
        a1._impl:ReportCounter("voiceChat-reportBanMessage" .. a2, 1)
    end
end

function u29.reportBanMessageEventV2(a1, a2, a3, a4, a5)
    -- Line: 176
    -- types: a1: table, a2: string, a3: number, a4: number, a5: string
    a1:_report(
        "voiceChat",
        "reportBanEvent",
        nil,
        {eventType = a2, banReason = a3, userId = a4, voiceSessionId = a5}
    )
end

function u29.reportReconnectDueToMissedSequence(a1) -- Line: 185
    a1._impl:ReportCounter("voiceChat-reconnectMissedSequence", 1)
end

function u29.reportOutOfOrderSequence(a1) -- Line: 189
    a1._impl:ReportCounter("voiceChat-outOfOrderSequence", 1)
end

function u29.reportClosedNudge(a1, a2, a3) -- Line: 193; types: a1: table, a2: number, a3: string
    a1._impl:ReportCounter("voicechat-closednudge", 1)

    a1._impl:SendEventDeferred(
        "client",
        "voiceChat",
        "closedNudge",
        {closeType = "CLOSED", userId = a2, voiceSessionId = a3}
    )
end

function u29.reportAcknowledgedNudge(a1, a2, a3) -- Line: 202; types: a1: table, a2: number, a3: string
    a1._impl:ReportCounter("voicechat-acknowledgednudge", 1)

    a1._impl:SendEventDeferred(
        "client",
        "voiceChat",
        "closedNudge",
        {closeType = "ACKNOWLEDGED", userId = a2, voiceSessionId = a3}
    )
end

function u29.reportDeniedNudge(a1, a2, a3) -- Line: 211; types: a1: table, a2: number, a3: string
    a1._impl:ReportCounter("voicechat-deniednudge", 1)

    a1._impl:SendEventDeferred(
        "client",
        "voiceChat",
        "closedNudge",
        {closeType = "DENIED", userId = a2, voiceSessionId = a3}
    )
end

function u29.reportVoiceMuteIndividual(a1, a2) -- Line: 220; types: a1: table, a2: table
    a1._impl:SendEventDeferred(
        "client",
        "voice",
        "voiceUIMuteUnmuteIndividual",
        {
            user_id = a2.userId,
            client_session_id = a2.clientSessionId,
            target_user_id = a2.targetUserId,
            channel_id = a2.channelId,
            context = a2.context,
            muted = a2.muted,
        }
    )
end

function u29.reportVoiceMuteGroup(a1, a2) -- Line: 231; types: a1: table, a2: table
    a1._impl:SendEventDeferred(
        "client",
        "voice",
        "voiceUIMuteUnmuteGroup",
        {
            user_id = a2.userId,
            client_session_id = a2.clientSessionId,
            channel_id = a2.channelId,
            context = a2.context,
            group_type = a2.groupType,
            muted = a2.muted,
        }
    )
end

function u29.reportVoiceMuteSelf(a1, a2) -- Line: 242; types: a1: table, a2: table
    a1._impl:SendEventDeferred(
        "client",
        "voice",
        "voiceUIMuteUnmuteSelf",
        {
            user_id = a2.userId,
            client_session_id = a2.clientSessionId,
            channel_id = a2.channelId,
            context = a2.context,
            muted = a2.muted,
        }
    )
end

function u29.reportJoinVoiceButtonEvent(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 252
    -- types: a1: table, a2: string, a3: number, a4: number, a5: string, a6: string?, a7: string?
    a1._impl:SendEventDeferred(
        "client",
        "voice",
        "joinVoiceButtonEvent",
        {
            eventType = a2,
            universeId = a3,
            placeId = a4,
            playSessionId = a5,
            buttonContext = a6,
            buttonConsequence = a7,
        }
    )
end

function u29.reportJoinVoiceButtonEventWithVoiceSessionId(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 270
    -- types: a1: table, a2: string, a3: number, a4: number, a5: string, a6: string, a7: string?, a8: string?
    a1._impl:SendEventDeferred(
        "client",
        "voice",
        "joinVoiceButtonEvent",
        {
            eventType = a2,
            universeId = a3,
            placeId = a4,
            playSessionId = a5,
            voiceSessionId = a6,
            buttonContext = a7,
            buttonConsequence = a8,
        }
    )
end

function u29.reportLeaveVoiceButtonEvent(a1, a2, a3, a4, a5, a6)
    -- Line: 290
    -- types: a1: table, a2: string, a3: number, a4: number, a5: string, a6: string
    a1._impl:SendEventDeferred(
        "client",
        "voice",
        "leaveVoiceButtonEvent",
        {
            eventType = a2,
            universeId = a3,
            placeId = a4,
            playSessionId = a5,
            voiceSessionId = a6,
        }
    )
end

function u29.reportInExpConsent(a1, a2, a3, a4, a5, a6)
    -- Line: 306
    -- types: a1: table, a2: string, a3: string, a4: number, a5: number, a6: string
    a1._impl:SendEventDeferred(
        "client",
        "voiceChat",
        "inExpConsentModalEvent",
        {
            eventType = a2,
            entry = a3,
            universeId = a4,
            placeId = a5,
            playSessionId = a6,
        }
    )
end

function u29.reportDevicePermissionsModalEvent(a1, a2, a3, a4, a5, a6)
    -- Line: 322
    -- types: a1: table, a2: string, a3: string, a4: number, a5: number, a6: string
    a1._impl:SendEventDeferred(
        "client",
        "voiceChat",
        "devicePermissionsModalEvent",
        {
            eventType = a2,
            universeId = a4,
            placeId = a5,
            playSessionId = string.sub(a6, 2, #a6 - 1),
            voiceSessionId = a3,
        }
    )
end

function u29.reportConnectDisconnectEvents(a1, a2, a3) -- Line: 341
    a1._impl:SendEventDeferred("client", "voiceChat", a2, a3)
end

return u29