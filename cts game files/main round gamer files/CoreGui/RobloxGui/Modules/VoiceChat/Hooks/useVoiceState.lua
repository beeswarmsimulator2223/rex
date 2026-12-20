-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Hooks.useVoiceState
-- Decompile time: 11.70 ms

local UserId
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Players = game:GetService("Players")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local BlockedStatusChangedEvent = require(CorePackages.Workspace.Packages.BlockingUtility):GetBlockedStatusChangedEvent()
local default = require(script.Parent.Parent.VoiceChatServiceManager).default
local VoiceStateContext = require(RobloxGui.Modules.VoiceChat.VoiceStateContext)
local VOICE_STATE = require(CorePackages.Workspace.Packages.VoiceChat).Constants.VOICE_STATE
local LocalPlayer = Players.LocalPlayer

while not LocalPlayer do
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()

    LocalPlayer = Players.LocalPlayer
end

if not LocalPlayer then
    UserId = 0
else
    UserId = LocalPlayer.UserId

    if not UserId then
        UserId = 0
    end
end

local VoiceChatState = if not game:GetEngineFeature("VoiceChatSupported") then
    {
        Idle = 1,
        Joining = 2,
        JoiningRetry = 3,
        Joined = 4,
        Leaving = 5,
        Ended = 6,
        Failed = 7,
    }
else
    Enum.VoiceChatState
local u73 = {}
u73[VoiceChatState.Idle] = VOICE_STATE.HIDDEN
u73[VoiceChatState.Joining] = VOICE_STATE.CONNECTING
u73[VoiceChatState.JoiningRetry] = VOICE_STATE.CONNECTING
u73[VoiceChatState.Joined] = VOICE_STATE.MUTED
u73[VoiceChatState.Leaving] = VOICE_STATE.MUTED
u73[VoiceChatState.Ended] = VOICE_STATE.HIDDEN
u73[VoiceChatState.Failed] = VOICE_STATE.ERROR

local function mapVoiceChatStateToVoiceState(a1) -- Line: 74; upvalues: u73 (val), VOICE_STATE (val)
    if not u73[a1] then
        return VOICE_STATE.MUTED
    end

    return u73[a1]
end

local function mapParticipantStateToVoiceState(a1) -- Line: 82; upvalues: VOICE_STATE (val)
    local INACTIVE = VOICE_STATE.INACTIVE

    if a1.subscriptionFailed then
        return VOICE_STATE.ERROR
    end

    if not a1.subscriptionCompleted then
        return VOICE_STATE.CONNECTING
    end

    if a1.isMutedLocally then
        return VOICE_STATE.LOCAL_MUTED
    end

    if a1.isMuted then
        return VOICE_STATE.MUTED
    end

    if a1.isSignalActive then
        INACTIVE = VOICE_STATE.TALKING
    end

    return INACTIVE
end

return function(a1, a2, a3)
    -- Line: 98
    -- upvalues: default (val), React (val), VoiceStateContext (val), VOICE_STATE (val), UserId (val), u73 (val)
    -- upvalues: VoiceChatState (ref), BlockedStatusChangedEvent (val)
    -- types: a2: boolean?
    local voiceChatServiceManager

    if not a3 then
        voiceChatServiceManager = default
    else
        voiceChatServiceManager = a3.voiceChatServiceManager

        if not voiceChatServiceManager then
            voiceChatServiceManager = default
        end
    end

    local u9 = React.useContext(VoiceStateContext.Context)
    local u14, u15 = React.useState(VOICE_STATE.HIDDEN)
    local useEffect = React.useEffect
    local v1 = {}
    local voiceState = u9.voiceState
    local v2 = a2 == true
    v1[1] = a1
    v1[2] = voiceState
    v1[3] = v2

    useEffect(
        function()
            -- Line: 103
            -- upvalues: u9 (val), a1 (val), a2 (val), u15 (val), VOICE_STATE (upval), UserId (upval), u14 (val)
            -- upvalues: u73 (upval), voiceChatServiceManager (val), VoiceChatState (upval)
            -- upvalues: BlockedStatusChangedEvent (upval)
            if u9.voiceEnabled and a1 and not a2 then
                local u6 = tonumber(a1)
                local u9_2 = tostring(a1)
                local u12 = UserId == u6
                local u13 = nil
                local u14_2 = {}
                local u15_2 = false

                local function updateVoiceState(a1) -- Line: 117; upvalues: u15_2 (ref), u15 (upval)
                    if not u15_2 then
                        u15(a1)
                    end
                end

                local function setVoiceEnabled(a1)
                    -- Line: 123
                    -- upvalues: u14 (upval), u12 (val), u73 (upval), VOICE_STATE (upval)
                    -- upvalues: voiceChatServiceManager (upval), u9_2 (val), u13 (ref), VoiceChatState (upval)
                    -- upvalues: u15_2 (ref), u15 (upval)
                    local MUTED = u14

                    if not u12 then
                        local v1 = voiceChatServiceManager.participants[u9_2]

                        if v1 and not u13 then
                            MUTED = VOICE_STATE.INACTIVE

                            if v1.subscriptionFailed then
                                MUTED = VOICE_STATE.ERROR
                            elseif not v1.subscriptionCompleted then
                                MUTED = VOICE_STATE.CONNECTING
                            elseif v1.isMutedLocally then
                                MUTED = VOICE_STATE.LOCAL_MUTED
                            elseif v1.isMuted then
                                MUTED = VOICE_STATE.MUTED
                            elseif v1.isSignalActive then
                                MUTED = VOICE_STATE.TALKING
                            end
                        end
                    else
                        MUTED = if u73[a1] then u73[a1] else VOICE_STATE.MUTED
                    end

                    if a1 ~= VoiceChatState.Failed then
                        if a1 == VoiceChatState.Joined
                            and not voiceChatServiceManager.localMuted
                            and u12 then
                            MUTED = if not voiceChatServiceManager.isTalking then
                                if not voiceChatServiceManager.localMuted then
                                    VOICE_STATE.INACTIVE
                                else
                                    VOICE_STATE.MUTED
                            else
                                VOICE_STATE.TALKING
                        end
                    elseif not u12 then
                        MUTED = VOICE_STATE.HIDDEN
                    end

                    if not u15_2 then
                        u15(MUTED)
                    end
                end

                setVoiceEnabled(u9.voiceState)

                delay(
                    0,
                    function()
                        -- Line: 157
                        -- upvalues: u15_2 (ref), setVoiceEnabled (val), u9 (upval), u12 (val), u14_2 (val)
                        -- upvalues: voiceChatServiceManager (upval), VOICE_STATE (upval), u15 (upval), u9_2 (val)
                        -- upvalues: u13 (ref), u6 (val), BlockedStatusChangedEvent (upval)
                        if u15_2 then
                            return
                        end

                        setVoiceEnabled(u9.voiceState)

                        if u12 then
                            table.insert(
                                u14_2,
                                (voiceChatServiceManager.talkingChanged.Event:Connect(function(a1)
                                    -- Line: 168
                                    -- upvalues: VOICE_STATE (upval), u15_2 (upval), u15 (upval)
                                    local TALKING = if not a1 then
                                        VOICE_STATE.INACTIVE
                                    else
                                        VOICE_STATE.TALKING

                                    if not u15_2 then
                                        u15(TALKING)
                                    end
                                end))
                            )

                            table.insert(
                                u14_2,
                                (voiceChatServiceManager.muteChanged.Event:Connect(function(a1)
                                    -- Line: 175
                                    -- upvalues: VOICE_STATE (upval), u15_2 (upval), u15 (upval)
                                    local MUTED = if not a1 then
                                        VOICE_STATE.INACTIVE
                                    else
                                        VOICE_STATE.MUTED

                                    if not u15_2 then
                                        u15(MUTED)
                                    end
                                end))
                            )

                            return
                        end

                        table.insert(
                            u14_2,
                            (voiceChatServiceManager.participantsUpdate.Event:Connect(function(a1)
                                -- Line: 183
                                -- upvalues: u9_2 (upval), u13 (upval), VOICE_STATE (upval), u15_2 (upval), u15 (upval)
                                local v1 = a1[u9_2]

                                if v1 and not u13 then
                                    local INACTIVE = VOICE_STATE.INACTIVE

                                    if v1.subscriptionFailed then
                                        INACTIVE = VOICE_STATE.ERROR
                                    elseif not v1.subscriptionCompleted then
                                        INACTIVE = VOICE_STATE.CONNECTING
                                    elseif v1.isMutedLocally then
                                        INACTIVE = VOICE_STATE.LOCAL_MUTED
                                    elseif v1.isMuted then
                                        INACTIVE = VOICE_STATE.MUTED
                                    elseif v1.isSignalActive then
                                        INACTIVE = VOICE_STATE.TALKING
                                    end

                                    if u15_2 then
                                        return
                                    end

                                    u15(INACTIVE)

                                    return
                                end

                                local HIDDEN = VOICE_STATE.HIDDEN

                                if not u15_2 then
                                    u15(HIDDEN)
                                end
                            end))
                        )

                        table.insert(
                            u14_2,
                            (voiceChatServiceManager.participantLeft.Event:Connect(function(a1, a2)
                                -- Line: 195
                                -- upvalues: u6 (upval), VOICE_STATE (upval), u15_2 (upval), u15 (upval)
                                if a2 == u6 then
                                    local HIDDEN = VOICE_STATE.HIDDEN

                                    if not u15_2 then
                                        u15(HIDDEN)
                                    end
                                end
                            end))
                        )

                        table.insert(
                            u14_2,
                            (voiceChatServiceManager.participantJoined.Event:Connect(function(a1, a2)
                                -- Line: 204
                                -- upvalues: u6 (upval), VOICE_STATE (upval), u15_2 (upval), u15 (upval)
                                if a2 == u6 then
                                    local HIDDEN = VOICE_STATE.HIDDEN

                                    if not u15_2 then
                                        u15(HIDDEN)
                                    end
                                end
                            end))
                        )

                        table.insert(
                            u14_2,
                            (BlockedStatusChangedEvent:Connect(function(a1, a2)
                                -- Line: 215
                                -- upvalues: u6 (upval), u13 (upval), VOICE_STATE (upval), u15_2 (upval), u15 (upval)
                                -- upvalues: voiceChatServiceManager (upval), u9_2 (upval)
                                if u6 == a1 then
                                    if not a2 then
                                        u13 = nil
                                        local v1 = voiceChatServiceManager.participants[u9_2]

                                        if not v1 then
                                            local HIDDEN_2 = VOICE_STATE.HIDDEN

                                            if not u15_2 then
                                                u15(HIDDEN_2)
                                            end
                                        else
                                            local INACTIVE = VOICE_STATE.INACTIVE

                                            if v1.subscriptionFailed then
                                                INACTIVE = VOICE_STATE.ERROR
                                            elseif not v1.subscriptionCompleted then
                                                INACTIVE = VOICE_STATE.CONNECTING
                                            elseif v1.isMutedLocally then
                                                INACTIVE = VOICE_STATE.LOCAL_MUTED
                                            elseif v1.isMuted then
                                                INACTIVE = VOICE_STATE.MUTED
                                            elseif v1.isSignalActive then
                                                INACTIVE = VOICE_STATE.TALKING
                                            end

                                            if not u15_2 then
                                                u15(INACTIVE)
                                            end
                                        end
                                    else
                                        u13 = true
                                        local HIDDEN = VOICE_STATE.HIDDEN

                                        if not u15_2 then
                                            u15(HIDDEN)
                                        end
                                    end
                                end
                            end))
                        )
                    end
                )

                return function() -- Line: 235; upvalues: u15_2 (ref), u14_2 (val)
                    u15_2 = true
                    delay(
                        0,
                        function() -- Line: 238; upvalues: u14_2 (upval)
                            for i, j in u14_2 do
                                j:disconnect()
                            end
                        end
                    )
                end
            end

            u15(VOICE_STATE.HIDDEN)

            return function() -- Line: 106
            end
        end,
        v1
    )

    return u14
end