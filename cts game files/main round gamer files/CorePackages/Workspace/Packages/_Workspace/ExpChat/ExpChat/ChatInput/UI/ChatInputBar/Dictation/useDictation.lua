-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.ChatInputBar.Dictation.useDictation
-- Decompile time: 33.90 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local u25 = require(Parent.ExpChatShared).Logger:new("ExpChat/Dictation")
local SharedFlags = require(Parent.SharedFlags)
local FFlagExpChatDictationStateStore = SharedFlags.FFlagExpChatDictationStateStore
local FIntDictationTranscriptionTimeoutMs = SharedFlags.FIntDictationTranscriptionTimeoutMs
local FFlagDictationTranscriptionFinished = SharedFlags.FFlagDictationTranscriptionFinished
local GetDictationStateStore = require(ExpChat.Stores.GetDictationStateStore)
local DictationMode = require(script.Parent.DictationMode)
local DictationState = require(script.Parent.DictationState)
local DictationAnalytics = require(script.Parent.DictationAnalytics)
local FFlagExpChatDictationExplicitFinish = require(ExpChat.Flags.FFlagExpChatDictationExplicitFinish)
local useDictationAudioPipeline = require(script.Parent.useDictationAudioPipeline)
local requestMicPermission_2 = require(script.Parent.requestMicPermission)
local requestMicPermission = requestMicPermission_2.requestMicPermission
local PermissionStatus = requestMicPermission_2.PermissionStatus
local createSignal = Signals.createSignal
local useSignalBinding = SignalsReact.useSignalBinding

local function publishDictationState(a1) -- Line: 38; upvalues: GetDictationStateStore (val)
    GetDictationStateStore(false).setDictationState(a1)
end

local u70 = {
    PermissionDenied = "permission_denied",
    TranscriptionFailed = "transcription_failed",
    LanguageUnsupported = "language_unsupported",
    Other = "other",
}
local u71 = FIntDictationTranscriptionTimeoutMs / 1000
local u72 = {duration = 10, easingStyle = Enum.EasingStyle.Linear}

local function formatTime(a1) -- Line: 131; types: a1: number
    return string.format("%d:%02d", math.floor(a1 / 60), a1 % 60)
end

local function safeCancelThread(a1) -- Line: 135; types: a1: table
    if a1.current then
        pcall(task.cancel, a1.current)

        a1.current = nil
    end
end

local function startCountdownTimer(a1, a2) -- Line: 142; types: a1: table, a2: function
    if a1.current then
        pcall(task.cancel, a1.current)

        a1.current = nil
    end

    a1.current = task.spawn(function() -- Line: 144; upvalues: a2 (val)
        for i = 1, 10 do
            task.wait(1)
            a2(10 - i)
        end
    end)
end

return {
    MAX_RECORDING_SECONDS = 10,
    useDictation = function(a1)
        -- Line: 152
        -- upvalues: React (val), createSignal (val), DictationState (val), useDictationAudioPipeline (val)
        -- upvalues: ReactOtter (val), useSignalBinding (val), FFlagDictationTranscriptionFinished (val)
        -- upvalues: FFlagExpChatDictationStateStore (val), GetDictationStateStore (val), u25 (val)
        -- upvalues: DictationAnalytics (val), FFlagExpChatDictationExplicitFinish (val), u71 (val), u70 (val)
        -- upvalues: DictationMode (val), u72 (val), requestMicPermission (val), PermissionStatus (val)
        -- upvalues: formatTime (val)
        -- types: a1: table?
        local v1 = React.useMemo(
            function() -- Line: 154; upvalues: createSignal (upval), DictationState (upval)
                local v1, v2 = createSignal(DictationState.Idle)
                return {get = v1, set = v2}
            end,
            {}
        )
        local get = v1.get
        local set = v1.set
        local u9 = useDictationAudioPipeline()
        local v2, u14 = React.useBinding(0)
        local u18, u19 = ReactOtter.useAnimatedBinding(0)
        local u22 = useSignalBinding(function(a1) -- Line: 167; upvalues: get (val), DictationState (upval)
            return (get(a1)) == DictationState.Recording
        end)
        local u25_2 = useSignalBinding(function(a1) -- Line: 170; upvalues: get (val), DictationState (upval)
            return (get(a1)) == DictationState.Transcribing
        end)
        local u28 = useSignalBinding(function(a1) -- Line: 173; upvalues: get (val), DictationState (upval)
            local v1 = get(a1)
            local v2 = true

            if v1 ~= DictationState.Recording then
                v2 = v1 == DictationState.Transcribing
            end

            return v2
        end)
        local u31 = useSignalBinding(function(a1) -- Line: 177; upvalues: get (val), DictationState (upval)
            return (get(a1)) == DictationState.Idle
        end)
        local u34 = useSignalBinding(function(a1) -- Line: 180; upvalues: get (val), DictationState (upval)
            return (get(a1)) ~= DictationState.Recording
        end)
        local u37 = useSignalBinding(function(a1) -- Line: 183; upvalues: get (val), DictationState (upval)
            return (get(a1)) == DictationState.Listening
        end)
        local u40 = useSignalBinding(function(a1) -- Line: 186; upvalues: get (val), DictationState (upval)
            local v1 = get(a1)
            local v2 = true

            if v1 ~= DictationState.Recording then
                v2 = v1 == DictationState.Listening
            end

            return v2
        end)
        local u44 = React.useRef(a1)
        u44.current = a1
        local u48 = React.useRef(false)
        local u52 = React.useRef(false)
        local u58 = if not FFlagDictationTranscriptionFinished then nil else React.useRef(nil)
        local u62 = React.useRef(nil)
        local u66 = React.useRef(nil)
        local u70_2 = React.useRef(0)
        local u74 = React.useRef(nil)

        local function transitionTo(a1)
            -- Line: 219
            -- upvalues: get (val), set (val), DictationState (upval), u48 (val), u44 (val)
            -- upvalues: FFlagExpChatDictationStateStore (upval), GetDictationStateStore (upval)
            local v1 = get(false)
            set(a1)

            local v2 = true

            if a1 ~= DictationState.Recording then
                v2 = true

                if a1 ~= DictationState.Transcribing then
                    v2 = a1 == DictationState.Listening
                end
            end

            if v2 ~= u48.current then
                u48.current = v2
                local current = u44.current

                if current ~= nil and current.onActivityChanged ~= nil then
                    current.onActivityChanged(v2)
                end
            end

            if a1 ~= v1 then
                if FFlagExpChatDictationStateStore then
                    GetDictationStateStore(false).setDictationState(a1)
                end

                local current_2 = u44.current

                if current_2 ~= nil and current_2.onStateChanged ~= nil then
                    current_2.onStateChanged(a1)
                end
            end
        end

        local function fullCleanup(a1)
            -- Line: 245
            -- upvalues: u9 (val), u66 (val), u62 (val), u19 (val), ReactOtter (upval)
            -- types: a1: boolean?
            u9.stop(a1)

            if u66.current then
                pcall(task.cancel, u66.current)

                u66.current = nil
            end

            if u62.current then
                pcall(task.cancel, u62.current)

                u62.current = nil
            end

            u19(ReactOtter.instant(0))
        end

        local function handleError(a1, a2, a3)
            -- Line: 257
            -- upvalues: u25 (upval), u74 (val), u9 (val), u66 (val), u62 (val), u19 (val), ReactOtter (upval)
            -- upvalues: transitionTo (val), DictationState (upval), u44 (val)
            -- upvalues: FFlagDictationTranscriptionFinished (upval)
            -- types: a2: string, a3: string?
            u25:warning("Dictation: {} ({})", a2, a1)

            local mode = u74.current and u74.current.mode or nil
            u9.stop(nil)

            if u66.current then
                pcall(task.cancel, u66.current)

                u66.current = nil
            end

            if u62.current then
                pcall(task.cancel, u62.current)

                u62.current = nil
            end

            u19(ReactOtter.instant(0))
            transitionTo(DictationState.Idle)

            local current_3 = u44.current

            if current_3 ~= nil and current_3.onError ~= nil then
                if not FFlagDictationTranscriptionFinished or a3 == nil then
                    current_3.onError(mode, a1)
                else
                    current_3.onError(mode, a1, a3)
                end
            end

            u74.current = nil
        end

        local v3 = {get}

        React.useEffect(
            function()
                -- Line: 276
                -- upvalues: u70_2 (val), u66 (val), u62 (val), get (val), DictationState (upval)
                -- upvalues: FFlagExpChatDictationStateStore (upval), GetDictationStateStore (upval), u44 (val)
                return function()
                    -- Line: 277
                    -- upvalues: u70_2 (upval), u66 (upval), u62 (upval), get (upval), DictationState (upval)
                    -- upvalues: FFlagExpChatDictationStateStore (upval), GetDictationStateStore (upval), u44 (upval)
                    local v1 = u70_2
                    v1.current = v1.current + 1
                    v1 = u66

                    if v1.current then
                        pcall(task.cancel, v1.current)

                        v1.current = nil
                    end

                    v1 = u62

                    if v1.current then
                        pcall(task.cancel, v1.current)

                        v1.current = nil
                    end

                    if (get(false)) ~= DictationState.Idle then
                        if FFlagExpChatDictationStateStore then
                            local Idle = DictationState.Idle
                            GetDictationStateStore(false).setDictationState(Idle)
                        end

                        local current_3 = u44.current

                        if current_3 ~= nil and current_3.onStateChanged ~= nil then
                            current_3.onStateChanged(DictationState.Idle)
                        end
                    end
                end
            end,
            v3
        )

        local function emitRecordingStop(a1, a2) -- Line: 293; upvalues: u74 (val), u44 (val); types: a2: number?
            local current = u74.current
            local current_2 = u44.current

            if current_2 ~= nil
                and current_2.onRecordingStop ~= nil
                and current ~= nil
                and current.startedAt ~= nil then
                current_2.onRecordingStop(current.mode, a1, os.clock() - current.startedAt, a2)
            end
        end

        local u94 = React.useRef(nil)
        local v4 = {u9, get}
        v3 = React.useCallback(
            function(a1)
                -- Line: 304
                -- upvalues: DictationAnalytics (upval), get (val), FFlagExpChatDictationExplicitFinish (upval)
                -- upvalues: u70_2 (val), u9 (val), DictationState (upval), u66 (val), u62 (val), u19 (val)
                -- upvalues: ReactOtter (upval), transitionTo (val), u74 (val), u44 (val), u25 (upval), u52 (val)
                -- upvalues: u71 (upval), FFlagDictationTranscriptionFinished (upval), u58 (val), handleError (val)
                -- upvalues: u70 (upval)
                local UserManual = a1 or DictationAnalytics.TriggerTypes.UserManual
                local v1 = get(false)

                if FFlagExpChatDictationExplicitFinish
                    and UserManual == DictationAnalytics.TriggerTypes.SafetyIntervention then
                    u70_2.current = u70_2.current + 1
                    u9.discardPending()

                    if v1 ~= DictationState.Recording and v1 ~= DictationState.Transcribing then
                        u9.stop(true)

                        if u66.current then
                            pcall(task.cancel, u66.current)

                            u66.current = nil
                        end

                        if u62.current then
                            pcall(task.cancel, u62.current)

                            u62.current = nil
                        end

                        u19(ReactOtter.instant(0))
                        transitionTo(DictationState.Idle)

                        local current_3 = u74.current
                        local current_4 = u44.current

                        if current_4 ~= nil
                            and current_4.onRecordingStop ~= nil
                            and current_3 ~= nil
                            and current_3.startedAt ~= nil then
                            current_4.onRecordingStop(current_3.mode, UserManual, os.clock() - current_3.startedAt, nil)
                        end

                        u74.current = nil

                        return
                    end

                    return
                end

                local v2 = FFlagExpChatDictationExplicitFinish

                if v2 then
                    v2 = false

                    if v1 == DictationState.Listening then
                        v2 = UserManual == DictationAnalytics.TriggerTypes.UserManual
                    end
                end

                if v1 == DictationState.Listening and not v2 then
                    u25:debug("Dictation: exited continuous mode")
                    u9.stop(true)

                    if u66.current then
                        pcall(task.cancel, u66.current)

                        u66.current = nil
                    end

                    if u62.current then
                        pcall(task.cancel, u62.current)

                        u62.current = nil
                    end

                    u19(ReactOtter.instant(0))
                    transitionTo(DictationState.Idle)

                    local current_7 = u74.current
                    local current_8 = u44.current

                    if current_8 ~= nil
                        and current_8.onRecordingStop ~= nil
                        and current_7 ~= nil
                        and current_7.startedAt ~= nil then
                        current_8.onRecordingStop(current_7.mode, UserManual, os.clock() - current_7.startedAt, nil)
                    end

                    u74.current = nil

                    return
                end

                if v1 ~= DictationState.Recording and not v2 then
                    return
                end

                if u66.current then
                    pcall(task.cancel, u66.current)

                    u66.current = nil
                end

                if u62.current then
                    pcall(task.cancel, u62.current)

                    u62.current = nil
                end

                if not u52.current then
                    u25:debug("Dictation: no voice activity, returning to idle")
                    u9.stop(nil)

                    if u66.current then
                        pcall(task.cancel, u66.current)

                        u66.current = nil
                    end

                    if u62.current then
                        pcall(task.cancel, u62.current)

                        u62.current = nil
                    end

                    u19(ReactOtter.instant(0))
                    transitionTo(DictationState.Idle)

                    local current_13 = u74.current
                    local current_14 = u44.current

                    if current_14 ~= nil
                        and current_14.onRecordingStop ~= nil
                        and current_13 ~= nil
                        and current_13.startedAt ~= nil then
                        current_14.onRecordingStop(current_13.mode, UserManual, os.clock() - current_13.startedAt, nil)
                    end

                    u74.current = nil

                    return
                end

                if u9.audioDeviceInputRef.current then
                    u9.audioDeviceInputRef.current.Muted = true
                end

                if FFlagExpChatDictationExplicitFinish and not u9.finishInput() then
                    u25:warning("Dictation: explicit finish unavailable, waiting for muted input to end speech")
                end

                if v2 then
                    u9.drain(u71)
                    transitionTo(DictationState.Idle)

                    local current_15 = u74.current
                    local current_16 = u44.current

                    if current_16 ~= nil
                        and current_16.onRecordingStop ~= nil
                        and current_15 ~= nil
                        and current_15.startedAt ~= nil then
                        current_16.onRecordingStop(current_15.mode, UserManual, os.clock() - current_15.startedAt, nil)
                    end

                    u74.current = nil

                    return
                end

                local current_17 = if not FFlagDictationTranscriptionFinished then nil else u58.current

                if current_17 ~= nil then
                    local current_18 = u74.current
                    local current_19 = u44.current

                    if current_19 ~= nil
                        and current_19.onRecordingStop ~= nil
                        and current_18 ~= nil
                        and current_18.startedAt ~= nil then
                        current_19.onRecordingStop(current_18.mode, UserManual, os.clock() - current_18.startedAt, nil)
                    end

                    handleError(u70.TranscriptionFailed, "transcription finished without text: " .. current_17, current_17)

                    return
                end

                transitionTo(DictationState.Transcribing)
                u25:debug("Dictation: stopped recording, waiting for transcription")

                local current_20 = u74.current
                local current_21 = u44.current

                if current_21 ~= nil
                    and current_21.onRecordingStop ~= nil
                    and current_20 ~= nil
                    and current_20.startedAt ~= nil then
                    current_21.onRecordingStop(current_20.mode, UserManual, os.clock() - current_20.startedAt, nil)
                end

                u66.current = task.delay(
                    u71,
                    function() -- Line: 383; upvalues: handleError (upval), u70 (upval)
                        handleError(u70.TranscriptionFailed, "transcription timed out")
                    end
                )
            end,
            v4
        )
        u94.current = v3
        local v5 = {u9, get}
        local v6 = React.useCallback(
            function(a1)
                -- Line: 389
                -- upvalues: get (val), DictationState (upval), u74 (val), u70_2 (val), u52 (val)
                -- upvalues: FFlagDictationTranscriptionFinished (upval), u58 (val), u9 (val), u25 (upval)
                -- upvalues: DictationAnalytics (upval), u44 (val), u66 (val), u62 (val), u19 (val), ReactOtter (upval)
                -- upvalues: transitionTo (val), DictationMode (upval), handleError (val), u70 (upval), u14 (val)
                -- upvalues: u72 (upval), u94 (val), FFlagExpChatDictationExplicitFinish (upval)
                -- upvalues: requestMicPermission (upval), PermissionStatus (upval)
                if (get(false)) ~= DictationState.Idle then
                    return
                end

                u74.current = {mode = a1}
                local v1 = u70_2
                v1.current = v1.current + 1
                local current = u70_2.current

                local function doStartStandard()
                    -- Line: 401
                    -- upvalues: u52 (upval), FFlagDictationTranscriptionFinished (upval), u74 (upval), u58 (upval)
                    -- upvalues: u9 (upval), u25 (upval), get (upval), DictationState (upval)
                    -- upvalues: DictationAnalytics (upval), u44 (upval), u66 (upval), u62 (upval), u19 (upval)
                    -- upvalues: ReactOtter (upval), transitionTo (upval), DictationMode (upval), handleError (upval)
                    -- upvalues: u70 (upval), u14 (upval), u72 (upval), u94 (upval)
                    u52.current = false
                    local current = if not FFlagDictationTranscriptionFinished then nil else u74.current

                    if FFlagDictationTranscriptionFinished then
                        u58.current = nil
                    end

                    local success, err = pcall(function()
                        -- Line: 408
                        -- upvalues: u9 (upval), u25 (upval), get (upval), DictationState (upval)
                        -- upvalues: DictationAnalytics (upval), u74 (upval), u44 (upval), u66 (upval), u62 (upval)
                        -- upvalues: u19 (upval), ReactOtter (upval), transitionTo (upval), DictationMode (upval)
                        -- upvalues: u52 (upval), FFlagDictationTranscriptionFinished (upval), u58 (upval)
                        -- upvalues: current (val), handleError (upval), u70 (upval)
                        u9.start({
                            onTranscription = function(a1)
                                -- Line: 410
                                -- upvalues: u25 (upval), get (upval), DictationState (upval)
                                -- upvalues: DictationAnalytics (upval), u74 (upval), u44 (upval), u9 (upval)
                                -- upvalues: u66 (upval), u62 (upval), u19 (upval), ReactOtter (upval)
                                -- upvalues: transitionTo (upval), DictationMode (upval)
                                -- types: a1: string
                                u25:debug("Dictation: received transcription: {}", a1)

                                if (get(false)) == DictationState.Recording then
                                    local AutoPause = DictationAnalytics.TriggerTypes.AutoPause
                                    local v1 = #a1
                                    local current = u74.current
                                    local current_2 = u44.current

                                    if current_2 ~= nil
                                        and current_2.onRecordingStop ~= nil
                                        and current ~= nil
                                        and current.startedAt ~= nil then
                                        current_2.onRecordingStop(current.mode, AutoPause, os.clock() - current.startedAt, v1)
                                    end
                                end

                                u9.stop(nil)

                                local v2 = u66

                                if v2.current then
                                    pcall(task.cancel, v2.current)

                                    v2.current = nil
                                end

                                v2 = u62

                                if v2.current then
                                    pcall(task.cancel, v2.current)

                                    v2.current = nil
                                end

                                u19(ReactOtter.instant(0))
                                transitionTo(DictationState.Idle)

                                local current_5 = u44.current

                                if current_5 ~= nil and current_5.onTranscription ~= nil then
                                    current_5.onTranscription(a1, DictationMode.Standard)
                                end

                                u74.current = nil
                            end,
                            onSpeechStarted = function()
                                -- Line: 426
                                -- upvalues: u52 (upval), FFlagDictationTranscriptionFinished (upval), u58 (upval)
                                u52.current = true

                                if FFlagDictationTranscriptionFinished then
                                    u58.current = nil
                                end
                            end,
                            onTranscriptionFinished = if not FFlagDictationTranscriptionFinished then
                                nil
                            else
                                function(a1, a2)
                                    -- Line: 436
                                    -- upvalues: u74 (upval), current (upval), get (upval), DictationState (upval)
                                    -- upvalues: u58 (upval), handleError (upval), u70 (upval)
                                    -- types: a1: string, a2: number
                                    if u74.current == current and a1 ~= "text" then
                                        local v1 = get(false)

                                        if v1 == DictationState.Recording then
                                            u58.current = if a2 ~= 0 then nil else a1
                                            return
                                        end

                                        if v1 == DictationState.Transcribing and a2 == 0 then
                                            handleError(u70.TranscriptionFailed, "transcription finished without text: " .. a1, a1)
                                        end
                                    end
                                end,
                            onError = function(a1) -- Line: 452; upvalues: handleError (upval), u70 (upval); types: a1: string
                                handleError(u70.TranscriptionFailed, a1)
                            end,
                        })
                    end)

                    if not success then
                        handleError(u70.Other, "failed to start recording: " .. tostring(err))
                        return
                    end

                    transitionTo(DictationState.Recording)

                    if u74.current then
                        u74.current.startedAt = os.clock()
                    end

                    local current_2 = u44.current

                    if current_2 and current_2.onRecordingStart then
                        current_2.onRecordingStart(DictationMode.Standard, DictationAnalytics.TriggerTypes.UserManual)
                    end

                    u14(10)
                    u19(ReactOtter.instant(1))

                    task.defer(function() -- Line: 478; upvalues: u19 (upval), ReactOtter (upval), u72 (upval)
                        u19(ReactOtter.ease(0, u72))
                    end)

                    u25:debug("Dictation: started recording")

                    local v1 = u62
                    local u53 = u14

                    if v1.current then
                        pcall(task.cancel, v1.current)

                        v1.current = nil
                    end

                    v1.current = task.spawn(function() -- Line: 144; upvalues: u53 (val)
                        for i = 1, 10 do
                            task.wait(1)
                            u53(10 - i)
                        end
                    end)
                    u66.current = task.delay(
                        10,
                        function() -- Line: 485; upvalues: u25 (upval), u94 (upval), DictationAnalytics (upval)
                            u25:debug("Dictation: max recording time reached, stopping")

                            if u94.current then
                                u94.current(DictationAnalytics.TriggerTypes.TimeUp)
                            end
                        end
                    )
                end

                local function doStartContinuous()
                    -- Line: 496
                    -- upvalues: u74 (upval), FFlagExpChatDictationExplicitFinish (upval), u52 (upval), u9 (upval)
                    -- upvalues: u25 (upval), u44 (upval), DictationMode (upval), handleError (upval), u70 (upval)
                    -- upvalues: transitionTo (upval), DictationState (upval), DictationAnalytics (upval)
                    local current = u74.current

                    if FFlagExpChatDictationExplicitFinish then
                        u52.current = false
                    end

                    local success, err = pcall(function()
                        -- Line: 501
                        -- upvalues: u9 (upval), u25 (upval), u44 (upval), DictationMode (upval)
                        -- upvalues: FFlagExpChatDictationExplicitFinish (upval), u74 (upval), current (val)
                        -- upvalues: u52 (upval), handleError (upval), u70 (upval)
                        u9.start(
                            {
                                onTranscription = function(a1)
                                    -- Line: 503
                                    -- upvalues: u25 (upval), u44 (upval), DictationMode (upval)
                                    -- types: a1: string
                                    u25:debug("Dictation: continuous utterance: {}", a1)

                                    local current = u44.current

                                    if current ~= nil and current.onTranscription ~= nil then
                                        current.onTranscription(a1, DictationMode.Continuous)
                                    end
                                end,
                                onSpeechStarted = function()
                                    -- Line: 510
                                    -- upvalues: FFlagExpChatDictationExplicitFinish (upval), u74 (upval)
                                    -- upvalues: current (upval), u52 (upval), u44 (upval), DictationMode (upval)
                                    if FFlagExpChatDictationExplicitFinish and u74.current ~= current then
                                        return
                                    end

                                    if FFlagExpChatDictationExplicitFinish then
                                        u52.current = true
                                    end

                                    local current_2 = u44.current

                                    if current_2 ~= nil and current_2.onSpeechStarted ~= nil then
                                        current_2.onSpeechStarted(DictationMode.Continuous)
                                    end
                                end,
                                onError = function(a1)
                                    -- Line: 522
                                    -- upvalues: FFlagExpChatDictationExplicitFinish (upval), u74 (upval)
                                    -- upvalues: current (upval), handleError (upval), u70 (upval)
                                    -- types: a1: string
                                    if FFlagExpChatDictationExplicitFinish and u74.current ~= current then
                                        return
                                    end

                                    handleError(u70.TranscriptionFailed, a1)
                                end,
                            },
                            {continuous = true}
                        )
                    end)

                    if not success then
                        handleError(u70.Other, "failed to enter continuous mode: " .. tostring(err))
                        return
                    end

                    transitionTo(DictationState.Listening)

                    if u74.current then
                        u74.current.startedAt = os.clock()
                    end

                    local current_2 = u44.current

                    if current_2 and current_2.onRecordingStart then
                        current_2.onRecordingStart(DictationMode.Continuous, DictationAnalytics.TriggerTypes.UserManual)
                    end

                    u25:debug("Dictation: entered continuous mode")
                end

                local function isStalePermissionRequest() -- Line: 547; upvalues: u70_2 (upval), current (val)
                    return u70_2.current ~= current
                end

                ;((requestMicPermission()):andThen(function(a1_2)
                    -- Line: 554
                    -- upvalues: u70_2 (upval), current (val), u44 (upval), a1 (val), PermissionStatus (upval)
                    -- upvalues: handleError (upval), u70 (upval), DictationMode (upval), doStartContinuous (val)
                    -- upvalues: doStartStandard (val)
                    if u70_2.current ~= current then
                        return
                    end

                    local current_2 = u44.current

                    if current_2 ~= nil and current_2.onPermissionResolved ~= nil then
                        current_2.onPermissionResolved(a1_2.status, a1)
                    end

                    if a1_2.status == PermissionStatus.Denied then
                        handleError(u70.PermissionDenied, if not a1_2.error then "microphone permission denied" else "microphone permission denied: " .. a1_2.error)
                        return
                    end

                    if a1 == DictationMode.Continuous then
                        doStartContinuous()
                        return
                    end

                    doStartStandard()
                end)):catch(function(a1)
                    -- Line: 577
                    -- upvalues: u70_2 (upval), current (val), handleError (upval), u70 (upval)
                    if u70_2.current ~= current then
                        return
                    end

                    handleError(u70.PermissionDenied, "mic permission request failed: " .. tostring(a1))
                end)
            end,
            v5
        )
        v4 = React.useCallback(
            function()
                -- Line: 589
                -- upvalues: u25 (upval), u70_2 (val), u9 (val), u66 (val), u62 (val), u19 (val), ReactOtter (upval)
                -- upvalues: transitionTo (val), DictationState (upval), DictationAnalytics (upval), u74 (val)
                -- upvalues: u44 (val)
                u25:debug("Dictation: cancelled")

                u70_2.current = u70_2.current + 1
                u9.stop(true)

                if u66.current then
                    pcall(task.cancel, u66.current)

                    u66.current = nil
                end

                if u62.current then
                    pcall(task.cancel, u62.current)

                    u62.current = nil
                end

                u19(ReactOtter.instant(0))
                transitionTo(DictationState.Idle)

                local UserManual = DictationAnalytics.TriggerTypes.UserManual
                local current_3 = u74.current
                local current_4 = u44.current

                if current_4 ~= nil
                    and current_4.onRecordingStop ~= nil
                    and current_3 ~= nil
                    and current_3.startedAt ~= nil then
                    current_4.onRecordingStop(current_3.mode, UserManual, os.clock() - current_3.startedAt, nil)
                end

                u74.current = nil
            end,
            {}
        )
        local u121 = v2:map(function(a1) -- Line: 599; upvalues: formatTime (upval); types: a1: number
            return formatTime(a1)
        end)
        local v7 = {u121, u18, u40, u28, u31, u37, u34, u22, u25_2}

        return {
            getDictationState = get,
            startDictation = v6,
            stopDictation = v3,
            cancel = v4,
            audioDeviceInput = u9.audioDeviceInput,
            bindings = React.useMemo(
                function()
                    -- Line: 604
                    -- upvalues: u22 (val), u34 (val), u25_2 (val), u28 (val), u31 (val), u37 (val), u40 (val)
                    -- upvalues: u121 (val), u18 (val)
                    return {
                        isRecording = u22,
                        isNotRecording = u34,
                        isTranscribing = u25_2,
                        isBusy = u28,
                        isIdle = u31,
                        isListening = u37,
                        isAudioActive = u40,
                        countdownText = u121,
                        countdownProgress = u18,
                    }
                end,
                v7
            ),
        }
    end,
    DictationState = DictationState,
    DictationErrorReason = u70,
    formatTime = formatTime,
}