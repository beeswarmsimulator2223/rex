-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DictationCore.DictationCore.Dictation.useDictation
-- Decompile time: 37.07 ms

local DictationCore = script:FindFirstAncestor("DictationCore")
local Parent = DictationCore.Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local SharedFlags = require(Parent.SharedFlags)
local FIntDictationTranscriptionTimeoutMs = SharedFlags.FIntDictationTranscriptionTimeoutMs
local FFlagDictationTranscriptionFinished = SharedFlags.FFlagDictationTranscriptionFinished
local DictationMode = require(script.Parent.DictationMode)
local DictationTriggerTypes = require(script.Parent.DictationTriggerTypes)
local FFlagDictationSharedMic = require(DictationCore.Flags.FFlagDictationSharedMic)
local FFlagDictationSendUsageType = require(DictationCore.Flags.FFlagDictationSendUsageType)
local FFlagDictationExplicitFinish = require(DictationCore.Flags.FFlagDictationExplicitFinish)
local FFlagDictationMaxRecordingSeconds = require(DictationCore.Flags.FFlagDictationMaxRecordingSeconds)
local GetMicStore = require(DictationCore.Stores.GetMicStore)
local useDictationAudioPipeline = require(script.Parent.useDictationAudioPipeline)
local requestMicPermission_2 = require(script.Parent.requestMicPermission)
local requestMicPermission = requestMicPermission_2.requestMicPermission
local PermissionStatus = requestMicPermission_2.PermissionStatus
local createSignal = Signals.createSignal
local useSignalBinding = SignalsReact.useSignalBinding
local DictationState = require(script.Parent.DictationState)
local DictationErrorReason = require(script.Parent.DictationErrorReason)
local u77 = {}

function u77.debug() -- Line: 73
end

function u77.warning() -- Line: 74
end

local u80 = FIntDictationTranscriptionTimeoutMs / 1000
local u81 = {duration = 10, easingStyle = Enum.EasingStyle.Linear}

local function getMaxRecordingSeconds(a1) -- Line: 160; types: a1: table?
    if a1 ~= nil and a1.maxRecordingSeconds ~= nil then
        local v1 = math.floor(a1.maxRecordingSeconds)

        if v1 > 0 then
            return v1
        end
    end

    return 10
end

local function formatTime(a1) -- Line: 170; types: a1: number
    return string.format("%d:%02d", math.floor(a1 / 60), a1 % 60)
end

local function getSessionUsageType(a1) -- Line: 175; upvalues: FFlagDictationSendUsageType (val); types: a1: table?
    if FFlagDictationSendUsageType and a1 ~= nil then
        return a1.usageType
    end

    return nil
end

local function safeCancelThread(a1) -- Line: 182; types: a1: table
    if a1.current then
        pcall(task.cancel, a1.current)

        a1.current = nil
    end
end

local function startCountdownTimer(a1, a2, a3)
    -- Line: 189
    -- upvalues: FFlagDictationMaxRecordingSeconds (val)
    -- types: a1: table, a2: function, a3: number?
    if a1.current then
        pcall(task.cancel, a1.current)

        a1.current = nil
    end

    local u12 = if not FFlagDictationMaxRecordingSeconds then 10 else if a3 == nil then 10 else a3
    a1.current = task.spawn(function() -- Line: 198; upvalues: u12 (val), a2 (val)
        for i = 1, u12 do
            task.wait(1)
            a2(u12 - i)
        end
    end)
end

return {
    DEFAULT_MAX_RECORDING_SECONDS = 10,
    useDictation = function(a1)
        -- Line: 206
        -- upvalues: React (val), createSignal (val), DictationState (val), GetMicStore (val)
        -- upvalues: useDictationAudioPipeline (val), ReactOtter (val), useSignalBinding (val), u77 (val)
        -- upvalues: FFlagDictationTranscriptionFinished (val), FFlagDictationMaxRecordingSeconds (val)
        -- upvalues: FFlagDictationSharedMic (val), DictationTriggerTypes (val), FFlagDictationExplicitFinish (val)
        -- upvalues: u80 (val), DictationErrorReason (val), DictationMode (val), FFlagDictationSendUsageType (val)
        -- upvalues: u81 (val), requestMicPermission (val), PermissionStatus (val), formatTime (val)
        -- types: a1: table?
        local v1 = React.useMemo(
            function() -- Line: 208; upvalues: createSignal (upval), DictationState (upval)
                local v1, v2 = createSignal(DictationState.Idle)
                return {get = v1, set = v2}
            end,
            {}
        )
        local get = v1.get
        local set = v1.set
        local u10 = GetMicStore(false)
        local v2 = {u10}
        local u16 = React.useMemo(
            function() -- Line: 217; upvalues: u10 (val)
                return u10.createHolderId()
            end,
            v2
        )
        local v3 = {u10, u16}
        local v4 = React.useCallback(
            function(a1) -- Line: 221; upvalues: u10 (val), u16 (val)
                local v1 = u10.getHolderId(a1)
                local v2 = false

                if v1 ~= nil then
                    v2 = v1 ~= u16
                end

                return v2
            end,
            v3
        )
        local u25 = useDictationAudioPipeline()
        local u29, u30 = React.useBinding(0)
        local u34, u35 = ReactOtter.useAnimatedBinding(0)
        local u38 = useSignalBinding(function(a1) -- Line: 231; upvalues: get (val), DictationState (upval)
            return (get(a1)) == DictationState.Recording
        end)
        local u41 = useSignalBinding(function(a1) -- Line: 234; upvalues: get (val), DictationState (upval)
            return (get(a1)) == DictationState.Transcribing
        end)
        local u44 = useSignalBinding(function(a1) -- Line: 237; upvalues: get (val), DictationState (upval)
            local v1 = get(a1)
            local v2 = true

            if v1 ~= DictationState.Recording then
                v2 = v1 == DictationState.Transcribing
            end

            return v2
        end)
        local u47 = useSignalBinding(function(a1) -- Line: 241; upvalues: get (val), DictationState (upval)
            return (get(a1)) == DictationState.Idle
        end)
        local u50 = useSignalBinding(function(a1) -- Line: 244; upvalues: get (val), DictationState (upval)
            return (get(a1)) ~= DictationState.Recording
        end)
        local u53 = useSignalBinding(function(a1) -- Line: 247; upvalues: get (val), DictationState (upval)
            return (get(a1)) == DictationState.Listening
        end)
        local u56 = useSignalBinding(function(a1) -- Line: 250; upvalues: get (val), DictationState (upval)
            local v1 = get(a1)
            local v2 = true

            if v1 ~= DictationState.Recording then
                v2 = v1 == DictationState.Listening
            end

            return v2
        end)
        local u60 = React.useRef(a1)
        u60.current = a1

        local function getLogger() -- Line: 259; upvalues: u60 (val), u77 (upval)
            local current = u60.current
            return not (current == nil) and current.logger or u77
        end

        local u65 = React.useRef(false)
        local u69 = React.useRef(false)
        local u75 = if not FFlagDictationTranscriptionFinished then nil else React.useRef(nil)
        local u81_2 = if not FFlagDictationMaxRecordingSeconds then nil else React.useRef(false)
        local u87 = if not FFlagDictationMaxRecordingSeconds then nil else React.useRef(nil)
        local u91 = React.useRef(nil)
        local u95 = React.useRef(nil)
        local u99 = React.useRef(0)
        local u103 = React.useRef(nil)

        local function transitionTo(a1)
            -- Line: 296
            -- upvalues: get (val), set (val), FFlagDictationSharedMic (upval), DictationState (upval), u10 (val)
            -- upvalues: u16 (val), u65 (val), u60 (val)
            local v1 = get(false)
            set(a1)

            if not FFlagDictationSharedMic
                and a1 ~= DictationState.Recording
                and a1 ~= DictationState.Listening then
                u10.drop(u16)
            end

            local v2 = true

            if a1 ~= DictationState.Recording then
                v2 = true

                if a1 ~= DictationState.Transcribing then
                    v2 = a1 == DictationState.Listening
                end
            end

            if v2 ~= u65.current then
                u65.current = v2
                local current = u60.current

                if current ~= nil and current.onActivityChanged ~= nil then
                    current.onActivityChanged(v2)
                end
            end

            if a1 ~= v1 then
                local current_2 = u60.current

                if current_2 ~= nil and current_2.onStateChanged ~= nil then
                    current_2.onStateChanged(a1)
                end
            end
        end

        local function fullCleanup(a1)
            -- Line: 329
            -- upvalues: u25 (val), u95 (val), u91 (val), u35 (val), ReactOtter (upval)
            -- types: a1: boolean?
            u25.stop(a1)

            if u95.current then
                pcall(task.cancel, u95.current)

                u95.current = nil
            end

            if u91.current then
                pcall(task.cancel, u91.current)

                u91.current = nil
            end

            u35(ReactOtter.instant(0))
        end

        local function handleError(a1, a2, a3)
            -- Line: 341
            -- upvalues: u60 (val), u77 (upval), u103 (val), u25 (val), u95 (val), u91 (val), u35 (val)
            -- upvalues: ReactOtter (upval), transitionTo (val), DictationState (upval)
            -- upvalues: FFlagDictationTranscriptionFinished (upval)
            -- types: a2: string, a3: string?
            local current = u60.current
            ;(not (current == nil) and current.logger or u77):warning("Dictation: {} ({})", a2, a1)

            local mode = if not u103.current then nil else u103.current.mode
            u25.stop(nil)

            if u95.current then
                pcall(task.cancel, u95.current)

                u95.current = nil
            end

            if u91.current then
                pcall(task.cancel, u91.current)

                u91.current = nil
            end

            u35(ReactOtter.instant(0))
            transitionTo(DictationState.Idle)

            local current_4 = u60.current

            if current_4 ~= nil and current_4.onError ~= nil then
                if not FFlagDictationTranscriptionFinished or a3 == nil then
                    current_4.onError(mode, a1)
                else
                    current_4.onError(mode, a1, a3)
                end
            end

            u103.current = nil
        end

        local v5 = {get, u10, u16}

        React.useEffect(
            function()
                -- Line: 360
                -- upvalues: u99 (val), u95 (val), u91 (val), FFlagDictationSharedMic (upval), u10 (val), u16 (val)
                -- upvalues: get (val), DictationState (upval), u60 (val)
                return function()
                    -- Line: 361
                    -- upvalues: u99 (upval), u95 (upval), u91 (upval), FFlagDictationSharedMic (upval), u10 (upval)
                    -- upvalues: u16 (upval), get (upval), DictationState (upval), u60 (upval)
                    local v1 = u99
                    v1.current = v1.current + 1
                    v1 = u95

                    if v1.current then
                        pcall(task.cancel, v1.current)

                        v1.current = nil
                    end

                    v1 = u91

                    if v1.current then
                        pcall(task.cancel, v1.current)

                        v1.current = nil
                    end

                    if not FFlagDictationSharedMic then
                        u10.drop(u16)
                    end

                    if (get(false)) ~= DictationState.Idle then
                        local current_3 = u60.current

                        if current_3 ~= nil and current_3.onStateChanged ~= nil then
                            current_3.onStateChanged(DictationState.Idle)
                        end
                    end
                end
            end,
            v5
        )

        local function emitRecordingStop(a1, a2, a3)
            -- Line: 377
            -- upvalues: u103 (val), u60 (val)
            -- types: a2: number?, a3: boolean?
            local current = u103.current
            local current_2 = u60.current

            if current_2 ~= nil
                and current_2.onRecordingStop ~= nil
                and current ~= nil
                and current.startedAt ~= nil then
                current_2.onRecordingStop(current.mode, a1, os.clock() - current.startedAt, a2, a3)
            end
        end

        local u143 = React.useRef(nil)
        local v6 = {u25, get}
        v5 = React.useCallback(
            function(a1)
                -- Line: 388
                -- upvalues: DictationTriggerTypes (upval), get (val), FFlagDictationExplicitFinish (upval), u99 (val)
                -- upvalues: u25 (val), DictationState (upval), u95 (val), u91 (val), u35 (val), ReactOtter (upval)
                -- upvalues: transitionTo (val), u103 (val), u60 (val), u77 (upval), u69 (val)
                -- upvalues: FFlagDictationMaxRecordingSeconds (upval), u81_2 (val), u80 (upval)
                -- upvalues: FFlagDictationTranscriptionFinished (upval), u75 (val), handleError (val)
                -- upvalues: DictationErrorReason (upval)
                local UserManual = a1 or DictationTriggerTypes.UserManual
                local v1 = get(false)

                if FFlagDictationExplicitFinish and UserManual == DictationTriggerTypes.SafetyIntervention then
                    u99.current = u99.current + 1
                    u25.discardPending()

                    if v1 ~= DictationState.Recording and v1 ~= DictationState.Transcribing then
                        u25.stop(true)

                        if u95.current then
                            pcall(task.cancel, u95.current)

                            u95.current = nil
                        end

                        if u91.current then
                            pcall(task.cancel, u91.current)

                            u91.current = nil
                        end

                        u35(ReactOtter.instant(0))
                        transitionTo(DictationState.Idle)

                        local current_3 = u103.current
                        local current_4 = u60.current

                        if current_4 ~= nil
                            and current_4.onRecordingStop ~= nil
                            and current_3 ~= nil
                            and current_3.startedAt ~= nil then
                            current_4.onRecordingStop(current_3.mode, UserManual, os.clock() - current_3.startedAt, nil, nil)
                        end

                        u103.current = nil

                        return
                    end

                    return
                end

                local v2 = FFlagDictationExplicitFinish

                if v2 then
                    v2 = false

                    if v1 == DictationState.Listening then
                        v2 = UserManual == DictationTriggerTypes.UserManual
                    end
                end

                if v1 == DictationState.Listening and not v2 then
                    local current_5 = u60.current
                    ;(not (current_5 == nil) and current_5.logger or u77):debug("Dictation: exited continuous mode")
                    u25.stop(true)

                    if u95.current then
                        pcall(task.cancel, u95.current)

                        u95.current = nil
                    end

                    if u91.current then
                        pcall(task.cancel, u91.current)

                        u91.current = nil
                    end

                    u35(ReactOtter.instant(0))
                    transitionTo(DictationState.Idle)

                    local current_8 = u103.current
                    local current_9 = u60.current

                    if current_9 ~= nil
                        and current_9.onRecordingStop ~= nil
                        and current_8 ~= nil
                        and current_8.startedAt ~= nil then
                        current_9.onRecordingStop(current_8.mode, UserManual, os.clock() - current_8.startedAt, nil, nil)
                    end

                    u103.current = nil

                    return
                end

                if v1 ~= DictationState.Recording and not v2 then
                    return
                end

                if u95.current then
                    pcall(task.cancel, u95.current)

                    u95.current = nil
                end

                if u91.current then
                    pcall(task.cancel, u91.current)

                    u91.current = nil
                end

                if not u69.current then
                    local current_12 = u60.current
                    ;(not (current_12 == nil) and current_12.logger or u77):debug("Dictation: no voice activity, returning to idle")
                    u25.stop(nil)

                    if u95.current then
                        pcall(task.cancel, u95.current)

                        u95.current = nil
                    end

                    if u91.current then
                        pcall(task.cancel, u91.current)

                        u91.current = nil
                    end

                    u35(ReactOtter.instant(0))
                    transitionTo(DictationState.Idle)

                    local current_15 = u103.current
                    local current_16 = u60.current

                    if current_16 ~= nil
                        and current_16.onRecordingStop ~= nil
                        and current_15 ~= nil
                        and current_15.startedAt ~= nil then
                        current_16.onRecordingStop(current_15.mode, UserManual, os.clock() - current_15.startedAt, nil, nil)
                    end

                    u103.current = nil

                    return
                end

                if FFlagDictationMaxRecordingSeconds and u81_2.current and not v2 then
                    local current_17 = u103.current
                    local minRecordingSeconds = if u60.current == nil then
                        nil
                    else
                        u60.current.minRecordingSeconds

                    if minRecordingSeconds ~= nil
                        and current_17 ~= nil
                        and current_17.startedAt ~= nil
                        and os.clock() - current_17.startedAt < minRecordingSeconds then
                        local current_18 = u60.current
                        ;(not (current_18 == nil) and current_18.logger or u77):debug("Dictation: recording too short, returning to idle")
                        u25.stop(true)

                        if u95.current then
                            pcall(task.cancel, u95.current)

                            u95.current = nil
                        end

                        if u91.current then
                            pcall(task.cancel, u91.current)

                            u91.current = nil
                        end

                        u35(ReactOtter.instant(0))
                        transitionTo(DictationState.Idle)

                        local current_21 = u103.current
                        local current_22 = u60.current

                        if current_22 ~= nil
                            and current_22.onRecordingStop ~= nil
                            and current_21 ~= nil
                            and current_21.startedAt ~= nil then
                            current_22.onRecordingStop(current_21.mode, UserManual, os.clock() - current_21.startedAt, nil, true)
                        end

                        u103.current = nil

                        return
                    end
                end

                if u25.audioDeviceInputRef.current then
                    u25.audioDeviceInputRef.current.Muted = true
                end

                if FFlagDictationExplicitFinish and not u25.finishInput() then
                    local current_23 = u60.current
                    ;(not (current_23 == nil) and current_23.logger or u77):warning("Dictation: explicit finish unavailable, waiting for muted input to end speech")
                end

                if v2 then
                    u25.drain(u80)
                    transitionTo(DictationState.Idle)

                    local current_24 = u103.current
                    local current_25 = u60.current

                    if current_25 ~= nil
                        and current_25.onRecordingStop ~= nil
                        and current_24 ~= nil
                        and current_24.startedAt ~= nil then
                        current_25.onRecordingStop(current_24.mode, UserManual, os.clock() - current_24.startedAt, nil, nil)
                    end

                    u103.current = nil

                    return
                end

                local current_26 = FFlagDictationMaxRecordingSeconds and u81_2.current
                local current_27 = if not FFlagDictationTranscriptionFinished then
                    nil
                else
                    if current_26 then nil else u75.current

                if current_27 ~= nil then
                    local current_28 = u103.current
                    local current_29 = u60.current

                    if current_29 ~= nil
                        and current_29.onRecordingStop ~= nil
                        and current_28 ~= nil
                        and current_28.startedAt ~= nil then
                        current_29.onRecordingStop(current_28.mode, UserManual, os.clock() - current_28.startedAt, nil, nil)
                    end

                    handleError(DictationErrorReason.TranscriptionFailed, "transcription finished without text: " .. current_27, current_27)

                    return
                end

                transitionTo(DictationState.Transcribing)

                local current_30 = u60.current
                ;(not (current_30 == nil) and current_30.logger or u77):debug("Dictation: stopped recording, waiting for transcription")

                local current_31 = u103.current
                local current_32 = u60.current

                if current_32 ~= nil
                    and current_32.onRecordingStop ~= nil
                    and current_31 ~= nil
                    and current_31.startedAt ~= nil then
                    current_32.onRecordingStop(current_31.mode, UserManual, os.clock() - current_31.startedAt, nil, nil)
                end

                u95.current = task.delay(
                    u80,
                    function() -- Line: 491; upvalues: handleError (upval), DictationErrorReason (upval)
                        handleError(DictationErrorReason.TranscriptionFailed, "transcription timed out")
                    end
                )
            end,
            v6
        )
        u143.current = v5
        local v7 = {get}
        local u164 = React.useCallback(
            function()
                -- Line: 500
                -- upvalues: get (val), DictationState (upval), u143 (val), DictationTriggerTypes (upval), u99 (val)
                -- upvalues: u103 (val)
                local v1 = get(false)

                if v1 ~= DictationState.Recording and v1 ~= DictationState.Listening then
                    u99.current = u99.current + 1
                    u103.current = nil

                    return
                end

                if not u143.current then
                    return
                end

                u143.current(DictationTriggerTypes.MicStolen)
            end,
            v7
        )
        local v8 = {u25, get, u10, u16, u164}
        v6 = React.useCallback(
            function(a1)
                -- Line: 512
                -- upvalues: get (val), DictationState (upval), FFlagDictationSharedMic (upval), u10 (val), u16 (val)
                -- upvalues: u164 (val), u103 (val), u99 (val), u69 (val), FFlagDictationMaxRecordingSeconds (upval)
                -- upvalues: u81_2 (val), FFlagDictationExplicitFinish (upval), u60 (val), u87 (val)
                -- upvalues: FFlagDictationTranscriptionFinished (upval), u75 (val), u25 (val), u77 (upval)
                -- upvalues: DictationTriggerTypes (upval), u95 (val), u91 (val), u35 (val), ReactOtter (upval)
                -- upvalues: transitionTo (val), DictationMode (upval), handleError (val), DictationErrorReason (upval)
                -- upvalues: FFlagDictationSendUsageType (upval), u30 (val), u81 (upval), u143 (val)
                -- upvalues: requestMicPermission (upval), PermissionStatus (upval)
                if (get(false)) ~= DictationState.Idle then
                    return
                end

                if not FFlagDictationSharedMic and not u10.hold(u16, u164) then
                    return
                end

                u103.current = {mode = a1}
                local v1 = u99
                v1.current = v1.current + 1
                local current = u99.current

                local function doStartStandard()
                    -- Line: 529
                    -- upvalues: u69 (upval), FFlagDictationMaxRecordingSeconds (upval), u81_2 (upval)
                    -- upvalues: FFlagDictationExplicitFinish (upval), u60 (upval), u87 (upval)
                    -- upvalues: FFlagDictationTranscriptionFinished (upval), u103 (upval), u75 (upval), u25 (upval)
                    -- upvalues: u77 (upval), get (upval), DictationState (upval), DictationTriggerTypes (upval)
                    -- upvalues: u95 (upval), u91 (upval), u35 (upval), ReactOtter (upval), transitionTo (upval)
                    -- upvalues: DictationMode (upval), handleError (upval), DictationErrorReason (upval)
                    -- upvalues: FFlagDictationSendUsageType (upval), u30 (upval), u81 (upval), u143 (upval)
                    local u58, v1
                    u69.current = false

                    if FFlagDictationMaxRecordingSeconds then
                        local v2 = u81_2
                        local v3 = FFlagDictationExplicitFinish

                        if v3 then
                            v3 = false

                            if u60.current ~= nil then
                                v3 = u60.current.disableVoiceDetection == true
                            end
                        end

                        v2.current = v3
                        u87.current = nil
                    end

                    local current = if not FFlagDictationTranscriptionFinished then nil else u103.current

                    if FFlagDictationTranscriptionFinished then
                        u75.current = nil
                    end

                    local success, err = pcall(function()
                        -- Line: 543
                        -- upvalues: u25 (upval), u60 (upval), u77 (upval), get (upval), DictationState (upval)
                        -- upvalues: DictationTriggerTypes (upval), u103 (upval), u95 (upval), u91 (upval), u35 (upval)
                        -- upvalues: ReactOtter (upval), transitionTo (upval), DictationMode (upval), u69 (upval)
                        -- upvalues: FFlagDictationTranscriptionFinished (upval), u75 (upval), current (val)
                        -- upvalues: FFlagDictationMaxRecordingSeconds (upval), u81_2 (upval), u87 (upval)
                        -- upvalues: handleError (upval), DictationErrorReason (upval)
                        -- upvalues: FFlagDictationSendUsageType (upval)
                        local start = u25.start
                        local v1 = {
                            onTranscription = function(a1)
                                -- Line: 545
                                -- upvalues: u60 (upval), u77 (upval), get (upval), DictationState (upval)
                                -- upvalues: DictationTriggerTypes (upval), u103 (upval), u25 (upval), u95 (upval)
                                -- upvalues: u91 (upval), u35 (upval), ReactOtter (upval), transitionTo (upval)
                                -- upvalues: DictationMode (upval)
                                -- types: a1: string
                                local current = u60.current
                                ;(not (current == nil) and current.logger or u77):debug("Dictation: received transcription: {}", a1)

                                if (get(false)) == DictationState.Recording then
                                    local AutoPause = DictationTriggerTypes.AutoPause
                                    local v1 = #a1
                                    local current_2 = u103.current
                                    local current_3 = u60.current

                                    if current_3 ~= nil
                                        and current_3.onRecordingStop ~= nil
                                        and current_2 ~= nil
                                        and current_2.startedAt ~= nil then
                                        current_3.onRecordingStop(current_2.mode, AutoPause, os.clock() - current_2.startedAt, v1, nil)
                                    end
                                end

                                u25.stop(nil)

                                local v2 = u95

                                if v2.current then
                                    pcall(task.cancel, v2.current)

                                    v2.current = nil
                                end

                                v2 = u91

                                if v2.current then
                                    pcall(task.cancel, v2.current)

                                    v2.current = nil
                                end

                                u35(ReactOtter.instant(0))
                                transitionTo(DictationState.Idle)

                                local current_6 = u60.current

                                if current_6 ~= nil and current_6.onTranscription ~= nil then
                                    current_6.onTranscription(a1, DictationMode.Standard)
                                end

                                u103.current = nil
                            end,
                            onSpeechStarted = function()
                                -- Line: 561
                                -- upvalues: u69 (upval), FFlagDictationTranscriptionFinished (upval), u75 (upval)
                                u69.current = true

                                if FFlagDictationTranscriptionFinished then
                                    u75.current = nil
                                end
                            end,
                        }
                        v1.onTranscriptionFinished = if not FFlagDictationTranscriptionFinished then
                            nil
                        else
                            function(a1, a2)
                                -- Line: 571
                                -- upvalues: u103 (upval), current (upval), FFlagDictationMaxRecordingSeconds (upval)
                                -- upvalues: u81_2 (upval), u87 (upval), get (upval), DictationState (upval)
                                -- upvalues: u75 (upval), u60 (upval), u77 (upval), u25 (upval), u95 (upval)
                                -- upvalues: u91 (upval), u35 (upval), ReactOtter (upval), transitionTo (upval)
                                -- upvalues: handleError (upval), DictationErrorReason (upval)
                                -- types: a1: string, a2: number
                                if u103.current == current and a1 ~= "text" then
                                    local current_2 = FFlagDictationMaxRecordingSeconds and u81_2.current

                                    if current_2 and a1 ~= "empty" and u87.current == nil then
                                        u87.current = a1
                                    end

                                    local v1 = get(false)

                                    if v1 == DictationState.Recording then
                                        u75.current = if a2 ~= 0 then nil else a1
                                        return
                                    end

                                    if v1 == DictationState.Transcribing and a2 == 0 then
                                        if a1 == "empty" and current_2 and u87.current == nil then
                                            local current_3 = u60.current
                                            ;(not (current_3 == nil) and current_3.logger or u77):debug("Dictation: nothing was said, returning to idle")
                                            u25.stop(nil)

                                            local v2 = u95

                                            if v2.current then
                                                pcall(task.cancel, v2.current)

                                                v2.current = nil
                                            end

                                            v2 = u91

                                            if v2.current then
                                                pcall(task.cancel, v2.current)

                                                v2.current = nil
                                            end

                                            u35(ReactOtter.instant(0))
                                            transitionTo(DictationState.Idle)

                                            u103.current = nil
                                            local current_6 = u60.current

                                            if current_6 ~= nil and current_6.onNoSpeech ~= nil then
                                                current_6.onNoSpeech()
                                            end

                                            return
                                        end

                                        local current_7 = if not current_2 then nil else u87.current
                                        handleError(DictationErrorReason.TranscriptionFailed, "transcription finished without text: " .. (current_7 or a1), current_7 or a1)
                                    end
                                end
                            end

                        function v1.onError(a1)
                            -- Line: 608
                            -- upvalues: handleError (upval), DictationErrorReason (upval)
                            -- types: a1: string
                            handleError(DictationErrorReason.TranscriptionFailed, a1)
                        end

                        local v2 = {}
                        local current_2 = u60.current and u60.current.containerName
                        v2.containerName = current_2
                        local current_3 = u60.current
                        v2.usageType = if not FFlagDictationSendUsageType then
                            nil
                        else
                            if current_3 == nil then nil else current_3.usageType
                        v2.disableVoiceDetection = if not FFlagDictationMaxRecordingSeconds then
                            nil
                        else
                            u60.current and u60.current.disableVoiceDetection

                        start(v1, v2)
                    end)

                    if not success then
                        handleError(DictationErrorReason.Other, "failed to start recording: " .. tostring(err))
                        return
                    end

                    transitionTo(DictationState.Recording)

                    if u103.current then
                        u103.current.startedAt = os.clock()
                    end

                    local current_2 = u60.current

                    if current_2 and current_2.onRecordingStart then
                        current_2.onRecordingStart(DictationMode.Standard, DictationTriggerTypes.UserManual)
                    end

                    if not FFlagDictationMaxRecordingSeconds
                        or current_2 == nil
                        or current_2.maxRecordingSeconds == nil then
                        u58 = 10
                    else
                        v1 = math.floor(current_2.maxRecordingSeconds)
                        u58 = if not (v1 > 0) then 10 else v1
                    end

                    u30(u58)
                    u35(ReactOtter.instant(1))

                    task.defer(function()
                        -- Line: 643
                        -- upvalues: u35 (upval), ReactOtter (upval), FFlagDictationMaxRecordingSeconds (upval)
                        -- upvalues: u58 (val), u81 (upval)
                        u35(
                            (ReactOtter.ease(
                                0,
                                if not FFlagDictationMaxRecordingSeconds then
                                    u81
                                else
                                    {
                                        duration = u58,
                                        easingStyle = Enum.EasingStyle.Linear,
                                    }
                            ))
                        )
                    end)

                    local current_3 = u60.current
                    ;(not (current_3 == nil) and current_3.logger or u77):debug("Dictation: started recording")

                    v1 = u91
                    local u82 = u30
                    local v4 = if not FFlagDictationMaxRecordingSeconds then nil else u58

                    if v1.current then
                        pcall(task.cancel, v1.current)

                        v1.current = nil
                    end

                    local u99 = if not FFlagDictationMaxRecordingSeconds then
                        10
                    else
                        if v4 == nil then 10 else v4
                    v1.current = task.spawn(function() -- Line: 198; upvalues: u99 (val), u82 (val)
                        for i = 1, u99 do
                            task.wait(1)
                            u82(u99 - i)
                        end
                    end)
                    u95.current = task.delay(
                        u58,
                        function()
                            -- Line: 661
                            -- upvalues: u60 (upval), u77 (upval), u143 (upval), DictationTriggerTypes (upval)
                            local current = u60.current
                            ;(not (current == nil) and current.logger or u77):debug("Dictation: max recording time reached, stopping")

                            if u143.current then
                                u143.current(DictationTriggerTypes.TimeUp)
                            end
                        end
                    )
                end

                local function doStartContinuous()
                    -- Line: 672
                    -- upvalues: u103 (upval), FFlagDictationExplicitFinish (upval), u69 (upval), u25 (upval)
                    -- upvalues: u60 (upval), u77 (upval), DictationMode (upval), handleError (upval)
                    -- upvalues: DictationErrorReason (upval), FFlagDictationSendUsageType (upval), transitionTo (upval)
                    -- upvalues: DictationState (upval), DictationTriggerTypes (upval)
                    local current = u103.current

                    if FFlagDictationExplicitFinish then
                        u69.current = false
                    end

                    local success, err = pcall(function()
                        -- Line: 677
                        -- upvalues: u25 (upval), u60 (upval), u77 (upval), DictationMode (upval)
                        -- upvalues: FFlagDictationExplicitFinish (upval), u103 (upval), current (val), u69 (upval)
                        -- upvalues: handleError (upval), DictationErrorReason (upval)
                        -- upvalues: FFlagDictationSendUsageType (upval)
                        local start = u25.start
                        local v1 = {
                            onTranscription = function(a1)
                                -- Line: 679
                                -- upvalues: u60 (upval), u77 (upval), DictationMode (upval)
                                -- types: a1: string
                                local current = u60.current
                                ;(not (current == nil) and current.logger or u77):debug("Dictation: continuous utterance: {}", a1)

                                local current_2 = u60.current

                                if current_2 ~= nil and current_2.onTranscription ~= nil then
                                    current_2.onTranscription(a1, DictationMode.Continuous)
                                end
                            end,
                            onSpeechStarted = function()
                                -- Line: 686
                                -- upvalues: FFlagDictationExplicitFinish (upval), u103 (upval), current (upval)
                                -- upvalues: u69 (upval), u60 (upval), DictationMode (upval)
                                if FFlagDictationExplicitFinish and u103.current ~= current then
                                    return
                                end

                                if FFlagDictationExplicitFinish then
                                    u69.current = true
                                end

                                local current_2 = u60.current

                                if current_2 ~= nil and current_2.onSpeechStarted ~= nil then
                                    current_2.onSpeechStarted(DictationMode.Continuous)
                                end
                            end,
                            onError = function(a1)
                                -- Line: 698
                                -- upvalues: FFlagDictationExplicitFinish (upval), u103 (upval), current (upval)
                                -- upvalues: handleError (upval), DictationErrorReason (upval)
                                -- types: a1: string
                                if FFlagDictationExplicitFinish and u103.current ~= current then
                                    return
                                end

                                handleError(DictationErrorReason.TranscriptionFailed, a1)
                            end,
                        }
                        local v2 = {continuous = true}
                        local current_2 = u60.current and u60.current.containerName
                        v2.containerName = current_2
                        local current_3 = u60.current
                        v2.usageType = if not FFlagDictationSendUsageType then
                            nil
                        else
                            if current_3 == nil then nil else current_3.usageType

                        start(v1, v2)
                    end)

                    if not success then
                        handleError(DictationErrorReason.Other, "failed to enter continuous mode: " .. tostring(err))
                        return
                    end

                    transitionTo(DictationState.Listening)

                    if u103.current then
                        u103.current.startedAt = os.clock()
                    end

                    local current_2 = u60.current

                    if current_2 and current_2.onRecordingStart then
                        current_2.onRecordingStart(DictationMode.Continuous, DictationTriggerTypes.UserManual)
                    end

                    local current_3 = u60.current
                    ;(not (current_3 == nil) and current_3.logger or u77):debug("Dictation: entered continuous mode")
                end

                local function isStalePermissionRequest() -- Line: 727; upvalues: u99 (upval), current (val)
                    return u99.current ~= current
                end

                ;((requestMicPermission()):andThen(function(a1_2)
                    -- Line: 734
                    -- upvalues: u99 (upval), current (val), u60 (upval), a1 (val), PermissionStatus (upval)
                    -- upvalues: handleError (upval), DictationErrorReason (upval), DictationMode (upval)
                    -- upvalues: doStartContinuous (val), doStartStandard (val)
                    if u99.current ~= current then
                        return
                    end

                    local current_2 = u60.current

                    if current_2 ~= nil and current_2.onPermissionResolved ~= nil then
                        current_2.onPermissionResolved(a1_2.status, a1)
                    end

                    if a1_2.status == PermissionStatus.Denied then
                        handleError(DictationErrorReason.PermissionDenied, if not a1_2.error then "microphone permission denied" else "microphone permission denied: " .. a1_2.error)
                        return
                    end

                    if a1 == DictationMode.Continuous then
                        doStartContinuous()
                        return
                    end

                    doStartStandard()
                end)):catch(function(a1)
                    -- Line: 757
                    -- upvalues: u99 (upval), current (val), handleError (upval), DictationErrorReason (upval)
                    if u99.current ~= current then
                        return
                    end

                    handleError(DictationErrorReason.PermissionDenied, "mic permission request failed: " .. tostring(a1))
                end)
            end,
            v8
        )
        v7 = React.useCallback(
            function()
                -- Line: 769
                -- upvalues: u60 (val), u77 (upval), u99 (val), u25 (val), u95 (val), u91 (val), u35 (val)
                -- upvalues: ReactOtter (upval), transitionTo (val), DictationState (upval)
                -- upvalues: DictationTriggerTypes (upval), u103 (val)
                local current = u60.current
                ;(not (current == nil) and current.logger or u77):debug("Dictation: cancelled")

                u99.current = u99.current + 1
                u25.stop(true)

                if u95.current then
                    pcall(task.cancel, u95.current)

                    u95.current = nil
                end

                if u91.current then
                    pcall(task.cancel, u91.current)

                    u91.current = nil
                end

                u35(ReactOtter.instant(0))
                transitionTo(DictationState.Idle)

                local UserManual = DictationTriggerTypes.UserManual
                local current_4 = u103.current
                local current_5 = u60.current

                if current_5 ~= nil
                    and current_5.onRecordingStop ~= nil
                    and current_4 ~= nil
                    and current_4.startedAt ~= nil then
                    current_5.onRecordingStop(current_4.mode, UserManual, os.clock() - current_4.startedAt, nil, nil)
                end

                u103.current = nil
            end,
            {}
        )
        local u190 = u29:map(function(a1) -- Line: 779; upvalues: formatTime (upval); types: a1: number
            return formatTime(a1)
        end)
        local v9 = {u190, u29, u34, u56, u44, u47, u53, u50, u38, u41}

        return {
            getDictationState = get,
            getIsMicInUseElsewhere = v4,
            startDictation = v6,
            stopDictation = v5,
            cancel = v7,
            audioDeviceInput = u25.audioDeviceInput,
            bindings = React.useMemo(
                function()
                    -- Line: 784
                    -- upvalues: u38 (val), u50 (val), u41 (val), u44 (val), u47 (val), u53 (val), u56 (val), u190 (val)
                    -- upvalues: u29 (val), u34 (val)
                    return {
                        isRecording = u38,
                        isNotRecording = u50,
                        isTranscribing = u41,
                        isBusy = u44,
                        isIdle = u47,
                        isListening = u53,
                        isAudioActive = u56,
                        countdownText = u190,
                        countdownSeconds = u29,
                        countdownProgress = u34,
                    }
                end,
                v9
            ),
        }
    end,
    DictationState = DictationState,
    DictationErrorReason = DictationErrorReason,
    formatTime = formatTime,
}