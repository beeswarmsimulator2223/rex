-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaPlayback.MediaPlayback.Stores.getAudioPlaybackStore.createAudioStore
-- Decompile time: 5.42 ms

local MediaPlayback = script:FindFirstAncestor("MediaPlayback")
local Signals = require(MediaPlayback.Parent.Signals)
local SignalsExperimental = require(MediaPlayback.Parent.SignalsExperimental)
local enableAudioPlaybackInApp = require(MediaPlayback.Common.enableAudioPlaybackInApp)
local createAudioSystem = require(MediaPlayback.Stores.getAudioPlaybackStore.createAudioSystem)
local createVolumeStore = require(MediaPlayback.Stores.getAudioPlaybackStore.createVolumeStore)

require(MediaPlayback.Stores.getAudioPlaybackStore.types)

local createSignal = Signals.createSignal
local createEffect = Signals.createEffect
local onDisposed = SignalsExperimental.onDisposed
local u35 = {}

function u35.spawn(a1) -- Line: 23
    return task.spawn(a1)
end

function u35.wait(a1) -- Line: 26
    return task.wait(a1)
end

return function(a1, a2, a3)
    -- Line: 31
    -- upvalues: u35 (val), createSignal (val), createVolumeStore (val), enableAudioPlaybackInApp (val)
    -- upvalues: createAudioSystem (val), createEffect (val), onDisposed (val)
    -- types: a2: boolean?, a3: table?
    local u4 = a3

    if not u4 then
        u4 = u35
    end

    local v1, u8 = createSignal(0)
    local v2, u12 = createSignal(0)
    local u15, u16 = createSignal(false)
    local v3, u20 = createSignal(false)
    local v4, u24 = createSignal(false)
    local v5, u28 = createSignal(false)
    local u29 = {}
    local u31 = createVolumeStore()

    enableAudioPlaybackInApp()

    local u39 = createAudioSystem(a1, a2)
    local audioPlayer = u39.audioPlayer

    ;(audioPlayer:GetPropertyChangedSignal("TimeLength")):Connect(function()
        -- Line: 76
        -- upvalues: u8 (val), audioPlayer (val)
        u8(audioPlayer.TimeLength)
    end)

    u8(audioPlayer.TimeLength)

    ;(audioPlayer:GetPropertyChangedSignal("IsReady")):Connect(function()
        -- Line: 81
        -- upvalues: u28 (val), audioPlayer (val)
        u28(audioPlayer.IsReady)
    end)

    u28(audioPlayer.IsReady)

    table.insert(
        u29,
        (createEffect(function(a1)
            -- Line: 88
            -- upvalues: u15 (val), audioPlayer (val), u4 (val), u20 (val), u16 (val), u12 (val), onDisposed (upval)
            if u15(a1) then
                if not audioPlayer.IsPlaying then
                    audioPlayer:Play()
                end

                local u10 = true
                u4.spawn(function()
                    -- Line: 98
                    -- upvalues: u10 (ref), audioPlayer (upval), u20 (upval), u16 (upval), u12 (upval), u4 (upval)
                    while u10 do
                        if not audioPlayer.IsPlaying then
                            u20(true)
                            u16(false)

                            audioPlayer.PlaybackSpeed = 0
                            audioPlayer.TimePosition = 0

                            u12(0)

                            return
                        end

                        u12(audioPlayer.TimePosition)
                        u4.wait(0.0625)
                    end
                end)

                onDisposed(
                    a1,
                    function() -- Line: 111; upvalues: u10 (ref)
                        u10 = false
                    end
                )
            end
        end))
    )

    table.insert(
        u29,
        (createEffect(function(a1) -- Line: 120; upvalues: audioPlayer (val), u31 (val)
            audioPlayer.Volume = u31.getVolume(a1)
        end))
    )

    return {
        assetId = a1,
        usePreview = a2,
        getDuration = v1,
        getElapsed = v2,
        getIsPlaying = u15,
        getIsElapsed = v3,
        getIsDestroyed = v4,
        getIsLoaded = v5,
        destroy = function() -- Line: 125; upvalues: u39 (val), u29 (val), u24 (val)
            u39.destroy()

            for i, j in u29 do
                j()
            end

            u24(true)
        end,
        play = function() -- Line: 53; upvalues: u16 (val), u20 (val), audioPlayer (val)
            u16(true)
            u20(false)

            audioPlayer.PlaybackSpeed = 1
        end,
        pause = function() -- Line: 59; upvalues: u16 (val), audioPlayer (val)
            u16(false)

            audioPlayer.PlaybackSpeed = 0
        end,
        stop = function() -- Line: 64; upvalues: u16 (val), audioPlayer (val), u12 (val)
            u16(false)

            audioPlayer.PlaybackSpeed = 0
            audioPlayer.TimePosition = 0

            u12(0)
        end,
        seek = function(a1) -- Line: 70; upvalues: audioPlayer (val), u12 (val); types: a1: number
            local v1 = math.clamp(a1, 0, audioPlayer.TimeLength)
            audioPlayer.TimePosition = v1

            u12(v1)
        end,
        getIsMuted = u31.getIsMuted,
        getVolume = u31.getVolume,
        mute = u31.mute,
        setVolume = u31.setVolume,
        unmute = u31.unmute,
    }
end