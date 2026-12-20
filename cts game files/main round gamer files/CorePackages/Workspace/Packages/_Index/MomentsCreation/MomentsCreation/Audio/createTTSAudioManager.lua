-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Audio.createTTSAudioManager
-- Decompile time: 8.90 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local Signals = require(Parent.Signals)

require(MomentsCreation.Types.CreationFlowTypes)

local classifyTTSError = require(MomentsCreation.Audio.classifyTTSError)
local normalizeWaveform = require(MomentsCreation.Audio.normalizeWaveform)
local GetFIntMomentsTTSWaveformSamplesPerSecond = require(MomentsCreation.Flags.GetFIntMomentsTTSWaveformSamplesPerSecond)
local GetFIntMomentsTTSWaveformMinSamples = require(MomentsCreation.Flags.GetFIntMomentsTTSWaveformMinSamples)
local GetFIntMomentsTTSWaveformMaxSamples = require(MomentsCreation.Flags.GetFIntMomentsTTSWaveformMaxSamples)
local audioDuckingFastInts = require(Parent.MomentsCommon).Media.audioDuckingFastInts
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local createSignal = Signals.createSignal

local function defaultCreateTtsInstance(a1)
    -- Line: 54
    -- upvalues: Players (val), audioDuckingFastInts (val)
    -- types: a1: userdata?
    if not game:GetEngineFeature("TextToSpeechPlatformPreview") then
        return nil
    end

    if a1 == nil then
        local LocalPlayer = Players.LocalPlayer

        if LocalPlayer == nil or (LocalPlayer:FindFirstChildOfClass("PlayerGui")) == nil then
            return nil
        end
    end

    local Folder = Instance.new("Folder")
    Folder.Name = "TTSSharedGraph"
    local AudioTextToSpeech = Instance.new("AudioTextToSpeech")
    AudioTextToSpeech.Volume = audioDuckingFastInts.getTtsVolume()
    AudioTextToSpeech.Parent = Folder
    local AudioDeviceOutput = Instance.new("AudioDeviceOutput")
    AudioDeviceOutput.Parent = Folder
    local Wire = Instance.new("Wire")
    Wire.SourceInstance = AudioTextToSpeech
    Wire.TargetInstance = AudioDeviceOutput
    Wire.Parent = Folder
    Folder.Parent = a1

    return AudioTextToSpeech
end

return function(a1, a2)
    -- Line: 94
    -- upvalues: defaultCreateTtsInstance (val), createSignal (val), RunService (val), classifyTTSError (val)
    -- upvalues: GetFIntMomentsTTSWaveformSamplesPerSecond (val), GetFIntMomentsTTSWaveformMinSamples (val)
    -- upvalues: GetFIntMomentsTTSWaveformMaxSamples (val), normalizeWaveform (val)
    -- types: a1: function?, a2: userdata?
    local u3 = a1

    if not u3 then
        function u3() -- Line: 99; upvalues: defaultCreateTtsInstance (upval), a2 (val)
            return (defaultCreateTtsInstance(a2))
        end
    end

    local idle, idle_2 = createSignal("idle")
    local v1, u11 = createSignal(nil)
    local u14, u15 = createSignal(0)
    local v2, u19 = createSignal(0)
    local v3, u23 = createSignal(false)
    local u26, u27 = createSignal("")
    local u30, u31 = createSignal(0)
    local v4, u35 = createSignal({})
    local u36 = nil
    local u37 = nil
    local u38 = 0
    local u39 = nil
    local u40 = nil
    local u41 = false

    local function stopTimeTracking() -- Line: 119; upvalues: u39 (ref)
        if u39 then
            u39:Disconnect()

            u39 = nil
        end
    end

    local function startTimeTracking() -- Line: 126; upvalues: u39 (ref), RunService (upval), u36 (ref), u19 (val)
        if u39 then
            u39:Disconnect()

            u39 = nil
        end

        u39 = RunService.RenderStepped:Connect(function() -- Line: 128; upvalues: u36 (upval), u19 (upval)
            if u36 then
                u19(u36.TimePosition)
            end
        end)
    end

    local function ensureGraph()
        -- Line: 135
        -- upvalues: u36 (ref), u3 (val), u37 (ref), u40 (ref), u41 (ref), idle_2 (val), u19 (val), u39 (ref)
        if u36 ~= nil then
            return u36
        end

        local v1 = u3()

        if v1 == nil then
            return nil
        end

        u36 = v1
        u37 = v1.Parent
        u40 = v1.Ended:Connect(function()
            -- Line: 150
            -- upvalues: u41 (upval), idle_2 (upval), u19 (upval), u39 (upval)
            if u41 then
                return
            end

            idle_2("ready")
            u19(0)

            if u39 then
                u39:Disconnect()

                u39 = nil
            end
        end)

        return v1
    end

    local function failGeneration(a1)
        -- Line: 163
        -- upvalues: u27 (val), u31 (val), u23 (val), u15 (val), u35 (val), u11 (val), idle_2 (val)
        u27("")
        u31(0)
        u23(false)
        u15(0)
        u35({})
        u11(a1)
        idle_2("error")
    end

    return {
        getState = idle,
        getErrorReason = v1,
        getTimeLength = u14,
        getTimePosition = v2,
        getIsLoaded = v3,
        getLoadedText = u26,
        getLoadedVoiceId = u30,
        getWaveform = v4,
        generate = function(a1, a2)
            -- Line: 173
            -- upvalues: u41 (ref), u26 (val), u30 (val), idle (val), u36 (ref), u3 (val), u37 (ref), u40 (ref)
            -- upvalues: idle_2 (val), u19 (val), u39 (ref), u11 (val), u38 (ref), u35 (val), u27 (val), u31 (val)
            -- upvalues: failGeneration (val), classifyTTSError (upval)
            -- upvalues: GetFIntMomentsTTSWaveformSamplesPerSecond (upval), GetFIntMomentsTTSWaveformMinSamples (upval)
            -- upvalues: GetFIntMomentsTTSWaveformMaxSamples (upval), u15 (val), u23 (val), normalizeWaveform (upval)
            -- types: a1: string, a2: number
            local u23_2

            if u41 then
                return
            end

            if a1 == u26(false) and a2 == u30(false) and idle(false) ~= "error" then
                return
            end

            if u36 == nil then
                local v1 = u3()

                if v1 ~= nil then
                    u36 = v1
                    u37 = v1.Parent
                    u40 = v1.Ended:Connect(function()
                        -- Line: 150
                        -- upvalues: u41 (upval), idle_2 (upval), u19 (upval), u39 (upval)
                        if u41 then
                            return
                        end

                        idle_2("ready")
                        u19(0)

                        if u39 then
                            u39:Disconnect()

                            u39 = nil
                        end
                    end)
                    u23_2 = v1
                else
                    u23_2 = nil
                end
            else
                u23_2 = u36
            end

            if not u23_2 then
                u11("failure")
                idle_2("error")

                return
            end

            u38 = u38 + 1
            local u33 = u38

            u23_2:Pause()

            if u39 then
                u39:Disconnect()

                u39 = nil
            end

            u11(nil)
            idle_2("loading")
            u19(0)
            u35({})
            u27("")
            u31(0)

            task.spawn(function()
                -- Line: 204
                -- upvalues: u41 (upval), u23_2 (val), a1 (val), a2 (val), u38 (upval), u33 (val)
                -- upvalues: failGeneration (upval), classifyTTSError (upval)
                -- upvalues: GetFIntMomentsTTSWaveformSamplesPerSecond (upval)
                -- upvalues: GetFIntMomentsTTSWaveformMinSamples (upval), GetFIntMomentsTTSWaveformMaxSamples (upval)
                -- upvalues: u27 (upval), u31 (upval), u15 (upval), u23 (upval), u19 (upval), u35 (upval)
                -- upvalues: normalizeWaveform (upval), idle_2 (upval)
                if u41 then
                    return
                end

                u23_2.Text = a1
                u23_2.VoiceId = tostring(a2)
                local success, err = pcall(function() -- Line: 212; upvalues: u23_2 (upval)
                    return u23_2:LoadPlatformAsync()
                end)

                if not u41 and u38 == u33 then
                    if not success then
                        failGeneration(classifyTTSError(err))
                        return
                    end

                    if err ~= Enum.AssetFetchStatus.Success then
                        failGeneration("failure")
                        return
                    end

                    local u32 = math.clamp(math.round(u23_2.TimeLength * (GetFIntMomentsTTSWaveformSamplesPerSecond())), GetFIntMomentsTTSWaveformMinSamples(), (GetFIntMomentsTTSWaveformMaxSamples()))
                    local success_2, err_2 = pcall(function() -- Line: 235; upvalues: u23_2 (upval), u32 (val)
                        return u23_2:GetWaveformAsync(NumberRange.new(0, u23_2.TimeLength), u32)
                    end)

                    if not u41 and u38 == u33 then
                        u27(a1)
                        u31(a2)
                        u15(u23_2.TimeLength)
                        u23(true)
                        u19(0)

                        if success_2 and type(err_2) == "table" then
                            u35(normalizeWaveform(err_2))
                        end

                        idle_2("ready")
                    end
                end
            end)
        end,
        play = function()
            -- Line: 259
            -- upvalues: u41 (ref), u36 (ref), idle_2 (val), u39 (ref), RunService (upval), u19 (val)
            if u41 then
                return
            end

            local v1 = u36

            if v1 and v1.IsLoaded then
                v1:Play()
                idle_2("playing")

                if u39 then
                    u39:Disconnect()

                    u39 = nil
                end

                u39 = RunService.RenderStepped:Connect(function() -- Line: 128; upvalues: u36 (upval), u19 (upval)
                    if u36 then
                        u19(u36.TimePosition)
                    end
                end)
            end
        end,
        pause = function() -- Line: 271; upvalues: u41 (ref), u36 (ref), u39 (ref), idle (val), idle_2 (val)
            if u41 then
                return
            end

            local v1 = u36

            if v1 then
                v1:Pause()

                if u39 then
                    u39:Disconnect()

                    u39 = nil
                end

                if idle(false) == "playing" then
                    idle_2("ready")
                end
            end
        end,
        seek = function(a1) -- Line: 285; upvalues: u41 (ref), u36 (ref), u14 (val), u19 (val); types: a1: number
            if u41 then
                return
            end

            local v1 = u36

            if v1 then
                local v2 = math.clamp(a1, 0, (u14(false)))
                v1.TimePosition = v2

                u19(v2)
            end
        end,
        setVolume = function(a1) -- Line: 297; upvalues: u41 (ref), u36 (ref); types: a1: number
            if u41 then
                return
            end

            local v1 = u36

            if v1 then
                v1.Volume = a1
            end
        end,
        reset = function()
            -- Line: 311
            -- upvalues: u41 (ref), u38 (ref), u36 (ref), u39 (ref), u11 (val), idle_2 (val), u19 (val), u15 (val)
            -- upvalues: u23 (val), u27 (val), u31 (val), u35 (val)
            if u41 then
                return
            end

            u38 = u38 + 1

            if u36 then
                u36:Pause()
            end

            if u39 then
                u39:Disconnect()

                u39 = nil
            end

            u11(nil)
            idle_2("idle")
            u19(0)
            u15(0)
            u23(false)
            u27("")
            u31(0)
            u35({})
        end,
        destroy = function() -- Line: 331; upvalues: u41 (ref), u39 (ref), u40 (ref), u37 (ref), u36 (ref)
            if u41 then
                return
            end

            u41 = true

            if u39 then
                u39:Disconnect()

                u39 = nil
            end

            if u40 then
                u40:Disconnect()

                u40 = nil
            end

            if u37 then
                u37:Destroy()

                u37 = nil
            end

            u36 = nil
        end,
    }
end