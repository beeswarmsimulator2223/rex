-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryAudioPlayer.useLibraryAudioPlayerViewModel
-- Decompile time: 9.79 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local MediaPlayback = require(Parent.MediaPlayback)
local Navigation = require(Parent.Navigation)
local React = require(Parent.React)
local RoactNavigation = require(Parent.RoactNavigation)
local SignalsReact = require(Parent.SignalsReact)

require(script.Parent.LibraryAudioPlayerView)

local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)
local FFlagBuildExperienceLibraryAudioScrub = require(BuildExperience.Flags.FFlagBuildExperienceLibraryAudioScrub)
local useLibraryAudioScrub = require(script.Parent.useLibraryAudioScrub)

return function(a1)
    -- Line: 23
    -- upvalues: MediaPlayback (val), Navigation (val), React (val), RoactNavigation (val), SignalsReact (val)
    -- upvalues: sendBuildExperienceEvent (val), FFlagBuildExperienceLibraryAudioScrub (val), useLibraryAudioScrub (val)
    -- types: a1: table
    local u3 = a1.isActive ~= false
    local u9 = MediaPlayback.useAudioStore(a1.soundId, false)
    local u12 = Navigation.useNavigation()
    local useState = React.useState
    local v1 = true

    if u12 ~= nil then
        v1 = u12.isFocused()
    end

    local u20, u21 = useState(v1)
    local v2 = {u12 or false}

    React.useEffect(
        function() -- Line: 28; upvalues: u21 (val), u12 (val), RoactNavigation (upval)
            local v1 = u21
            local v2 = true

            if u12 ~= nil then
                v2 = u12.isFocused()
            end

            v1(v2)

            if u12 == nil then
                return nil
            end

            local u17 = u12.addListener(
                RoactNavigation.Events.WillFocus,
                function() -- Line: 33; upvalues: u21 (upval)
                    u21(true)
                end
            )
            local u24 = u12.addListener(
                RoactNavigation.Events.WillBlur,
                function() -- Line: 36; upvalues: u21 (upval)
                    u21(false)
                end
            )

            return function() -- Line: 39; upvalues: u17 (val), u24 (val)
                u17.remove()
                u24.remove()
            end
        end,
        v2
    )

    local u33 = SignalsReact.useSignalState(u9.getIsPlaying)
    local u37 = SignalsReact.useSignalState(u9.getIsLoaded)
    local u41 = SignalsReact.useSignalState(u9.getDuration)
    local v3 = SignalsReact.useSignalBinding(u9.getElapsed)
    local v4, u50 = React.useState(false)
    local v5 = {u9, u37}

    React.useEffect(
        function() -- Line: 50; upvalues: u50 (val), u37 (val), sendBuildExperienceEvent (upval)
            u50(false)

            if u37 then
                return nil
            end

            local u8 = task.delay(
                15,
                function() -- Line: 55; upvalues: u50 (upval), sendBuildExperienceEvent (upval)
                    u50(true)

                    sendBuildExperienceEvent(
                        "LIBRARY_FETCH_FAILED",
                        {universeId = game.GameId, placeId = game.PlaceId},
                        {surface = "Detail", kind = "Sound", reason = "audio_load_timeout"}
                    )
                end
            )

            return function() -- Line: 63; upvalues: u8 (val)
                task.cancel(u8)
            end
        end,
        v5
    )

    v5 = {u9, u37, u33, u20, u3}
    local v6 = React.useCallback(
        function()
            -- Line: 68
            -- upvalues: u37 (val), u20 (val), u3 (val), u33 (val), u9 (val), MediaPlayback (upval)
            -- upvalues: sendBuildExperienceEvent (upval)
            if u37 and u20 and u3 then
                if not u33 then
                    MediaPlayback.getAudioPlaybackStore(false).pauseAll()
                    u9.play()
                else
                    u9.pause()
                end

                sendBuildExperienceEvent(
                    "LIBRARY_ASSET_CLICK",
                    {universeId = game.GameId, placeId = game.PlaceId},
                    {
                        surface = "Detail",
                        kind = "Sound",
                        action = if not u33 then "play" else "pause",
                    }
                )
            end
        end,
        v5
    )
    local u73 = React.useRef(false)
    local v7 = {u9, u37, u3, u20, u33}
    v5 = React.useCallback(
        function() -- Line: 86; upvalues: u73 (val), u37 (val), u3 (val), u20 (val), u33 (val), u9 (val)
            u73.current = u37 and u3 and u20 and u33
            u9.pause()
        end,
        v7
    )
    local v8 = {u9, u41, u37, u3, u20}
    local v9 = React.useCallback(
        function(a1) -- Line: 90; upvalues: u37 (val), u3 (val), u20 (val), u9 (val), u41 (val); types: a1: number
            if u37 and u3 and u20 then
                u9.seek((math.clamp(a1, 0, 1)) * u41)
            end
        end,
        v8
    )
    local v10 = {u9, u3, u20}
    v7 = React.useCallback(
        function() -- Line: 95; upvalues: u73 (val), u3 (val), u20 (val), u9 (val)
            if u73.current and u3 and u20 then
                u9.play()
            end

            u73.current = false
        end,
        v10
    )
    v8 = if not FFlagBuildExperienceLibraryAudioScrub then
        nil
    else
        useLibraryAudioScrub({audioStore = u9, elapsed = v3, duration = u41, canSeek = u37 and u3 and u20})
    local v11 = {u9, u20, u3}

    React.useEffect(
        function() -- Line: 111; upvalues: u20 (val), u9 (val), u3 (val)
            if not u20 then
                u9.stop()
                return
            end

            if not u3 then
                u9.pause()
            end
        end,
        v11
    )

    v11 = {u9}
    React.useEffect(
        function() -- Line: 119; upvalues: u9 (val)
            return function() -- Line: 120; upvalues: u9 (upval)
                u9.stop()
            end
        end,
        v11
    )

    return {
        isCompact = a1.isCompact,
        title = a1.title,
        artist = a1.soundLabel or "",
        isPlaying = u33,
        elapsed = if v8 == nil then v3 else v8.elapsed,
        progress = if v8 == nil then nil else v8.progress,
        duration = u41,
        onTogglePlayback = v6,
        onSeek = if v8 == nil then v9 else v8.onScrub,
        onSeekStarted = if v8 == nil then v5 else v8.onScrubStarted,
        onSeekEnded = if v8 == nil then v7 else v8.onScrubEnded,
        scrubWithPointer = if v8 == nil then nil else true,
        unavailableText = a1.unavailableText,
        status = if not u37 then if not v4 then "Loading" else "Failed" else "Ready",
    }
end