-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PeopleService.PeopleService.ButtonStores.PeopleVoiceChatStore
-- Decompile time: 46.21 ms

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local RunService = game:GetService("RunService")
local VoiceChatService = game:GetService("VoiceChatService")
local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Signals = require(Parent_2.Signals)
local Modules = CoreGui:WaitForChild("RobloxGui"):WaitForChild("Modules")
local VoiceChat = Modules:WaitForChild("VoiceChat")
local Flags = Modules:WaitForChild("Flags")
local default = require(VoiceChat:WaitForChild("VoiceChatServiceManager")).default
local Constants = require(VoiceChat:WaitForChild("Constants"))
local VOICE_STATE = Constants.VOICE_STATE
local u63 = require(Parent_2.ExpChat).Stores.GetVoiceStore(false)
local u72 = (require(Parent_2.CoreScriptsInitializer)).CoreLogger:new(script.Name)
local GetFFlagVoiceChatUILogging = require(Flags:WaitForChild("GetFFlagVoiceChatUILogging"))
local GetFFlagAddPeoplePageCardLayout = require(Parent.Flags).GetFFlagAddPeoplePageCardLayout
local FFlagVoiceVolumeControlsPerUserPlayerListButton = require(Parent.Flags).FFlagVoiceVolumeControlsPerUserPlayerListButton
local FFlagVoiceVolumeControlsPerUserPlayerGridMenu = require(Parent.Flags).FFlagVoiceVolumeControlsPerUserPlayerGridMenu
local FFlagVoiceChatVolumePerUserMuteVolumeSync = require(Parent.Flags).FFlagVoiceChatVolumePerUserMuteVolumeSync
local FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry = require(Parent.Flags).FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry
local VoiceVolumeControlsEligibility = require(Parent_2.VoiceChatCore).VoiceVolumeControlsEligibility
local u108 = game:DefineFastFlag("LuaFlagVoiceChatDisableSubscribeRetryForMultistream", true)
local EngineFeature = game:GetEngineFeature("VoiceChatMultistreamSubscriptionsEnabled")
local Constants_2 = require(Parent.Constants)
local FRAME_BUFFER = Constants_2.VOICE_CHAT.MIC_ANIMATION.FRAME_BUFFER
local ICONS = Constants_2.VOICE_CHAT.ICONS
local VOICE_VOLUME = Constants_2.VOICE_CHAT.VOICE_VOLUME
local PlayerMuteStatusIcons = default.PlayerMuteStatusIcons

return ((function()
    -- Line: 84
    -- upvalues: Signals (val), FFlagVoiceVolumeControlsPerUserPlayerListButton (val)
    -- upvalues: FFlagVoiceVolumeControlsPerUserPlayerGridMenu (val), RunService (val), FRAME_BUFFER (val)
    -- upvalues: PlayerMuteStatusIcons (val), default (val), u63 (val), Players (val), VOICE_STATE (val)
    -- upvalues: FFlagVoiceChatVolumePerUserMuteVolumeSync (val), Constants (val), VOICE_VOLUME (val), u108 (val)
    -- upvalues: EngineFeature (val), ICONS (val), GetFFlagAddPeoplePageCardLayout (val)
    -- upvalues: VoiceVolumeControlsEligibility (val), VoiceChatService (val), GetFFlagVoiceChatUILogging (val)
    -- upvalues: u72 (val), FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry (val), Parent (val)
    local u3, u4 = Signals.createSignal(false)
    local u8, u9 = Signals.createSignal(false)
    local u13, u14 = Signals.createSignal(nil)
    local u18, u19 = Signals.createSignal(false)
    local v1 = nil
    local u30 = nil

    if FFlagVoiceVolumeControlsPerUserPlayerListButton or FFlagVoiceVolumeControlsPerUserPlayerGridMenu then
        local v2, v3 = Signals.createSignal(false)
        v1 = v2
        u30 = v3
    end

    local u33 = if FFlagVoiceVolumeControlsPerUserPlayerListButton then
        {}
    else
        if not FFlagVoiceVolumeControlsPerUserPlayerGridMenu then nil else {}
    local u35 = nil
    local u39, u40 = Signals.createSignal(0)
    local u44, u45 = Signals.createSignal(0)
    local u46 = 0
    local u47 = nil

    local function startMicAnimation()
        -- Line: 109
        -- upvalues: u47 (ref), RunService (upval), u18 (val), u46 (ref), FRAME_BUFFER (upval), u40 (val), u45 (val)
        if u47 then
            return
        end

        u47 = RunService.RenderStepped:Connect(function()
            -- Line: 114
            -- upvalues: u18 (upval), u46 (upval), FRAME_BUFFER (upval), u40 (upval), u45 (upval)
            local v1

            if not u18(false) then
                u46 = u46 + 1
                v1 = u46

                if FRAME_BUFFER < v1 then
                    v1 = math.random()
                    u45(v1)

                    u46 = 0
                end

                return
            end

            u46 = u46 + 1

            if not (FRAME_BUFFER < u46) then
                return
            end

            v1 = math.random()
            u40(v1)

            u46 = 0
        end)
    end

    local function stopMicAnimation() -- Line: 135; upvalues: u47 (ref)
        if u47 then
            u47:Disconnect()

            u47 = nil
        end
    end

    local u66 = Signals.createComputed(function(a1)
        -- Line: 165
        -- upvalues: u3 (val), default (upval), u63 (upval), Players (upval), VOICE_STATE (upval)
        if u3(a1) and default.voiceUIVisible then
            local v1
            local v2 = u63.getVoiceParticipants(a1)

            if not v2 then
                return false
            end

            for k, v in pairs(v2) do
                v1 = tonumber(k)

                if v1
                    and Players.LocalPlayer
                    and v1 ~= Players.LocalPlayer.UserId
                    and v ~= VOICE_STATE.LOCAL_MUTED then
                    return false
                end
            end

            return true
        end

        return false
    end)
    local u69 = nil

    if FFlagVoiceChatVolumePerUserMuteVolumeSync then
        function u69(a1, a2)
            -- Line: 193
            -- upvalues: default (upval), Players (upval), Constants (upval), VOICE_VOLUME (upval)
            -- types: a1: number, a2: boolean
            local v1 = tonumber(a1)

            if not v1 then
                return
            end

            local coreVoiceManager = default.coreVoiceManager

            if not a2 and coreVoiceManager and coreVoiceManager.muteAll then
                coreVoiceManager.muteAll = false

                if coreVoiceManager.muteAllChanged then
                    coreVoiceManager.muteAllChanged:Fire(false)
                end

                local v2 = {}
                local LocalPlayer = Players.LocalPlayer

                for i, j in Players:GetPlayers() do
                    if LocalPlayer and j.UserId ~= LocalPlayer.UserId and j.UserId ~= v1 then
                        table.insert(v2, j.UserId)
                    end
                end

                if #v2 > 0 then
                    default:ToggleMuteSome(v2, true, Constants.VOICE_GROUP_TYPE.ALL, Constants.VOICE_CONTEXT_TYPE.IN_GAME_MENU)
                end
            end

            default:ToggleMuteSome(
                {v1},
                a2,
                Constants.VOICE_GROUP_TYPE.ALL,
                Constants.VOICE_CONTEXT_TYPE.IN_GAME_MENU
            )

            if not a2 then
                local PlayerByUserId = Players:GetPlayerByUserId(v1)

                if PlayerByUserId and PlayerByUserId.VoiceChatVolume == VOICE_VOLUME.MIN then
                    PlayerByUserId.VoiceChatVolume = VOICE_VOLUME.DEFAULT
                end
            end
        end
    end

    local v4 = if not GetFFlagAddPeoplePageCardLayout() then
        nil
    else
        function(a1) -- Line: 391; upvalues: Signals (upval), u63 (upval), VOICE_STATE (upval); types: a1: number
            return Signals.createComputed(function(a1_2)
                -- Line: 392
                -- upvalues: u63 (upval), a1 (val), VOICE_STATE (upval)
                return u63.getOrCreateVoiceState(a1)(a1_2) == VOICE_STATE.TALKING
            end)
        end

    local function updateVolumeControlEligibility(a1)
        -- Line: 399
        -- upvalues: u30 (ref), default (upval), VoiceVolumeControlsEligibility (upval), VoiceChatService (upval)
        -- types: a1: userdata?
        if not game:IsLoaded() then
            u30(false)
            return
        end

        local v1 = default:getService()
        local v2 = (a1 or v1 and v1.VoiceChatState) == Enum.VoiceChatState.Joined

        u30(VoiceVolumeControlsEligibility.isVoiceChatVolumeSliderVisible(v2, VoiceChatService.UseNewAudioApi))
    end

    local function initializeVoiceChat()
        -- Line: 414
        -- upvalues: default (upval), u4 (val), Players (upval), u63 (upval), u14 (val), u19 (val), u9 (val), u47 (ref)
        -- upvalues: RunService (upval), u18 (val), u46 (ref), FRAME_BUFFER (upval), u40 (val), u45 (val)
        -- upvalues: FFlagVoiceVolumeControlsPerUserPlayerListButton (upval)
        -- upvalues: FFlagVoiceVolumeControlsPerUserPlayerGridMenu (upval), u33 (val), u35 (ref)
        -- upvalues: updateVolumeControlEligibility (val), VoiceChatService (upval), GetFFlagVoiceChatUILogging (upval)
        -- upvalues: u72 (upval)
        if not game:GetEngineFeature("VoiceChatSupported") then
            return
        end

        ;((default:asyncInit()):andThen(function()
            -- Line: 421
            -- upvalues: u4 (upval), default (upval), Players (upval), u63 (upval), u14 (upval), u19 (upval), u9 (upval)
            -- upvalues: u47 (upval), RunService (upval), u18 (upval), u46 (upval), FRAME_BUFFER (upval), u40 (upval)
            -- upvalues: u45 (upval), FFlagVoiceVolumeControlsPerUserPlayerListButton (upval)
            -- upvalues: FFlagVoiceVolumeControlsPerUserPlayerGridMenu (upval), u33 (upval), u35 (upval)
            -- upvalues: updateVolumeControlEligibility (upval), VoiceChatService (upval)
            local LocalPlayer, UserId
            u4(true)
            default:SetupParticipantListeners()

            for k, v in pairs(default.participants) do
                LocalPlayer = Players.LocalPlayer

                if LocalPlayer then
                    UserId = LocalPlayer.UserId

                    if k ~= tostring(UserId) then
                        u63.handleVoiceParticipantAdded(k)
                    end
                end
            end

            if default.participants and next(default.participants) then
                u63.handleVoiceParticipantsChanged(default.participants)
            end

            default.muteChanged.Event:Connect(function(a1) -- Line: 438; upvalues: u14 (upval)
                u14(a1)
            end)

            default.talkingChanged.Event:Connect(function(a1) -- Line: 443; upvalues: u19 (upval)
                u19(a1)
            end)

            u14(default.localMuted)
            u19(default.isTalking)

            default.participantsUpdate.Event:Connect(function(a1) -- Line: 452; upvalues: u63 (upval)
                u63.handleVoiceParticipantsChanged(a1)
            end)

            default.participantJoined.Event:Connect(function(a1, a2) -- Line: 456; upvalues: u63 (upval)
                u63.handleVoiceParticipantAdded((tostring(a2)))
            end)

            default.participantLeft.Event:Connect(function(a1, a2) -- Line: 460; upvalues: u63 (upval)
                u63.handleVoiceParticipantRemoved((tostring(a2)))
            end)

            default.showVoiceUI.Event:Connect(function()
                -- Line: 465
                -- upvalues: u9 (upval), u47 (upval), RunService (upval), u18 (upval), u46 (upval), FRAME_BUFFER (upval)
                -- upvalues: u40 (upval), u45 (upval)
                u9(true)

                if u47 then
                    return
                end

                u47 = RunService.RenderStepped:Connect(function()
                    -- Line: 114
                    -- upvalues: u18 (upval), u46 (upval), FRAME_BUFFER (upval), u40 (upval), u45 (upval)
                    local v1

                    if not u18(false) then
                        u46 = u46 + 1
                        v1 = u46

                        if FRAME_BUFFER < v1 then
                            v1 = math.random()
                            u45(v1)

                            u46 = 0
                        end

                        return
                    end

                    u46 = u46 + 1

                    if not (FRAME_BUFFER < u46) then
                        return
                    end

                    v1 = math.random()
                    u40(v1)

                    u46 = 0
                end)
            end)

            default.hideVoiceUI.Event:Connect(function() -- Line: 470; upvalues: u9 (upval), u47 (upval)
                u9(false)

                if u47 then
                    u47:Disconnect()

                    u47 = nil
                end
            end)

            if default.voiceUIVisible then
                u9(true)
            end

            if not u47 then
                u47 = RunService.RenderStepped:Connect(function()
                    -- Line: 114
                    -- upvalues: u18 (upval), u46 (upval), FRAME_BUFFER (upval), u40 (upval), u45 (upval)
                    local v1

                    if not u18(false) then
                        u46 = u46 + 1
                        v1 = u46

                        if FRAME_BUFFER < v1 then
                            v1 = math.random()
                            u45(v1)

                            u46 = 0
                        end

                        return
                    end

                    u46 = u46 + 1

                    if not (FRAME_BUFFER < u46) then
                        return
                    end

                    v1 = math.random()
                    u40(v1)

                    u46 = 0
                end)
            end

            if not FFlagVoiceVolumeControlsPerUserPlayerListButton
                and not FFlagVoiceVolumeControlsPerUserPlayerGridMenu then
                return
            end

            local u102 = u33

            function u35(a1, a2) -- Line: 485; upvalues: updateVolumeControlEligibility (upval)
                updateVolumeControlEligibility(a2)
            end

            default:subscribe("OnStateChanged", u35)

            local function subscribeToEligibilityProperty(a1)
                -- Line: 490
                -- upvalues: VoiceChatService (upval), updateVolumeControlEligibility (upval), u102 (val)
                -- types: a1: string
                local success, err = pcall(function()
                    -- Line: 491
                    -- upvalues: VoiceChatService (upval), a1 (val), updateVolumeControlEligibility (upval)
                    return (VoiceChatService:GetPropertyChangedSignal(a1)):Connect(function()
                        -- Line: 492
                        -- upvalues: updateVolumeControlEligibility (upval)
                        updateVolumeControlEligibility()
                    end)
                end)

                if success then
                    table.insert(u102, err)
                end
            end

            local u111 = "UseNewAudioApi"
            local success, err = pcall(function()
                -- Line: 491
                -- upvalues: VoiceChatService (upval), u111 (val), updateVolumeControlEligibility (upval)
                return (VoiceChatService:GetPropertyChangedSignal(u111)):Connect(function()
                    -- Line: 492
                    -- upvalues: updateVolumeControlEligibility (upval)
                    updateVolumeControlEligibility()
                end)
            end)

            if success then
                table.insert(u102, err)
            end

            local u120 = "EnableVoiceVolumeControls"
            local success_2, err_2 = pcall(function()
                -- Line: 491
                -- upvalues: VoiceChatService (upval), u120 (val), updateVolumeControlEligibility (upval)
                return (VoiceChatService:GetPropertyChangedSignal(u120)):Connect(function()
                    -- Line: 492
                    -- upvalues: updateVolumeControlEligibility (upval)
                    updateVolumeControlEligibility()
                end)
            end)

            if success_2 then
                table.insert(u102, err_2)
            end

            if game:IsLoaded() then
                updateVolumeControlEligibility()
                return
            end

            table.insert(u102, (game.Loaded:Connect(updateVolumeControlEligibility)))
        end)):catch(function(a1) -- Line: 511; upvalues: GetFFlagVoiceChatUILogging (upval), u72 (upval), u47 (upval)
            if GetFFlagVoiceChatUILogging() then
                u72:warning("Failed to init VoiceChatServiceManager")
            end

            if u47 then
                u47:Disconnect()

                u47 = nil
            end
        end)
    end

    local function getPlayerVoiceVolume(a1)
        -- Line: 520
        -- upvalues: FFlagVoiceVolumeControlsPerUserPlayerListButton (upval)
        -- upvalues: FFlagVoiceVolumeControlsPerUserPlayerGridMenu (upval), Players (upval)
        -- upvalues: FFlagVoiceChatVolumePerUserMuteVolumeSync (upval), u63 (upval), VOICE_STATE (upval)
        -- upvalues: VOICE_VOLUME (upval)
        -- types: a1: number
        if not FFlagVoiceVolumeControlsPerUserPlayerListButton
            and not FFlagVoiceVolumeControlsPerUserPlayerGridMenu then
            return VOICE_VOLUME.DEFAULT
        end

        local PlayerByUserId = Players:GetPlayerByUserId(a1)

        if not PlayerByUserId then
            return VOICE_VOLUME.DEFAULT
        end

        if FFlagVoiceChatVolumePerUserMuteVolumeSync
            and (u63.getOrCreateVoiceState(a1)(false)) == VOICE_STATE.LOCAL_MUTED then
            return VOICE_VOLUME.MIN
        end

        return PlayerByUserId.VoiceChatVolume
    end

    local function subscribePlayerVoiceVolume(a1, a2)
        -- Line: 537
        -- upvalues: FFlagVoiceVolumeControlsPerUserPlayerListButton (upval)
        -- upvalues: FFlagVoiceVolumeControlsPerUserPlayerGridMenu (upval), Players (upval)
        -- upvalues: FFlagVoiceChatVolumePerUserMuteVolumeSync (upval), u63 (upval), VOICE_STATE (upval)
        -- upvalues: VOICE_VOLUME (upval), Signals (upval)
        -- types: a1: number, a2: function
        if not FFlagVoiceVolumeControlsPerUserPlayerListButton
            and not FFlagVoiceVolumeControlsPerUserPlayerGridMenu then
            return function() -- Line: 539
            end
        end

        local PlayerByUserId = Players:GetPlayerByUserId(a1)

        if not PlayerByUserId then
            return function() -- Line: 543
            end
        end

        local u20 = (PlayerByUserId:GetPropertyChangedSignal("VoiceChatVolume")):Connect(function()
            -- Line: 545
            -- upvalues: a2 (val), a1 (val), FFlagVoiceVolumeControlsPerUserPlayerListButton (upval)
            -- upvalues: FFlagVoiceVolumeControlsPerUserPlayerGridMenu (upval), Players (upval)
            -- upvalues: FFlagVoiceChatVolumePerUserMuteVolumeSync (upval), u63 (upval), VOICE_STATE (upval)
            -- upvalues: VOICE_VOLUME (upval)
            local MIN, PlayerByUserId
            local v1 = a1

            if FFlagVoiceVolumeControlsPerUserPlayerListButton then
                PlayerByUserId = Players:GetPlayerByUserId(v1)
                MIN = if not PlayerByUserId then
                    VOICE_VOLUME.DEFAULT
                else
                    if not FFlagVoiceChatVolumePerUserMuteVolumeSync then
                        PlayerByUserId.VoiceChatVolume
                    else
                        if (u63.getOrCreateVoiceState(v1)(false)) ~= VOICE_STATE.LOCAL_MUTED then
                            PlayerByUserId.VoiceChatVolume
                        else
                            VOICE_VOLUME.MIN
            elseif not FFlagVoiceVolumeControlsPerUserPlayerGridMenu then
                MIN = VOICE_VOLUME.DEFAULT
            else
                PlayerByUserId = Players:GetPlayerByUserId(v1)
                MIN = if not PlayerByUserId then
                    VOICE_VOLUME.DEFAULT
                else
                    if not FFlagVoiceChatVolumePerUserMuteVolumeSync then
                        PlayerByUserId.VoiceChatVolume
                    else
                        if (u63.getOrCreateVoiceState(v1)(false)) ~= VOICE_STATE.LOCAL_MUTED then
                            PlayerByUserId.VoiceChatVolume
                        else
                            VOICE_VOLUME.MIN
            end

            a2(MIN)
        end)
        local u31 = nil

        if FFlagVoiceChatVolumePerUserMuteVolumeSync then
            local u26 = Signals.createComputed(function(a1_2)
                -- Line: 379
                -- upvalues: a1 (val), u63 (upval), VOICE_STATE (upval)
                if not a1 then
                    return false
                end

                return u63.getOrCreateVoiceState(a1)(a1_2) == VOICE_STATE.LOCAL_MUTED
            end)
            u31 = Signals.createEffect(function(a1_2)
                -- Line: 552
                -- upvalues: u26 (val), a2 (val), a1 (val), FFlagVoiceVolumeControlsPerUserPlayerListButton (upval)
                -- upvalues: FFlagVoiceVolumeControlsPerUserPlayerGridMenu (upval), Players (upval)
                -- upvalues: FFlagVoiceChatVolumePerUserMuteVolumeSync (upval), u63 (upval), VOICE_STATE (upval)
                -- upvalues: VOICE_VOLUME (upval)
                local MIN, PlayerByUserId
                u26(a1_2)

                local v1 = a1

                if FFlagVoiceVolumeControlsPerUserPlayerListButton then
                    PlayerByUserId = Players:GetPlayerByUserId(v1)
                    MIN = if not PlayerByUserId then
                        VOICE_VOLUME.DEFAULT
                    else
                        if not FFlagVoiceChatVolumePerUserMuteVolumeSync then
                            PlayerByUserId.VoiceChatVolume
                        else
                            if (u63.getOrCreateVoiceState(v1)(false))
                                ~= VOICE_STATE.LOCAL_MUTED then
                                PlayerByUserId.VoiceChatVolume
                            else
                                VOICE_VOLUME.MIN
                elseif not FFlagVoiceVolumeControlsPerUserPlayerGridMenu then
                    MIN = VOICE_VOLUME.DEFAULT
                else
                    PlayerByUserId = Players:GetPlayerByUserId(v1)
                    MIN = if not PlayerByUserId then
                        VOICE_VOLUME.DEFAULT
                    else
                        if not FFlagVoiceChatVolumePerUserMuteVolumeSync then
                            PlayerByUserId.VoiceChatVolume
                        else
                            if (u63.getOrCreateVoiceState(v1)(false))
                                ~= VOICE_STATE.LOCAL_MUTED then
                                PlayerByUserId.VoiceChatVolume
                            else
                                VOICE_VOLUME.MIN
                end

                a2(MIN)
            end)
        end

        return function() -- Line: 558; upvalues: u20 (val), u31 (ref)
            u20:Disconnect()

            if u31 then
                u31()
            end
        end
    end

    local function setPlayerVoiceVolume(a1, a2)
        -- Line: 566
        -- upvalues: FFlagVoiceVolumeControlsPerUserPlayerListButton (upval)
        -- upvalues: FFlagVoiceVolumeControlsPerUserPlayerGridMenu (upval), Players (upval)
        -- upvalues: FFlagVoiceChatVolumePerUserMuteVolumeSync (upval), u69 (ref), u63 (upval), VOICE_STATE (upval)
        -- upvalues: VOICE_VOLUME (upval)
        -- types: a1: number, a2: number
        if not FFlagVoiceVolumeControlsPerUserPlayerListButton
            and not FFlagVoiceVolumeControlsPerUserPlayerGridMenu then
            return
        end

        local PlayerByUserId = Players:GetPlayerByUserId(a1)

        if not PlayerByUserId then
            return
        end

        if FFlagVoiceChatVolumePerUserMuteVolumeSync and u69 then
            local v1 = (u63.getOrCreateVoiceState(a1)(false)) == VOICE_STATE.LOCAL_MUTED
            local v2 = math.clamp(a2, VOICE_VOLUME.MIN, VOICE_VOLUME.MAX)

            if v2 == VOICE_VOLUME.MIN then
                PlayerByUserId.VoiceChatVolume = VOICE_VOLUME.MIN

                if v1 then
                    return
                end

                u69(a1, true)

                return
            end

            PlayerByUserId.VoiceChatVolume = v2

            if not v1 then
                return
            end

            u69(a1, false)

            return
        end

        PlayerByUserId.VoiceChatVolume = math.clamp(a2, VOICE_VOLUME.MIN, VOICE_VOLUME.MAX)
    end

    local function getVoiceSessionId() -- Line: 592; upvalues: default (upval)
        local u0 = nil

        if pcall(function() -- Line: 594; upvalues: u0 (ref), default (upval)
                u0 = default:GetSessionId()
            end)
            and u0 ~= nil
            and u0 ~= "" then
            return u0
        end

        return nil
    end

    local function cleanup()
        -- Line: 604
        -- upvalues: u47 (ref), FFlagVoiceVolumeControlsPerUserPlayerListButton (upval)
        -- upvalues: FFlagVoiceVolumeControlsPerUserPlayerGridMenu (upval), u35 (ref), default (upval), u33 (val)
        local v1

        if u47 then
            u47:Disconnect()

            u47 = nil
        end

        if FFlagVoiceVolumeControlsPerUserPlayerListButton then
            if u35 then
                default:unsubscribe("OnStateChanged", u35)

                u35 = nil
            end

            v1 = u33

            for i, j in v1 do
                j:Disconnect()
            end

            table.clear(v1)
        elseif FFlagVoiceVolumeControlsPerUserPlayerGridMenu then
            if u35 then
                default:unsubscribe("OnStateChanged", u35)

                u35 = nil
            end

            v1 = u33

            for k, n in v1 do
                n:Disconnect()
            end

            table.clear(v1)
        end
    end

    initializeVoiceChat()

    if FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
        require(Parent.Analytics.PerUserVoiceVolumeSessionLifecycle).ensureStarted()
    end

    local v5 = {
        voiceChatServiceConnected = u3,
        voiceUIVisible = u8,
        allPlayersMuted = u66,
        voiceParticipants = u63.getVoiceParticipants,
        localMuted = u13,
        localTalking = u18,
        toggleMuteAll = function()
            -- Line: 240
            -- upvalues: u3 (val), u66 (val), default (upval), Constants (upval)
            -- upvalues: FFlagVoiceChatVolumePerUserMuteVolumeSync (upval), Players (upval), VOICE_VOLUME (upval)
            if not u3(false) then
                return
            end

            local v1 = not u66(false)
            default:MuteAll(v1, Constants.VOICE_CONTEXT_TYPE.IN_GAME_MENU)

            if FFlagVoiceChatVolumePerUserMuteVolumeSync and not v1 then
                local LocalPlayer = Players.LocalPlayer

                for i, j in Players:GetPlayers() do
                    if LocalPlayer
                        and j.UserId ~= LocalPlayer.UserId
                        and j.VoiceChatVolume == VOICE_VOLUME.MIN then
                        j.VoiceChatVolume = VOICE_VOLUME.DEFAULT
                    end
                end
            end
        end,
        toggleMuteSelf = function() -- Line: 263; upvalues: u3 (val), default (upval)
            if not u3(false) then
                return
            end

            default:ToggleMic("InGameMenuPlayers")
        end,
        SubscribeRetry = function(a1) -- Line: 272; upvalues: u3 (val), default (upval); types: a1: number
            if not u3(false) then
                return
            end

            default:SubscribeRetry(a1)
        end,
        getPlayerMuteState = function(a1) -- Line: 281; upvalues: Signals (upval), u63 (upval), VOICE_STATE (upval); types: a1: number
            return Signals.createComputed(function(a1_2)
                -- Line: 282
                -- upvalues: u63 (upval), a1 (val), VOICE_STATE (upval)
                local v1 = u63.getOrCreateVoiceState(a1)(a1_2)

                if not v1 then
                    return false
                end

                local v2 = true

                if v1 ~= VOICE_STATE.LOCAL_MUTED then
                    v2 = v1 == VOICE_STATE.MUTED
                end

                return v2
            end)
        end,
        togglePlayerMute = function(a1)
            -- Line: 294
            -- upvalues: u3 (val), u8 (val), default (upval), FFlagVoiceChatVolumePerUserMuteVolumeSync (upval)
            -- upvalues: u69 (ref), u63 (upval), VOICE_STATE (upval), Constants (upval), u108 (upval)
            -- upvalues: EngineFeature (upval)
            -- types: a1: number
            local v1

            if not u3(false) or not u8(false) then
                return
            end

            local v2 = default.participants[tostring(a1)]

            if v2 and v2.subscriptionCompleted then
                if FFlagVoiceChatVolumePerUserMuteVolumeSync and u69 then
                    v1 = u63.getOrCreateVoiceState(a1)(false) == VOICE_STATE.LOCAL_MUTED
                    u69(a1, not v1)

                    return
                end

                default:ToggleMutePlayer(tonumber(a1), Constants.VOICE_CONTEXT_TYPE.IN_GAME_MENU)

                return
            end

            if v2 and v2.subscriptionFailed then
                if not u108 then
                    default:SubscribeRetry(a1)
                    return
                end

                if EngineFeature then
                    return
                end

                default:SubscribeRetry(a1)

                return
            end

            if FFlagVoiceChatVolumePerUserMuteVolumeSync and u69 then
                v1 = u63.getOrCreateVoiceState(a1)(false) == VOICE_STATE.LOCAL_MUTED
                u69(a1, not v1)

                return
            end

            default:ToggleMutePlayer(tonumber(a1), Constants.VOICE_CONTEXT_TYPE.IN_GAME_MENU)
        end,
        getPlayerShouldShowMuteButton = function(a1)
            -- Line: 345
            -- upvalues: Signals (upval), u8 (val), Players (upval), u63 (upval)
            -- types: a1: number
            return Signals.createComputed(function(a1_2)
                -- Line: 346
                -- upvalues: u8 (upval), Players (upval), a1 (val), u63 (upval)
                if not u8(a1_2) then
                    return false
                end

                if Players.LocalPlayer and a1 == Players.LocalPlayer.UserId then
                    return false
                end

                return u63.getOrCreateVoiceState(a1)(a1_2) ~= nil
            end)
        end,
        getPlayerAnimatedIcon = function(a1)
            -- Line: 357
            -- upvalues: Signals (upval), u63 (upval), ICONS (upval), VOICE_STATE (upval), u44 (val)
            -- types: a1: number
            return Signals.createComputed(function(a1_2)
                -- Line: 358
                -- upvalues: u63 (upval), a1 (val), ICONS (upval), VOICE_STATE (upval), u44 (upval)
                local v1 = u63.getOrCreateVoiceState(a1)(a1_2)

                if not v1 then
                    return ICONS.DEFAULT_SPEAKER
                end

                if v1 ~= VOICE_STATE.LOCAL_MUTED and v1 ~= VOICE_STATE.MUTED then
                    if v1 == VOICE_STATE.TALKING then
                        return string.format(ICONS.ANIMATED_SPEAKER_FORMAT, math.floor(0.5 + 5 * (u44(a1_2))) * 20)
                    end

                    return ICONS.DEFAULT_SPEAKER
                end

                return ICONS.MUTED_SPEAKER
            end)
        end,
        getPlayerIsLocalMuted = function(a1) -- Line: 378; upvalues: Signals (upval), u63 (upval), VOICE_STATE (upval); types: a1: number
            return Signals.createComputed(function(a1_2)
                -- Line: 379
                -- upvalues: a1 (val), u63 (upval), VOICE_STATE (upval)
                if not a1 then
                    return false
                end

                return u63.getOrCreateVoiceState(a1)(a1_2) == VOICE_STATE.LOCAL_MUTED
            end)
        end,
    }
    v5.getPlayerIsTalking = if not GetFFlagAddPeoplePageCardLayout() then nil else v4

    function v5.getMuteSelfIcon()
        -- Line: 142
        -- upvalues: Signals (upval), u13 (val), u18 (val), PlayerMuteStatusIcons (upval), u39 (val), default (upval)
        return Signals.createComputed(function(a1)
            -- Line: 143
            -- upvalues: u13 (upval), u18 (upval), PlayerMuteStatusIcons (upval), u39 (upval), default (upval)
            local v1 = u13(a1)
            local v2 = u18(a1)

            if v1 == nil then
                return PlayerMuteStatusIcons.Loading
            end

            if v1 then
                return PlayerMuteStatusIcons.MicOff
            end

            if not v2 then
                return PlayerMuteStatusIcons.MicOn
            end

            local v3 = math.floor(0.5 + 5 * (u39(a1))) * 20

            return (default:GetIcon("Unmuted" .. tostring(v3), "MicLight"))
        end)
    end

    v5.getShowVolumeControl = if FFlagVoiceVolumeControlsPerUserPlayerListButton then
        v1
    else
        if not FFlagVoiceVolumeControlsPerUserPlayerGridMenu then nil else v1
    v5.getPlayerVoiceVolume = if FFlagVoiceVolumeControlsPerUserPlayerListButton then
        getPlayerVoiceVolume
    else
        if not FFlagVoiceVolumeControlsPerUserPlayerGridMenu then nil else getPlayerVoiceVolume
    v5.subscribePlayerVoiceVolume = if FFlagVoiceVolumeControlsPerUserPlayerListButton then
        subscribePlayerVoiceVolume
    else
        if not FFlagVoiceVolumeControlsPerUserPlayerGridMenu then nil else subscribePlayerVoiceVolume
    v5.setPlayerVoiceVolume = if FFlagVoiceVolumeControlsPerUserPlayerListButton then
        setPlayerVoiceVolume
    else
        if not FFlagVoiceVolumeControlsPerUserPlayerGridMenu then nil else setPlayerVoiceVolume
    v5.getVoiceSessionId = if not FFlagVoiceVolumeControlsEnablePerUserVolumeInteractionTelemetry then
        nil
    else
        if FFlagVoiceVolumeControlsPerUserPlayerListButton then
            getVoiceSessionId
        else
            if not FFlagVoiceVolumeControlsPerUserPlayerGridMenu then nil else getVoiceSessionId
    v5.cleanup = cleanup

    return v5
end)())