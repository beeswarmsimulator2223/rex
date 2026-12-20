-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.VoiceDebug.VoiceDebugOperationLabels
-- Decompile time: 3.24 ms

local u0 = {
    ice = "ICE",
    sdp = "SDP",
    ssrc = "SSRC",
    acs = "ACS",
    rtc = "RTC",
}
local u1 = {"State", "Operation", "Event"}

local function stripTrailingSuffix(a1) -- Line: 12; upvalues: u1 (val); types: a1: string
    local v1

    for i, j in u1 do
        v1 = #a1 - #j

        if v1 > 0 and a1:sub(v1 + 1) == j then
            return a1:sub(1, v1)
        end
    end

    return a1
end

local function splitPascalCase(a1) -- Line: 22; types: a1: string
    local v1, v2, v3, v4
    local v5 = {}
    local v6 = ""
    local v7 = #a1
    local v8 = a1

    for i = 1, v7 do
        v1 = v8:sub(i, i)
        v2 = v8:sub(i + 1, i + 1)
        v6 = v6 .. v1
        v3 = v1:match("%u") ~= nil
        v4 = v2:match("%u") ~= nil

        if v3 then
            if v3 and v4 and (v8:sub(i + 2, i + 2)):match("%l") then
                v5[#v5 + 1] = v6
                v6 = ""
            end
        elseif v4 or v3 and v4 and (v8:sub(i + 2, i + 2)):match("%l") then
            v5[#v5 + 1] = v6
            v6 = ""
        end
    end

    if v6 ~= "" then
        v5[#v5 + 1] = v6
    end

    return v5
end

local function canonicalizeWord(a1) -- Line: 48; upvalues: u0 (val); types: a1: string
    return u0[a1:lower()] or a1
end

local function humanizeName(a1)
    -- Line: 52
    -- upvalues: splitPascalCase (val), stripTrailingSuffix (val), u0 (val)
    -- types: a1: string
    local v1 = splitPascalCase(stripTrailingSuffix(a1))

    for i, j in v1 do
        v1[i] = u0[j:lower()] or j
    end

    return table.concat(v1, " ")
end

local u9 = {
    ClientJoinOperation = "Join",
    ClientLeaveOperation = "Leave",
    ClientPublishOperation = "Publish",
    ClientSubscribeOperation = "Subscribe",
    ClientMuteUnmuteOperation = "Mute/Unmute",
    ClientPeerLocalMuteUnmuteOperation = "Peer Local Mute/Unmute",
    ClientPeerRemoteMuteUnmuteOperation = "Peer Remote Mute/Unmute",
    ClientCullingOperation = "Culling",
    ClientICETrickleOperation = "ICE Trickle",
    ClientTurnAuthOperation = "TURN Auth",
    ClientSubscriberAudioQualityOperation = "Subscriber Audio Quality",
    ClientVoiceRtcStatsOperation = "Voice RTC Stats",
    ClientVoiceRtcStatsMonitorOperation = "Voice RTC Stats Monitor",
    ClientVoiceWebrtcConnectionChangesOperation = "WebRTC Connection Changes",
    ClientRebootOperation = "Reboot",
    ClientContextParsingOperation = "Context Parsing",
    ConnectOperation = "Connect",
}
local u10 = {
    ClientRetryJoin = "Client Retry Join",
    ClientRetryJoinWithConfig = "Client Retry Join With Config",
    VoiceChatplayerMuteStatusChangedEvent = "Player Mute Status Changed",
    SubscribeStateChange = "Subscribe State Change",
    PublishStateChange = "Publish State Change",
    JoinedVoice = "Joined Voice",
    JoinedVoiceV2 = "Joined Voice V2",
    PublishingHandshakeAcked = "Publishing Handshake Acked",
    PublishingHandshakeCompleted = "Publishing Handshake Completed",
    PublishingHandshakeInitiated = "Publishing Handshake Initiated",
    PublishingHandshakeInitiatedWithBothSdp = "Publishing Handshake Initiated (Both SDP)",
    PublishingHandshakeAckedWithBothSdp = "Publishing Handshake Acked (Both SDP)",
    PublishingHandshakeInitiatedWithCompressedSdp = "Publishing Handshake Initiated (Compressed SDP)",
    PublishingHandshakeAckedWithCompressedSdp = "Publishing Handshake Acked (Compressed SDP)",
    UpdateTurnAuthInfoRequest = "Update TURN Auth Info Request",
    ACSCleanup = "ACS Cleanup",
    ReJoinedVoice = "Rejoined Voice",
    ReJoinedVoiceV2 = "Rejoined Voice V2",
    UserTurnAuth = "User TURN Auth",
    UserTurnAuthV2 = "User TURN Auth V2",
    FetchUserTurnAuthOperationFailed = "Fetch User TURN Auth Failed",
    RelayCandidatesGathered = "Relay Candidates Gathered",
    VoiceChatClientVoiceCapability = "Client Voice Capability",
    VoiceChatClientVoiceCapabilityWithConfig = "Client Voice Capability (With Config)",
    VoiceChatPlayerMuteStateChangedClientToServer = "Player Mute State Changed (Client to Server)",
    VoiceChatPlayerMuteStateChangedServerToClient = "Player Mute State Changed (Server to Client)",
    VoiceChatSampleTaggedEventClientToServer = "Sample Tagged Event (Client to Server)",
    VoiceChatSampleTaggedEventServerToClient = "Sample Tagged Event (Server to Client)",
    VoiceSetupFailed = "Voice Setup Failed",
    SubscriptionReset = "Subscription Reset",
    SsrcUserIdMappingUpdate = "SSRC/User ID Mapping Update",
    ClientStreamSwitchAck = "Client Stream Switch Ack",
    SubscriptionHandshakeInitiated = "Subscription Handshake Initiated",
    SubscriptionHandshakeAcked = "Subscription Handshake Acked",
    SubscriptionHandshakeInitiatedWithBothSdp = "Subscription Handshake Initiated (Both SDP)",
    SubscriptionHandshakeAckedWithBothSdp = "Subscription Handshake Acked (Both SDP)",
    SubscriptionHandshakeInitiatedWithCompressedSdp = "Subscription Handshake Initiated (Compressed SDP)",
    SubscriptionHandshakeAckedWithCompressedSdp = "Subscription Handshake Acked (Compressed SDP)",
    SubscriptionHandshakeCompleted = "Subscription Handshake Completed",
    VoiceChatSubscriptionInitialBatchEmpty = "Subscription Initial Batch Empty",
    SubscriptionFeedStarted = "Subscription Feed Started",
    VoiceMigration = "Voice Migration",
    SubscriberAudioQualitySample = "Subscriber Audio Quality Sample",
}

return {
    operationTypeLabels = u9,
    eventNameLabels = u10,
    humanizeName = humanizeName,
    labelForOperationType = function(a1) -- Line: 126; upvalues: u9 (val), humanizeName (val); types: a1: string
        return u9[a1] or humanizeName(a1)
    end,
    labelForEventName = function(a1) -- Line: 130; upvalues: u10 (val), humanizeName (val); types: a1: string
        return u10[a1] or humanizeName(a1)
    end,
}