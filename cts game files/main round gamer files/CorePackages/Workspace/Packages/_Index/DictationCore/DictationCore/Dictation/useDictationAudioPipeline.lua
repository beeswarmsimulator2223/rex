-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.DictationCore.DictationCore.Dictation.useDictationAudioPipeline
-- Decompile time: 10.38 ms

local CoreGui = game:GetService("CoreGui")
local Players = game:GetService("Players")
local DictationCore = script:FindFirstAncestor("DictationCore")
local Parent = DictationCore.Parent
local React = require(Parent.React)
local SharedFlags = require(Parent.SharedFlags)
local FFlagDictationAudioDeviceInputEnabled = SharedFlags.FFlagDictationAudioDeviceInputEnabled
local FFlagDictationTranscriptionFinished = SharedFlags.FFlagDictationTranscriptionFinished
local EngineFeatureAudioSpeechToTextTranscriptionFinished = FFlagDictationTranscriptionFinished

if EngineFeatureAudioSpeechToTextTranscriptionFinished then
    EngineFeatureAudioSpeechToTextTranscriptionFinished = require(DictationCore.Flags.EngineFeatureAudioSpeechToTextTranscriptionFinished)
end

local FFlagDictationSendUsageType = require(DictationCore.Flags.FFlagDictationSendUsageType)
local disableDictationVoiceDetection = require(script.Parent.disableDictationVoiceDetection)
local finishDictationInput = require(script.Parent.finishDictationInput)
local prepareDictationInput = require(script.Parent.prepareDictationInput)
local FFlagDictationExplicitFinish = require(DictationCore.Flags.FFlagDictationExplicitFinish)
local FFlagDictationStreamingAudio = require(DictationCore.Flags.FFlagDictationStreamingAudio)
local FFlagDictationMaxRecordingSeconds = require(DictationCore.Flags.FFlagDictationMaxRecordingSeconds)
local setDictationUsageType = require(script.Parent.setDictationUsageType)

local function connectTranscriptionFinished(a1, a2)
    -- Line: 75
    -- upvalues: EngineFeatureAudioSpeechToTextTranscriptionFinished (val)
    -- types: a1: userdata, a2: function
    if not EngineFeatureAudioSpeechToTextTranscriptionFinished then
        return nil
    end

    local success, err = pcall(function() -- Line: 82; upvalues: a1 (val), a2 (val)
        return a1.TranscriptionFinished:Connect(function(a1, a2_2, a3)
            -- Line: 85
            -- upvalues: a2 (upval)
            -- types: a1: string, a2_2: string, a3: number
            a2(a1, a3)
        end)
    end)

    if success then
        return err
    end

    return nil
end

local function destroyIfExists(a1) -- Line: 93; types: a1: table
    if a1.current then
        a1.current:Destroy()

        a1.current = nil
    end
end

local function disconnectIfExists(a1) -- Line: 100; types: a1: table
    if a1.current then
        a1.current:Disconnect()

        a1.current = nil
    end
end

local function teardownInstances(a1)
    -- Line: 107
    -- upvalues: FFlagDictationTranscriptionFinished (val)
    -- types: a1: table
    local textConnection = a1.textConnection

    if textConnection.current then
        textConnection.current:Disconnect()

        textConnection.current = nil
    end

    local vadConnection = a1.vadConnection

    if vadConnection.current then
        vadConnection.current:Disconnect()

        vadConnection.current = nil
    end

    if FFlagDictationTranscriptionFinished then
        local statusConnection = a1.statusConnection

        if statusConnection.current then
            statusConnection.current:Disconnect()

            statusConnection.current = nil
        end
    end

    local wire = a1.wire

    if wire.current then
        wire.current:Destroy()

        wire.current = nil
    end

    local audioSTT = a1.audioSTT

    if audioSTT.current then
        audioSTT.current:Destroy()

        audioSTT.current = nil
    end

    local audioDeviceInput = a1.audioDeviceInput

    if audioDeviceInput.current then
        audioDeviceInput.current:Destroy()

        audioDeviceInput.current = nil
    end

    local container = a1.container

    if container.current then
        container.current:Destroy()

        container.current = nil
    end
end

local function teardownPending(a1) -- Line: 119; upvalues: teardownInstances (val); types: a1: table
    for i, j in a1 do
        pcall(task.cancel, j)
        teardownInstances(i)

        a1[i] = nil
    end
end

return function()
    -- Line: 127
    -- upvalues: React (val), FFlagDictationTranscriptionFinished (val), teardownInstances (val), teardownPending (val)
    -- upvalues: EngineFeatureAudioSpeechToTextTranscriptionFinished (val), Players (val), CoreGui (val)
    -- upvalues: FFlagDictationAudioDeviceInputEnabled (val), FFlagDictationStreamingAudio (val)
    -- upvalues: FFlagDictationSendUsageType (val), setDictationUsageType (val), FFlagDictationExplicitFinish (val)
    -- upvalues: prepareDictationInput (val), FFlagDictationMaxRecordingSeconds (val)
    -- upvalues: disableDictationVoiceDetection (val), finishDictationInput (val)
    local u3, u4 = React.useState(nil)
    local u8 = React.useRef({})
    local u12 = React.useRef(nil)
    local u16 = React.useRef(nil)
    local u20 = React.useRef(nil)
    local u24 = React.useRef(nil)
    local u28 = React.useRef(nil)
    local u32 = React.useRef(nil)
    local u38 = if not FFlagDictationTranscriptionFinished then nil else React.useRef(nil)
    local u50 = React.useMemo(
        function() -- Line: 141; upvalues: u12 (val), u16 (val), u20 (val), u24 (val), u28 (val), u32 (val), u38 (val)
            return {
                audioDeviceInput = u12,
                audioSTT = u16,
                wire = u20,
                container = u24,
                textConnection = u28,
                vadConnection = u32,
                statusConnection = u38,
            }
        end,
        {}
    )
    local v1 = {u50}
    local u58 = React.useCallback(
        function(a1)
            -- Line: 153
            -- upvalues: teardownInstances (upval), u50 (val), teardownPending (upval), u8 (val), u4 (val)
            -- types: a1: boolean?
            teardownInstances(u50)

            if a1 then
                teardownPending(u8.current)
            end

            u4(nil)
        end,
        v1
    )
    local v2 = {u50}
    local u64 = React.useCallback(
        function(a1)
            -- Line: 161
            -- upvalues: u50 (val), FFlagDictationTranscriptionFinished (upval), u8 (val), teardownInstances (upval)
            -- upvalues: EngineFeatureAudioSpeechToTextTranscriptionFinished (upval), u4 (val)
            -- types: a1: number
            local u1 = {}
            u1.audioDeviceInput = {current = u50.audioDeviceInput.current}
            u1.audioSTT = {current = u50.audioSTT.current}
            u1.wire = {current = u50.wire.current}
            u1.container = {current = u50.container.current}
            u1.textConnection = {current = u50.textConnection.current}
            u1.vadConnection = {current = u50.vadConnection.current}
            u1.statusConnection = if not FFlagDictationTranscriptionFinished then
                u50.statusConnection
            else
                {current = u50.statusConnection.current}
            u50.audioDeviceInput.current = nil
            u50.audioSTT.current = nil
            u50.wire.current = nil
            u50.container.current = nil
            u50.textConnection.current = nil
            u50.vadConnection.current = nil

            if FFlagDictationTranscriptionFinished then
                u50.statusConnection.current = nil
            end

            local vadConnection = u1.vadConnection

            if vadConnection.current then
                vadConnection.current:Disconnect()

                vadConnection.current = nil
            end

            u8.current[u1] = (task.delay(
                a1,
                function() -- Line: 186; upvalues: u8 (upval), u1 (val), teardownInstances (upval)
                    u8.current[u1] = nil
                    teardownInstances(u1)
                end
            ))

            if FFlagDictationTranscriptionFinished then
                local statusConnection_2 = u1.statusConnection

                if statusConnection_2.current then
                    statusConnection_2.current:Disconnect()

                    statusConnection_2.current = nil
                end

                local current = u1.audioSTT.current

                if current then
                    local v1
                    local statusConnection_3 = u1.statusConnection

                    local function u87(a1, a2)
                        -- Line: 197
                        -- upvalues: u8 (upval), u1 (val), teardownInstances (upval)
                        -- types: a1: string, a2: number
                        local v1 = u8.current[u1]

                        if a2 == 0 and v1 then
                            pcall(task.cancel, v1)

                            u8.current[u1] = nil
                            teardownInstances(u1)
                        end
                    end

                    if EngineFeatureAudioSpeechToTextTranscriptionFinished then
                        local success, err = pcall(function() -- Line: 82; upvalues: current (val), u87 (val)
                            return current.TranscriptionFinished:Connect(function(a1, a2, a3)
                                -- Line: 85
                                -- upvalues: u87 (upval)
                                -- types: a1: string, a2: string, a3: number
                                u87(a1, a3)
                            end)
                        end)
                        v1 = if not success then nil else err
                    else
                        v1 = nil
                    end

                    statusConnection_3.current = v1
                end
            end

            u4(nil)
        end,
        v2
    )
    local v3 = {u50}
    local u70 = React.useCallback(
        function(a1, a2)
            -- Line: 212
            -- upvalues: Players (upval), teardownInstances (upval), u50 (val), CoreGui (upval)
            -- upvalues: FFlagDictationAudioDeviceInputEnabled (upval), FFlagDictationStreamingAudio (upval)
            -- upvalues: FFlagDictationSendUsageType (upval), setDictationUsageType (upval)
            -- upvalues: FFlagDictationExplicitFinish (upval), prepareDictationInput (upval)
            -- upvalues: FFlagDictationMaxRecordingSeconds (upval), disableDictationVoiceDetection (upval)
            -- upvalues: FFlagDictationTranscriptionFinished (upval)
            -- upvalues: EngineFeatureAudioSpeechToTextTranscriptionFinished (upval), u4 (val)
            -- types: a1: table, a2: table?
            local LocalPlayer = Players.LocalPlayer

            if not LocalPlayer then
                error("No local player")
            end

            teardownInstances(u50)

            local u14 = false

            if a2 ~= nil then
                u14 = a2.continuous == true
            end

            local containerName = if a2 == nil then
                "ExpChatDictation"
            else
                if a2.containerName == nil then "ExpChatDictation" else a2.containerName
            local Folder = Instance.new("Folder")
            Folder.Name = containerName
            Folder.Parent = CoreGui
            u50.container.current = Folder
            local AudioDeviceInput = Instance.new("AudioDeviceInput")

            if FFlagDictationAudioDeviceInputEnabled then
                pcall(function() -- Line: 241; upvalues: AudioDeviceInput (val)
                    AudioDeviceInput.DictationEnabled = true
                end)
            end

            AudioDeviceInput.Player = LocalPlayer
            AudioDeviceInput.Muted = false

            if FFlagDictationStreamingAudio and u14 then
                AudioDeviceInput.Streaming = true
            end

            AudioDeviceInput.Parent = Folder
            AudioDeviceInput.Active = true
            u50.audioDeviceInput.current = AudioDeviceInput
            local AudioSpeechToText = Instance.new("AudioSpeechToText")

            if FFlagDictationStreamingAudio and u14 then
                AudioSpeechToText.Streaming = true
            end

            AudioSpeechToText.DictationEnabled = true

            if FFlagDictationSendUsageType then
                setDictationUsageType(AudioSpeechToText, u14, if a2 == nil then nil else a2.usageType)
            end

            if FFlagDictationExplicitFinish
                and prepareDictationInput(AudioSpeechToText)
                and FFlagDictationMaxRecordingSeconds
                and a2 ~= nil
                and a2.disableVoiceDetection == true then
                disableDictationVoiceDetection(AudioSpeechToText)
            end

            AudioSpeechToText.Enabled = true
            AudioSpeechToText.Parent = Folder
            u50.audioSTT.current = AudioSpeechToText
            local Wire = Instance.new("Wire")
            Wire.SourceInstance = AudioDeviceInput
            Wire.TargetInstance = AudioSpeechToText
            Wire.Parent = Folder
            u50.wire.current = Wire
            u50.textConnection.current = (AudioSpeechToText:GetPropertyChangedSignal("Text")):Connect(function()
                -- Line: 285
                -- upvalues: AudioSpeechToText (val), u14 (val), a1 (val)
                local Text = AudioSpeechToText.Text

                if Text and Text ~= "" then
                    if u14 then
                        AudioSpeechToText.Text = ""
                    end

                    a1.onTranscription(Text)
                end
            end)

            if FFlagDictationTranscriptionFinished and a1.onTranscriptionFinished then
                local v1
                local statusConnection = u50.statusConnection
                local onTranscriptionFinished = a1.onTranscriptionFinished

                if EngineFeatureAudioSpeechToTextTranscriptionFinished then
                    local success_2, err = pcall(function()
                        -- Line: 82
                        -- upvalues: AudioSpeechToText (val), onTranscriptionFinished (val)
                        return AudioSpeechToText.TranscriptionFinished:Connect(function(a1, a2, a3)
                            -- Line: 85
                            -- upvalues: onTranscriptionFinished (upval)
                            -- types: a1: string, a2: string, a3: number
                            onTranscriptionFinished(a1, a3)
                        end)
                    end)
                    v1 = if not success_2 then nil else err
                else
                    v1 = nil
                end

                statusConnection.current = v1
            end

            if a1.onSpeechStarted then
                local onSpeechStarted = a1.onSpeechStarted
                u50.vadConnection.current = (AudioSpeechToText:GetPropertyChangedSignal("VoiceDetected")):Connect(function()
                    -- Line: 304
                    -- upvalues: AudioSpeechToText (val), onSpeechStarted (val)
                    if AudioSpeechToText.VoiceDetected then
                        onSpeechStarted()
                    end
                end)
            end

            u4(AudioDeviceInput)

            return AudioDeviceInput
        end,
        v3
    )
    local v4 = {u50}

    React.useEffect(
        function() -- Line: 317; upvalues: teardownInstances (upval), u50 (val), teardownPending (upval), u8 (val)
            return function()
                -- Line: 318
                -- upvalues: teardownInstances (upval), u50 (upval), teardownPending (upval), u8 (upval)
                teardownInstances(u50)
                teardownPending(u8.current)
            end
        end,
        v4
    )

    return React.useMemo(
        function()
            -- Line: 324
            -- upvalues: u70 (val), finishDictationInput (upval), u50 (val), u58 (val), u64 (val)
            -- upvalues: teardownPending (upval), u8 (val), u3 (val), u12 (val)
            return {
                start = u70,
                finishInput = function() -- Line: 327; upvalues: finishDictationInput (upval), u50 (upval)
                    return finishDictationInput(u50.audioSTT.current)
                end,
                stop = u58,
                drain = u64,
                discardPending = function() -- Line: 332; upvalues: teardownPending (upval), u8 (upval)
                    teardownPending(u8.current)
                end,
                audioDeviceInput = u3,
                audioDeviceInputRef = u12,
            }
        end,
        {u70, u58, u64, u3, u50}
    )
end