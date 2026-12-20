-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCreation.MomentsCreation.Hooks.useCreationMusicSync
-- Decompile time: 4.24 ms

local MomentsCreation = script:FindFirstAncestor("MomentsCreation")
local Parent = MomentsCreation.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)

require(Parent.MomentsTypes)
require(MomentsCreation.Types.CreationFlowTypes)

local useAudioPlayback = require(MomentsCreation.Hooks.useAudioPlayback)
local GetFFlagMomentsTTSAudioOverlay = require(MomentsCreation.Flags.GetFFlagMomentsTTSAudioOverlay)
local getTtsDuckScalar = require(MomentsCreation.Audio.getTtsDuckScalar)

return function(a1, a2, a3)
    -- Line: 40
    -- upvalues: React (val), GetFFlagMomentsTTSAudioOverlay (val), Signals (val), getTtsDuckScalar (val)
    -- upvalues: useAudioPlayback (val)
    -- types: a2: number
    local playback = a1.playback
    local u9, u10 = React.useState((playback.getMusic(false)))
    local v1, u17 = React.useState(playback.getIsMuted(false))
    local u23, u24 = React.useState(playback.getIsPlaying(false))
    local useState_3 = React.useState
    local v2 = GetFFlagMomentsTTSAudioOverlay

    if v2 then
        v2 = false

        if a3 ~= nil then
            v2 = a3.getState(false) == "playing"
        end
    end

    local v3, u37 = useState_3(v2)
    local v4 = {playback}

    React.useEffect(
        function()
            -- Line: 56
            -- upvalues: Signals (upval), u10 (val), playback (val), u17 (val), u24 (val)
            -- upvalues: GetFFlagMomentsTTSAudioOverlay (upval), u37 (val), a3 (val)
            return Signals.createEffect(function(a1)
                -- Line: 57
                -- upvalues: u10 (upval), playback (upval), u17 (upval), u24 (upval)
                -- upvalues: GetFFlagMomentsTTSAudioOverlay (upval), u37 (upval), a3 (upval)
                u10(playback.getMusic(a1))
                u17(playback.getIsMuted(a1))
                u24(playback.getIsPlaying(a1))

                if GetFFlagMomentsTTSAudioOverlay then
                    local v1 = u37
                    local v2 = false

                    if a3 ~= nil then
                        v2 = a3.getState(a1) == "playing"
                    end

                    v1(v2)
                end
            end)
        end,
        v4
    )

    local v5 = GetFFlagMomentsTTSAudioOverlay and v3
    local v6 = if not v5 then 1 else getTtsDuckScalar()
    local v7 = {u9, a2}
    v4 = React.useMemo(
        function() -- Line: 72; upvalues: u9 (val), a2 (val)
            if u9 == nil then
                return nil
            end

            return NumberRange.new(u9.startTime, u9.startTime + math.max(0, a2))
        end,
        v7
    )
    local assetId = if u9 == nil then nil else u9.assetId
    local v8 = {
        autoplay = true,
        looping = true,
        playbackRegion = v4 or NumberRange.new(0, (1 / 0)),
        duckScalar = v6,
    }
    local u93 = useAudioPlayback(u9 ~= nil, assetId, v8)
    v8 = {u9, u23}

    React.useEffect(
        function() -- Line: 89; upvalues: u9 (val), u23 (val), u93 (val)
            if u9 == nil then
                return
            end

            if u23 then
                u93.playback.play()
                return
            end

            u93.playback.pause()
        end,
        v8
    )

    v8 = {u9, v1}
    React.useEffect(
        function() -- Line: 105; upvalues: u9 (val), u93 (val)
            if u9 == nil then
                return
            end

            u93.volume.unmute()
        end,
        v8
    )

    return {audio = u93, music = u9, userMuted = v1, isDucking = v5}
end