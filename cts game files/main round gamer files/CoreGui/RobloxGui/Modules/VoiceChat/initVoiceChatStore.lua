-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.initVoiceChatStore
-- Decompile time: 12.03 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Players = game:GetService("Players")
local FFlagEnableVoiceChatStorybookFix = require(RobloxGui.Modules.Flags.FFlagEnableVoiceChatStorybookFix)
local GetFFlagLocalMutedNilFix = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagLocalMutedNilFix
local VoiceEnabledChanged = require(script.Parent.Actions.VoiceEnabledChanged)
local VoiceStateChanged = require(script.Parent.Actions.VoiceStateChanged)
local ParticipantAdded = require(script.Parent.Actions.ParticipantAdded)
local ParticipantRemoved = require(script.Parent.Actions.ParticipantRemoved)
local PlayerRemoved = require(script.Parent.Actions.PlayerRemoved)
local default = require(script.Parent.VoiceChatServiceManager).default
local Constants = (require(CorePackages.Workspace.Packages.VoiceChat)).Constants
local BlockingUtility = require(CorePackages.Workspace.Packages.BlockingUtility)
local u84 = require(RobloxGui.Modules.VoiceChat.Logger)(script.Name)
local VOICE_STATE = if not FFlagEnableVoiceChatStorybookFix() then
    default.VOICE_STATE
else
    Constants.VOICE_STATE

local function shorten(a1) -- Line: 28
    return "..." .. string.sub(tostring(a1), -4)
end

local u91 = nil

local function setVoiceEnabled(a1, a2)
    -- Line: 34
    -- upvalues: Players (val), VoiceEnabledChanged (val), u91 (ref), u84 (val), VoiceStateChanged (val)
    -- upvalues: VOICE_STATE (ref), GetFFlagLocalMutedNilFix (val), default (val)
    local v1
    local v2 = tostring(Players.LocalPlayer.UserId)

    a2:dispatch((VoiceEnabledChanged(a1 ~= Enum.VoiceChatState.Ended)))

    if u91[a1] then
        a2:dispatch((VoiceStateChanged(v2, u91[a1])))
    else
        u84:warning("LOCAL_STATE_MAP does not exist for {} state", a1)
        a2:dispatch((VoiceStateChanged(v2, VOICE_STATE.MUTED)))
    end

    if a1 ~= Enum.VoiceChatState.Failed then
        if a1 == Enum.VoiceChatState.Joined
            and (if not GetFFlagLocalMutedNilFix then
                not default.localMuted
            else
                default.localMuted == false) then
            a2:dispatch((VoiceStateChanged(v2, VOICE_STATE.INACTIVE)))
        end

        return
    end

    for k, v in pairs(Players:GetPlayers()) do
        v1 = tostring(v.UserId)

        if v ~= Players.LocalPlayer then
            a2:dispatch((VoiceStateChanged(v1, VOICE_STATE.HIDDEN)))
        end
    end
end

local function u100(a1)
    -- Line: 64
    -- upvalues: u91 (ref), VOICE_STATE (ref), default (val), u84 (val), Players (val), ParticipantAdded (val)
    -- upvalues: PlayerRemoved (val), ParticipantRemoved (val), VoiceStateChanged (val), BlockingUtility (val)
    -- upvalues: setVoiceEnabled (val)
    local v1 = {}
    v1[Enum.VoiceChatState.Idle] = VOICE_STATE.HIDDEN
    v1[Enum.VoiceChatState.Joining] = VOICE_STATE.CONNECTING
    v1[Enum.VoiceChatState.JoiningRetry] = VOICE_STATE.CONNECTING
    v1[Enum.VoiceChatState.Joined] = VOICE_STATE.MUTED
    v1[Enum.VoiceChatState.Leaving] = VOICE_STATE.MUTED
    v1[Enum.VoiceChatState.Ended] = VOICE_STATE.HIDDEN
    v1[Enum.VoiceChatState.Failed] = VOICE_STATE.ERROR
    u91 = v1
    v1 = default:getService()

    if not v1 then
        u84:debug("VoiceChatService is not available")
        return
    end

    local UserId = Players.LocalPlayer.UserId

    for k, v in pairs(Players:GetPlayers()) do
        u84:trace("Adding existing player {}", "..." .. (string.sub(tostring(v.UserId), -4)))
        a1:dispatch((ParticipantAdded((tostring(v.UserId)))))
    end

    Players.PlayerAdded:Connect(function(a1_2) -- Line: 88; upvalues: u84 (upval), a1 (val), ParticipantAdded (upval)
        u84:trace("Adding joining player {}", "..." .. (string.sub(tostring(a1_2.UserId), -4)))
        a1:dispatch((ParticipantAdded((tostring(a1_2.userId)))))
    end)

    Players.PlayerRemoving:Connect(function(a1_2)
        -- Line: 93
        -- upvalues: u84 (upval), a1 (val), PlayerRemoved (upval), ParticipantRemoved (upval)
        u84:trace("Removing player {}", "..." .. (string.sub(tostring(a1_2.UserId), -4)))
        a1:dispatch((PlayerRemoved((tostring(a1_2.userId)))))
        a1:dispatch((ParticipantRemoved((tostring(a1_2.userId)))))
    end)

    a1:dispatch((VoiceStateChanged(UserId, VOICE_STATE.HIDDEN)))

    default.muteChanged.Event:Connect(function(a1_2)
        -- Line: 101
        -- upvalues: u84 (upval), VOICE_STATE (upval), a1 (val), VoiceStateChanged (upval), UserId (val)
        u84:debug("Mute changed to {}", a1_2)
        a1:dispatch((VoiceStateChanged(UserId, a1_2 and VOICE_STATE.MUTED or VOICE_STATE.INACTIVE)))
    end)

    default.participantsUpdate.Event:Connect(function(a1_2)
        -- Line: 107
        -- upvalues: VOICE_STATE (upval), u84 (upval), a1 (val), VoiceStateChanged (upval)
        local INACTIVE

        for k, v in pairs(a1_2) do
            INACTIVE = VOICE_STATE.INACTIVE

            if v.subscriptionFailed then
                INACTIVE = VOICE_STATE.ERROR
            elseif not v.subscriptionCompleted then
                INACTIVE = VOICE_STATE.CONNECTING
            elseif v.isMutedLocally then
                INACTIVE = VOICE_STATE.LOCAL_MUTED
            elseif v.isMuted then
                INACTIVE = VOICE_STATE.MUTED
            elseif v.isSignalActive then
                INACTIVE = VOICE_STATE.TALKING
            end

            u84:trace("Participant update for {}, voice state {}", k, INACTIVE)
            a1:dispatch((VoiceStateChanged(k, INACTIVE)))
        end
    end)

    default.talkingChanged.Event:Connect(function(a1_2)
        -- Line: 128
        -- upvalues: a1 (val), VoiceStateChanged (upval), UserId (val), VOICE_STATE (upval)
        if a1_2 then
            a1:dispatch((VoiceStateChanged(UserId, VOICE_STATE.TALKING)))
            return
        end

        a1:dispatch((VoiceStateChanged(UserId, VOICE_STATE.INACTIVE)))
    end)

    ;(BlockingUtility:GetBlockedStatusChangedEvent()):Connect(function(a1_2, a2)
        -- Line: 139
        -- upvalues: a1 (val), ParticipantRemoved (upval), ParticipantAdded (upval)
        if a2 then
            a1:dispatch((ParticipantRemoved((tostring(a1_2)))))
            return
        end

        a1:dispatch((ParticipantAdded((tostring(a1_2)))))
    end)

    u84:debug("Initial voice state is {}", v1.VoiceChatState)
    setVoiceEnabled(v1.VoiceChatState, a1)

    v1.StateChanged:Connect(function(a1_2, a2) -- Line: 149; upvalues: u84 (upval), setVoiceEnabled (upval), a1 (val)
        u84:debug("Voice state changed to {}", a2)
        setVoiceEnabled(a2, a1)
    end)
end

return function(a1) -- Line: 155; upvalues: default (val), u100 (val), u84 (val)
    if game:GetEngineFeature("VoiceChatSupported") then
        ((default:asyncInit()):andThen(function() -- Line: 158; upvalues: default (upval), u100 (upval), a1 (val)
            default:SetupParticipantListeners()
            u100(a1)
        end)):catch(function() -- Line: 162; upvalues: u84 (upval)
            u84:warning("Failed to init VoiceChatServiceManager")
        end)
    end
end