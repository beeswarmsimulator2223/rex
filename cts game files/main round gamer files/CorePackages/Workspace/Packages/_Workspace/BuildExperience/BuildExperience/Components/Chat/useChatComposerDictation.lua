-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.useChatComposerDictation
-- Decompile time: 10.79 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local React = require(Parent.React)
local Constants = require(Parent.DictationCore.Constants)

require(Parent.Signals)

local joinPhrase = require(Parent.DictationCore.joinPhrase)
local useDictation = require(Parent.DictationCore.useDictation)
local FFlagBuildExperienceComposerDictationSentenceJoin = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictationSentenceJoin)
local FFlagBuildExperienceComposerDictationLongRecording = require(BuildExperience.Flags.FFlagBuildExperienceComposerDictationLongRecording)
local ensureDictationAudio = require(BuildExperience.utils.ensureDictationAudio)
local joinDictatedPhrase = require(BuildExperience.utils.joinDictatedPhrase)

require(script.Parent.createComposerDictationTelemetry)

local DictationState = Constants.DictationState

return function(a1)
    -- Line: 57
    -- upvalues: React (val), FFlagBuildExperienceComposerDictationSentenceJoin (val), joinDictatedPhrase (val)
    -- upvalues: joinPhrase (val), FFlagBuildExperienceComposerDictationLongRecording (val), useDictation (val)
    -- upvalues: DictationState (val), ensureDictationAudio (val)
    -- types: a1: table
    local getText = a1.getText
    local onTextChanged = a1.onTextChanged
    local onTranscript = a1.onTranscript
    local onEmptyTranscript = a1.onEmptyTranscript
    local telemetry = a1.telemetry
    local v1 = {getText, onTextChanged, onTranscript, onEmptyTranscript, telemetry}
    local v2 = React.useCallback(
        function(a1)
            -- Line: 66
            -- upvalues: telemetry (val), onEmptyTranscript (val), onTranscript (val), getText (val)
            -- upvalues: FFlagBuildExperienceComposerDictationSentenceJoin (upval), joinDictatedPhrase (upval)
            -- upvalues: joinPhrase (upval), onTextChanged (val)
            -- types: a1: string
            if string.find(a1, "%S") == nil then
                if telemetry ~= nil then
                    telemetry.logTranscription("empty", 0)
                end

                if onEmptyTranscript ~= nil then
                    onEmptyTranscript()
                end

                return
            end

            if onTranscript ~= nil and onTranscript(a1) then
                if telemetry ~= nil then
                    telemetry.logTranscription("chip_picked", #a1)
                end

                return
            end

            local v1 = getText()
            onTextChanged(if not FFlagBuildExperienceComposerDictationSentenceJoin then joinPhrase(v1, a1) else joinDictatedPhrase(v1, a1))

            if telemetry ~= nil then
                local v2
                local v3 = if string.find(v1, "%S") == nil then 0 else #v1
                local v4 = #a1

                if FFlagBuildExperienceComposerDictationSentenceJoin then
                    local v5 = string.sub(v2, #v1 + 1)
                    v4 = #(string.match(v5, "^%s*(.*)$") or v5)

                    if v4 == 0 then
                        v4 = #a1
                    end
                end

                telemetry.markDictatedText(v2, v4, v3)
                telemetry.logTranscription("inserted", #a1)
            end
        end,
        v1
    )
    local u19, u20 = React.useState(false)
    local u24 = React.useRef(false)
    local u28 = React.useRef(nil)
    local u32 = React.useRef(0)

    local function setIsStarting(a1)
        -- Line: 111
        -- upvalues: u32 (val), u24 (val), u20 (val), u28 (val)
        -- types: a1: boolean
        local v1 = u32
        v1.current = v1.current + 1
        u24.current = a1

        u20(a1)

        if a1 then
            local current = u32.current
            task.delay(
                60,
                function() -- Line: 119; upvalues: u32 (upval), current (val), u28 (upval)
                    if u32.current == current and u28.current ~= nil then
                        u28.current()
                    end
                end
            )
        end
    end

    local u37 = React.useRef(nil)
    local u41 = React.useRef(false)
    local u45 = React.useRef(telemetry)
    u45.current = telemetry

    React.useEffect(
        function() -- Line: 133; upvalues: u32 (val), u37 (val), u45 (val), u41 (val)
            return function() -- Line: 134; upvalues: u32 (upval), u37 (upval), u45 (upval), u41 (upval)
                local v1 = u32
                v1.current = v1.current + 1
                local current = u37.current
                local current_2 = u45.current

                if current ~= nil and not u41.current and current_2 ~= nil then
                    u41.current = true
                    current_2.logRecordingStop("cancelled", os.clock() - current)
                end
            end
        end,
        {}
    )

    local u54 = React.useRef(false)
    local u58 = React.useRef(nil)
    local onNoSpeech = a1.onNoSpeech
    local v3 = if not FFlagBuildExperienceComposerDictationLongRecording then
        0
    else
        a1.minRecordingSeconds or 0.8

    local function reportNoSpeech(a1) -- Line: 159; upvalues: telemetry (val), onNoSpeech (val); types: a1: boolean?
        if telemetry ~= nil then
            telemetry.logTranscription("no_speech", 0)
        end

        if onNoSpeech ~= nil and not a1 then
            onNoSpeech()
        end
    end

    local v4 = useDictation({
        usageType = "build_input_stt",
        containerName = "BuildComposerDictation",
        maxRecordingSeconds = if not FFlagBuildExperienceComposerDictationLongRecording then nil else 30,
        disableVoiceDetection = if not FFlagBuildExperienceComposerDictationLongRecording then nil else true,
        minRecordingSeconds = if not FFlagBuildExperienceComposerDictationLongRecording then nil else v3,
        onTranscription = v2,
        onActivityChanged = function() -- Line: 180; upvalues: u32 (val), u24 (val), u20 (val)
            u32.current = u32.current + 1
            u24.current = false

            u20(false)
        end,
        onError = function(a1_2, a2) -- Line: 184; upvalues: u32 (val), u24 (val), u20 (val), telemetry (val), a1 (val)
            u32.current = u32.current + 1
            u24.current = false

            u20(false)

            if telemetry ~= nil then
                telemetry.logError(a2)
            end

            if a1.onError ~= nil then
                a1.onError(a2)
            end
        end,
        onPermissionResolved = function(a1_2) -- Line: 193; upvalues: u32 (val), u24 (val), u20 (val), telemetry (val), a1 (val)
            u32.current = u32.current + 1
            u24.current = false

            u20(false)

            if telemetry ~= nil then
                telemetry.logPermission(a1_2)
            end

            if a1.onPermissionResolved ~= nil then
                a1.onPermissionResolved(a1_2)
            end
        end,
        onRecordingStart = function() -- Line: 202; upvalues: u41 (val), u37 (val), telemetry (val), a1 (val)
            u41.current = false
            u37.current = os.clock()

            if telemetry ~= nil then
                telemetry.logRecordingStart()
            end

            if a1.onRecordingStart ~= nil then
                a1.onRecordingStart()
            end
        end,
        onRecordingStop = function(a1, a2, a3, a4, a5)
            -- Line: 212
            -- upvalues: u32 (val), u24 (val), u20 (val), u37 (val), u41 (val), telemetry (val), u54 (val), u58 (val)
            -- upvalues: DictationState (upval), onNoSpeech (val)
            u32.current = u32.current + 1
            u24.current = false

            u20(false)

            u37.current = nil

            if u41.current then
                return
            end

            u41.current = true

            if telemetry ~= nil then
                telemetry.logRecordingStop(if not u54.current then a2 else "cancelled", a3)
            end

            local current = u58.current

            if not u54.current and current ~= nil then
                local v1 = current(false)

                if v1 == DictationState.Idle then
                    v1 = a5 == true

                    if telemetry ~= nil then
                        telemetry.logTranscription("no_speech", 0)
                    end

                    if onNoSpeech ~= nil and not v1 then
                        onNoSpeech()
                    end
                end
            end
        end,
        onNoSpeech = if not FFlagBuildExperienceComposerDictationLongRecording then
            nil
        else
            function() -- Line: 232; upvalues: telemetry (val), onNoSpeech (val)
                if telemetry ~= nil then
                    telemetry.logTranscription("no_speech", 0)
                end

                if onNoSpeech ~= nil then
                    onNoSpeech()
                end
            end,
    })
    u58.current = v4.getDictationState
    local startDictation = v4.startDictation
    local cancel = v4.cancel
    local u151 = React.useRef(v4)
    u151.current = v4
    local useMemo = React.useMemo
    local v5 = {
        v4.getDictationState,
        v4.getIsMicInUseElsewhere,
        v4.stopDictation,
        v4.bindings.countdownProgress,
        v4.audioDeviceInput,
        startDictation,
        cancel,
    }
    local v6 = useMemo(
        function()
            -- Line: 247
            -- upvalues: u151 (val), u24 (val), DictationState (upval), ensureDictationAudio (upval), u32 (val)
            -- upvalues: u20 (val), u28 (val), startDictation (val), u54 (val), cancel (val)
            local v1 = table.clone(u151.current)

            function v1.startDictation(a1)
                -- Line: 249
                -- upvalues: u24 (upval), u151 (upval), DictationState (upval), ensureDictationAudio (upval)
                -- upvalues: u32 (upval), u20 (upval), u28 (upval), startDictation (upval)
                if u24.current then
                    return
                end

                local current_2 = u151.current
                local v1 = current_2.getDictationState(false)

                if v1 == DictationState.Idle and not current_2.getIsMicInUseElsewhere(false) then
                    ensureDictationAudio()

                    v1 = u32
                    v1.current = v1.current + 1
                    u24.current = true

                    u20(true)

                    local current = u32.current
                    task.delay(
                        60,
                        function() -- Line: 119; upvalues: u32 (upval), current (val), u28 (upval)
                            if u32.current == current and u28.current ~= nil then
                                u28.current()
                            end
                        end
                    )
                end

                startDictation(a1)
            end

            function v1.cancel()
                -- Line: 266
                -- upvalues: u54 (upval), cancel (upval), u32 (upval), u24 (upval), u20 (upval)
                u54.current = true
                cancel()

                u54.current = false
                local v1 = u32
                v1.current = v1.current + 1
                u24.current = false

                u20(false)
            end

            return v1
        end,
        v5
    )
    local getDictationState = v6.getDictationState
    local cancel_2 = v6.cancel
    u28.current = cancel_2
    local useEffect_2 = React.useEffect
    local v7 = {a1.isDisabled, u19, getDictationState, cancel_2}

    useEffect_2(
        function()
            -- Line: 288
            -- upvalues: a1 (val), u19 (val), getDictationState (val), DictationState (upval), cancel_2 (val)
            if a1.isDisabled then
                if u19 or (getDictationState(false)) ~= DictationState.Idle then
                    cancel_2()
                end
            end
        end,
        v7
    )

    return v6, u19
end