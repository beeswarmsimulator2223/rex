-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaPlayback.MediaPlayback.Stores.getAudioPlaybackStore.createAudioPlaybackStore
-- Decompile time: 11.08 ms

local MediaPlayback = script:FindFirstAncestor("MediaPlayback")
local Cryo = require(MediaPlayback.Parent.Cryo)
local Signals = require(MediaPlayback.Parent.Signals)
local SignalsExperimental = require(MediaPlayback.Parent.SignalsExperimental)
local createConsumerCounterStore = require(MediaPlayback.Stores.getAudioPlaybackStore.createConsumerCounterStore)
local createAudioStore = require(MediaPlayback.Stores.getAudioPlaybackStore.createAudioStore)
local createPlaylistStore = require(MediaPlayback.Stores.getAudioPlaybackStore.createPlaylistStore)
local createVolumeStore = require(MediaPlayback.Stores.getAudioPlaybackStore.createVolumeStore)

require(MediaPlayback.Stores.getAudioPlaybackStore.types)

local getFFlagAudioPreviewLua = require(MediaPlayback.Flags.getFFlagAudioPreviewLua)
local createSignal = Signals.createSignal
local createComputed = Signals.createComputed

local function createEffect(a1, a2)
    -- Line: 17
    -- upvalues: SignalsExperimental (val), Signals (val)
    -- types: a2: function
    SignalsExperimental.onDisposed(a1, Signals.createEffect(a2))
end

local function audioStoreKey(a1, a2) -- Line: 21; upvalues: getFFlagAudioPreviewLua (val); types: a2: boolean?
    if getFFlagAudioPreviewLua() and a2 then
        return (tostring(a1)) .. ":preview"
    end

    return (tostring(a1))
end

return function(a1)
    -- Line: 28
    -- upvalues: createSignal (val), createConsumerCounterStore (val), createVolumeStore (val)
    -- upvalues: createPlaylistStore (val), getFFlagAudioPreviewLua (val), createAudioStore (val), Cryo (val)
    -- upvalues: createComputed (val), SignalsExperimental (val), Signals (val)
    local u3, u4 = createSignal({})
    local u6 = createConsumerCounterStore()
    local u8 = createVolumeStore()
    local u10 = createPlaylistStore()

    local function getOrCreateAudioStore(a1, a2)
        -- Line: 36
        -- upvalues: getFFlagAudioPreviewLua (upval), u3 (val), createAudioStore (upval), u4 (val), Cryo (upval)
        -- upvalues: u6 (val)
        -- types: a2: boolean?
        local u12 = if not getFFlagAudioPreviewLua() or not a2 then
            tostring(a1)
        else
            (tostring(a1)) .. ":preview"
        local u25 = u3(false)[u12]

        if not u25 then
            u25 = createAudioStore(a1, a2)
            u4(function(a1) -- Line: 43; upvalues: Cryo (upval), u12 (val), u25 (ref)
                return Cryo.Dictionary.join(
                    a1,
                    {[u12] = u25}
                )
            end)
        end

        u6.subscribe(u12)

        return u25
    end

    local u14, u15 = createSignal({})
    local u16 = nil
    local u19 = createComputed(function(a1) -- Line: 58; upvalues: u14 (val), u16 (ref)
        local v1 = u14(a1)
        local v2 = v1[#v1]

        if v2 then
            u16 = v2
        end

        return u16
    end)

    local function getNextSong() -- Line: 69; upvalues: u19 (val), u10 (val), getOrCreateAudioStore (val)
        local v1 = u19(false)

        if v1 then
            local v2 = u10.getNext(v1.assetId)

            if v2 then
                return (getOrCreateAudioStore(v2))
            end
        end

        return nil
    end

    local u23 = createComputed(function(a1) -- Line: 81; upvalues: u19 (val), u10 (val)
        local v1 = u19(a1)

        if v1 then
            return u10.getNext(v1.assetId) ~= nil
        end

        return false
    end)
    local v1 = createComputed(function(a1) -- Line: 89; upvalues: u19 (val), u10 (val)
        local v1 = u19(a1)

        if v1 then
            return u10.getPrev(v1.assetId) ~= nil
        end

        return false
    end)

    local function destroyByKey(a1)
        -- Line: 137
        -- upvalues: u3 (val), u6 (val), u4 (val), Cryo (upval)
        -- types: a1: string
        local v1 = u3(false)[a1]

        if v1 then
            if 0 < (u6.unsubscribe(a1)) then
                return
            end

            v1.destroy()

            u4(function(a1_2) -- Line: 149; upvalues: Cryo (upval), a1 (val)
                local join = Cryo.Dictionary.join
                local v1 = {}
                v1[a1] = Cryo.None

                return join(a1_2, v1)
            end)
        end
    end

    SignalsExperimental.onDisposed(
        a1,
        Signals.createEffect(function(a1) -- Line: 169; upvalues: u6 (val), destroyByKey (val)
            for i, j in u6.getConsumerCounts(a1) do
                if j <= 0 then
                    destroyByKey(i)
                end
            end
        end)
    )

    SignalsExperimental.onDisposed(
        a1,
        Signals.createEffect(function(a1) -- Line: 179; upvalues: u3 (val), destroyByKey (val)
            for i, j in u3(a1) do
                if j.getIsDestroyed(a1) then
                    destroyByKey(i)
                end
            end
        end)
    )

    SignalsExperimental.onDisposed(
        a1,
        Signals.createEffect(function(a1) -- Line: 187; upvalues: u3 (val), Cryo (upval), u14 (val), u15 (val)
            local v1, v2
            local v3 = a1

            for i, j in u3(a1) do
                v1 = j.getIsPlaying(v3)
                local u24 = Cryo.List.find(u14(v3), j)
                v2 = u24 ~= nil

                if not v2 then
                    if v1 and not v2 then
                        u15(function(a1) -- Line: 199; upvalues: Cryo (upval), j (val)
                            return Cryo.List.join(
                                a1,
                                {j}
                            )
                        end)
                    end
                elseif not v1 then
                    u15(function(a1) -- Line: 195; upvalues: Cryo (upval), u24 (val)
                        return Cryo.List.removeIndex(a1, u24)
                    end)
                elseif v1 and not v2 then
                    u15(function(a1) -- Line: 199; upvalues: Cryo (upval), j (val)
                        return Cryo.List.join(
                            a1,
                            {j}
                        )
                    end)
                end
            end
        end)
    )

    SignalsExperimental.onDisposed(
        a1,
        Signals.createEffect(function(a1) -- Line: 206; upvalues: u8 (val), u3 (val)
            local v1 = u8.getVolume(a1)

            for i, j in u3(a1) do
                j.setVolume(v1)
            end
        end)
    )

    SignalsExperimental.onDisposed(
        a1,
        Signals.createEffect(function(a1)
            -- Line: 213
            -- upvalues: u19 (val), u23 (val), u10 (val), getOrCreateAudioStore (val)
            local v1 = u19(a1)

            if v1 and v1.getIsElapsed(a1) and u23(a1) then
                local v2
                local v3 = u19(false)

                if not v3 then
                    v2 = nil
                else
                    local v4 = u10.getNext(v3.assetId)
                    v2 = if not v4 then nil else getOrCreateAudioStore(v4)
                end

                if v2 then
                    v2.play()
                end
            end
        end)
    )

    return {
        getAudioStores = u3,
        stopAll = function() -- Line: 97; upvalues: u3 (val)
            for i, j in u3(false) do
                j.stop()
            end
        end,
        pauseAll = function() -- Line: 103; upvalues: u3 (val)
            for i, j in u3(false) do
                j.pause()
            end
        end,
        getLastPlayedAudioStore = u19,
        getOrCreateAudioStore = getOrCreateAudioStore,
        getPlayingAudioStores = u14,
        destroyAudioStore = function(a1, a2)
            -- Line: 157
            -- upvalues: destroyByKey (val), getFFlagAudioPreviewLua (upval)
            -- types: a2: boolean?
            destroyByKey(if not getFFlagAudioPreviewLua() or not a2 then tostring(a1) else (tostring(a1)) .. ":preview")
        end,
        destroy = function() -- Line: 161; upvalues: u3 (val), u4 (val), u15 (val)
            for i, j in u3(false) do
                j.destroy()
            end

            u4({})
            u15({})
        end,
        getGlobalVolume = u8.getVolume,
        setGlobalVolume = u8.setVolume,
        mute = u8.mute,
        unmute = u8.unmute,
        getIsMuted = u8.getIsMuted,
        hasNextSong = u23,
        hasPrevSong = v1,
        playNextSong = function() -- Line: 109; upvalues: u19 (val), u10 (val), getOrCreateAudioStore (val)
            local v1 = u19(false)

            if v1 then
                local v2 = u10.getNext(v1.assetId)

                if v2 then
                    local v3 = getOrCreateAudioStore(v2)
                    v1.stop()
                    v3.play()
                end
            end
        end,
        playPrevSong = function() -- Line: 123; upvalues: u19 (val), u10 (val), getOrCreateAudioStore (val)
            local v1 = u19(false)

            if v1 then
                local v2 = u10.getPrev(v1.assetId)

                if v2 then
                    local v3 = getOrCreateAudioStore(v2)
                    v1.stop()
                    v3.play()
                end
            end
        end,
        setPlaylist = u10.set,
    }
end