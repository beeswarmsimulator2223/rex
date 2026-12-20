-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VoiceChatCore.VoiceChatCore.Analytics
-- Decompile time: 39.08 ms

local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local SessionService = game:GetService("SessionService")
local TelemetryService = game:GetService("TelemetryService")

game:DefineFastInt("LuaVoiceChatThrottleHundrethsPercent", 10000)
game:DefineFastInt("LuaVoiceVolumeControlsEligibilityThrottleHundredthsPercent", 10000)
game:DefineFastInt("LuaVoiceVolumeControlsImpressionsThrottleHundredthsPercent", 10000)
game:DefineFastInt("LuaVoiceChatAnalyticsPointsThrottle", 0)
game:DefineFastFlag("LuaVoiceChatAnalyticsUsePointsV2", false)
game:DefineFastFlag("LuaVoiceChatAnalyticsUseCounterV2", false)
game:DefineFastFlag("LuaVoiceChatAnalyticsBanMessage", true)

local u57 = {}
u57.__index = u57
u57.INFO = "info"
u57.WARNING = "warning"
u57.ERROR = "error"
local u61 = {
    Shown = {
        eventName = "VoiceRewarmShown",
        description = "The voice rewarm join-voice icon became available in the Chrome top bar, at most once per session. Rewarm clicks from VR or the settings menu have no matching Shown. customFields: rearmed (true when the user had already consumed a rewarm and FIntVoiceRewarmReArmCount re-armed it).",
        links = "",
        backends = {"RobloxTelemetryCounter"},
        lastUpdated = {2026, 10, 22},
    },
    Clicked = {
        eventName = "VoiceRewarmClicked",
        description = "The user clicked the voice rewarm join-voice icon, consuming the rewarm. customFields: rearmed, consequence (what JoinVoice did, e.g. FirstJoinSession, FaeUpsell, ConsentModal, or none).",
        links = "",
        backends = {"RobloxTelemetryCounter"},
        lastUpdated = {2026, 10, 22},
    },
}
local u76 = {
    Connected = {
        eventName = "VoiceConnected",
        description = "Counted wherever the voiceConnectEvent event stream event is sent, so the two stay comparable. customFields: source (the VOICE_CONNECTION_SOURCE that started the join: AUTO_CONNECT, IN_EXPERIENCE, SETTINGS_TOGGLE_ON, or none). User-initiated connects are every source except AUTO_CONNECT.",
        links = "",
        backends = {"RobloxTelemetryCounter"},
        lastUpdated = {2026, 11, 3},
    },
    Disconnected = {
        eventName = "VoiceDisconnected",
        description = "The voice session reached the Ended state, counted alongside the voiceDisconnectReasonEvent event stream event. customFields: reason (the VOICE_DISCONNECT_REASON: USER_DISCONNECT when the user turned voice off, MODERATED, or SYSTEM for everything else).",
        links = "",
        backends = {"RobloxTelemetryCounter"},
        lastUpdated = {2026, 11, 3},
    },
}

function u57.new(a1) -- Line: 194; upvalues: RbxAnalyticsService (val), u57 (val); types: a1: table?
    if not a1 then
        a1 = RbxAnalyticsService
    end

    assert(a1, "Analytics impl must not be nil.")

    return (setmetatable(
        {_impl = a1},
        u57
    ))
end

local function stub() -- Line: 207
end

function u57.stubService() -- Line: 209; upvalues: stub (val)
    return {
        SetRBXEvent = stub,
        SetRBXEventStream = stub,
        SendEventDeferred = stub,
        ReportCounter = stub,
        ReportStats = stub,
        ReportInfluxSeries = stub,
    }
end

function u57.setImpl(a1, a2) -- Line: 220
    a1._impl = a2
end

function u57:_report(a2, a3, a4, a5) -- Line: 224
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

function u57.reportVoiceChatJoinResult(a1, a2, a3, a4) -- Line: 244; upvalues: u57 (val)
    a1:_report(
        "voiceChat",
        "defaultChannelJoinResults",
        a3,
        {success = a2, result = a3, logLevel = if not a4 then u57.INFO else a4}
    )
end

function u57.reportBanMessageEvent(a1, a2) -- Line: 252; types: a1: table, a2: string
    if game:GetFastFlag("LuaVoiceChatAnalyticsBanMessage") then
        a1._impl:ReportCounter("voiceChat-reportBanMessage" .. a2, 1)
    end
end

function u57.reportBanMessageEventV2(a1, a2, a3, a4, a5)
    -- Line: 258
    -- types: a1: table, a2: string, a3: number, a4: number, a5: string
    a1:_report(
        "voiceChat",
        "reportBanEvent",
        nil,
        {eventType = a2, banReason = a3, userId = a4, voiceSessionId = a5}
    )
end

function u57.reportReconnectDueToMissedSequence(a1) -- Line: 267
    a1._impl:ReportCounter("voiceChat-reconnectMissedSequence", 1)
end

function u57.reportOutOfOrderSequence(a1) -- Line: 271
    a1._impl:ReportCounter("voiceChat-outOfOrderSequence", 1)
end

function u57.reportReceivedNudge(a1, a2, a3, a4) -- Line: 275; types: a1: table, a2: table, a3: number, a4: string
    local UnixTimestampMillis = (DateTime.fromIsoDate(a2.deliveryTime)).UnixTimestampMillis
    local v1 = DateTime.now().UnixTimestampMillis - UnixTimestampMillis

    a1._impl:ReportCounter("voicechat-receivednudge", 1)
    a1._impl:ReportCounter("voicechat-receivednudgeduration", v1)

    a1._impl:SendEventDeferred(
        "client",
        "voiceChat",
        "receivedNudge",
        {type = a2.type, durationInMs = v1, userId = a3, voiceSessionId = a4}
    )
end

function u57.reportClosedNudge(a1, a2, a3) -- Line: 292; types: a1: table, a2: number, a3: string
    a1._impl:ReportCounter("voicechat-closednudge", 1)

    a1._impl:SendEventDeferred(
        "client",
        "voiceChat",
        "closedNudge",
        {closeType = "CLOSED", userId = a2, voiceSessionId = a3}
    )
end

function u57.reportAcknowledgedNudge(a1, a2, a3) -- Line: 301; types: a1: table, a2: number, a3: string
    a1._impl:ReportCounter("voicechat-acknowledgednudge", 1)

    a1._impl:SendEventDeferred(
        "client",
        "voiceChat",
        "closedNudge",
        {closeType = "ACKNOWLEDGED", userId = a2, voiceSessionId = a3}
    )
end

function u57.reportDeniedNudge(a1, a2, a3) -- Line: 310; types: a1: table, a2: number, a3: string
    a1._impl:ReportCounter("voicechat-deniednudge", 1)

    a1._impl:SendEventDeferred(
        "client",
        "voiceChat",
        "closedNudge",
        {closeType = "DENIED", userId = a2, voiceSessionId = a3}
    )
end

function u57.reportVoiceMuteIndividual(a1, a2) -- Line: 319; types: a1: table, a2: table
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

function u57.reportVoiceMuteGroup(a1, a2) -- Line: 330; types: a1: table, a2: table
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

function u57.reportVoiceMuteSelf(a1, a2) -- Line: 341; types: a1: table, a2: table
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

function u57.reportJoinVoiceButtonEvent(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 351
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

function u57.reportJoinVoiceButtonEventWithVoiceSessionId(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 369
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

function u57.reportJoinVoiceUpsellEvent(a1, a2, a3, a4, a5, a6)
    -- Line: 389
    -- upvalues: SessionService (val), TelemetryService (val)
    -- types: a1: table, a2: string, a3: string, a4: boolean, a5: string?, a6: string?
    local v1 = {
        description = "Event fired when user sees or interacts with Join Voice button",
        links = "https://github.rbx.com/Roblox/proto-schemas/pull/8530",
        eventName = "joinVoiceUpsell" .. a2,
        backends = {"EventIngest"},
        throttlingPercentage = game:GetFastInt("LuaVoiceChatThrottleHundrethsPercent"),
        lastUpdated = {2025, 10, 30},
    }
    local v2 = {
        Enum.TelemetryStandardizedField.AddPlaceId,
        Enum.TelemetryStandardizedField.AddUniverseId,
        Enum.TelemetryStandardizedField.AddSessionInfo,
    }

    TelemetryService:LogEvent(
        v1,
        {
            customFields = {
                user_is_age_verified = a4,
                button_context = a5,
                button_consequence = a6,
                clientTimeStamp = DateTime.now().UnixTimestampMillis,
                playSessionId = a3,
                sd_platform_id = SessionService:GetSessionID("level0"),
                sd_logged_in_id = SessionService:GetSessionID("level1"),
            },
            standardizedFields = v2,
        }
    )
end

function u57.reportLeaveVoiceButtonEvent(a1, a2, a3, a4, a5, a6)
    -- Line: 426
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

function u57.reportInExpConsent(a1, a2, a3, a4, a5, a6)
    -- Line: 442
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

function u57.reportDevicePermissionsModalEvent(a1, a2, a3, a4, a5, a6)
    -- Line: 458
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

function u57.reportConnectDisconnectEvents(a1, a2, a3) -- Line: 477
    a1._impl:SendEventDeferred("client", "voiceChat", a2, a3)
end

function u57.reportVoiceEvents(a1, a2, a3) -- Line: 481
    a1._impl:SendEventDeferred("client", "voice", a2, a3)
end

function u57.reportVoiceVolumeEligibility(a1, a2)
    -- Line: 485
    -- upvalues: TelemetryService (val)
    -- types: a1: table, a2: table
    local v1 = {
        eventName = "VoiceVolumeControlsEligibility",
        description = "Records voice volume eligibility state on voice join for VVC telemetry",
        links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/voice/voice_volume_controls_eligibility.proto",
        backends = {"EventIngest"},
        throttlingPercentage = game:GetFastInt("LuaVoiceVolumeControlsEligibilityThrottleHundredthsPercent"),
        lastUpdated = {2026, 7, 7},
    }
    local v2 = {
        Enum.TelemetryStandardizedField.AddPlaceId,
        Enum.TelemetryStandardizedField.AddUniverseId,
    }

    TelemetryService:LogEvent(
        v1,
        {
            customFields = {
                playSessionId = a2.playSessionId,
                voiceSessionId = a2.voiceSessionId,
                voiceChatVolume = a2.voiceChatVolume,
                usesNewAudioApi = a2.usesNewAudioApi,
                enablesVoiceVolumeControls = a2.enablesVoiceVolumeControls,
                isEligible = a2.isEligible,
            },
            standardizedFields = v2,
        }
    )
end

function u57.reportVoiceVolumeImpressions(a1, a2)
    -- Line: 509
    -- upvalues: TelemetryService (val)
    -- types: a1: table, a2: table
    local v1 = {
        eventName = "VoiceVolumeControlsImpressions",
        description = "Records whether the voice volume slider was seen during a voice session for Voice Volume Controls telemetry. Only recorded for voice volume control eligible users",
        links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/voice/voice_volume_controls_impressions.proto",
        backends = {"EventIngest"},
        throttlingPercentage = game:GetFastInt("LuaVoiceVolumeControlsImpressionsThrottleHundredthsPercent"),
        lastUpdated = {2026, 7, 7},
    }
    local v2 = {
        Enum.TelemetryStandardizedField.AddPlaceId,
        Enum.TelemetryStandardizedField.AddUniverseId,
    }

    TelemetryService:LogEvent(
        v1,
        {
            customFields = {
                playSessionId = a2.playSessionId,
                voiceSessionId = a2.voiceSessionId,
                sliderSeen = a2.sliderSeen,
                voiceJoinTimestampMs = a2.voiceJoinTimestampMs,
                sliderSeenTimestampMs = a2.sliderSeenTimestampMs,
            },
            standardizedFields = v2,
        }
    )
end

function u57.reportVoiceRewarmShown(a1, a2)
    -- Line: 532
    -- upvalues: TelemetryService (val), u61 (val)
    -- types: a1: table, a2: boolean
    TelemetryService:LogCounter(
        u61.Shown,
        {customFields = {rearmed = tostring(a2)}},
        1
    )
end

function u57.reportVoiceRewarmClicked(a1, a2, a3)
    -- Line: 536
    -- upvalues: TelemetryService (val), u61 (val)
    -- types: a1: table, a2: boolean, a3: string?
    TelemetryService:LogCounter(
        u61.Clicked,
        {customFields = {rearmed = tostring(a2), consequence = a3 or "none"}},
        1
    )
end

function u57.reportVoiceConnected(a1, a2)
    -- Line: 544
    -- upvalues: TelemetryService (val), u76 (val)
    -- types: a1: table, a2: string?
    TelemetryService:LogCounter(
        u76.Connected,
        {customFields = {source = a2 or "none"}},
        1
    )
end

function u57.reportVoiceDisconnected(a1, a2)
    -- Line: 552
    -- upvalues: TelemetryService (val), u76 (val)
    -- types: a1: table, a2: string?
    TelemetryService:LogCounter(
        u76.Disconnected,
        {customFields = {reason = a2 or "none"}},
        1
    )
end

return u57