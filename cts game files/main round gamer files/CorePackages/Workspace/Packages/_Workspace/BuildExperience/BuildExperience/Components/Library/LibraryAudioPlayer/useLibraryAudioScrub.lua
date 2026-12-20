-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryAudioPlayer.useLibraryAudioScrub
-- Decompile time: 3.01 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
require(Parent.MediaPlayback)

local React = require(Parent.React)

return function(a1) -- Line: 26; upvalues: React (val); types: a1: table
    local audioStore = a1.audioStore
    local elapsed = a1.elapsed
    local duration = a1.duration
    local u7, u8 = React.useBinding(-1)
    local u12 = React.useRef(false)
    u12.current = a1.canSeek
    local u17 = React.useRef(duration)
    u17.current = duration
    local v1 = {elapsed, u7, duration}
    local v2 = React.useMemo(
        function() -- Line: 36; upvalues: React (upval), elapsed (val), u7 (val), duration (val)
            return (React.joinBindings({elapsed = elapsed, scrub = u7})):map(function(a1)
                -- Line: 38
                -- upvalues: duration (upval)
                -- types: a1: table
                if a1.scrub == -1 then
                    return a1.elapsed
                end

                return a1.scrub * duration
            end)
        end,
        v1
    )
    local v3 = {elapsed, u7, duration}
    local u33 = React.useMemo(
        function() -- Line: 42; upvalues: React (upval), elapsed (val), u7 (val), duration (val)
            return (React.joinBindings({elapsed = elapsed, scrub = u7})):map(function(a1)
                -- Line: 44
                -- upvalues: duration (upval)
                -- types: a1: table
                if a1.scrub ~= -1 then
                    return a1.scrub
                end

                if duration > 0 then
                    return (math.clamp(a1.elapsed / duration, 0, 1))
                end

                return 0
            end)
        end,
        v3
    )
    local v4 = {u33}
    v1 = React.useCallback(
        function() -- Line: 52; upvalues: u12 (val), u8 (val), u33 (val)
            if u12.current then
                u8(u33:getValue())
            end
        end,
        v4
    )
    local v5 = {audioStore, u7}
    v3 = React.useCallback(
        function(a1)
            -- Line: 57
            -- upvalues: u7 (val), u8 (val), u12 (val), audioStore (val), u17 (val)
            -- types: a1: number
            local v1 = math.clamp(a1, 0, 1)

            if u7:getValue() ~= -1 then
                u8(v1)
                return
            end

            if u12.current then
                audioStore.seek(v1 * u17.current)
            end
        end,
        v5
    )
    local v6 = {audioStore, u7}
    v4 = React.useCallback(
        function() -- Line: 65; upvalues: u7 (val), u8 (val), u12 (val), audioStore (val), u17 (val)
            local v1 = u7:getValue()
            u8(-1)

            if v1 ~= -1 and u12.current then
                audioStore.seek(v1 * u17.current)
            end
        end,
        v6
    )
    local useEffect = React.useEffect
    local v7 = {a1.canSeek}

    useEffect(
        function() -- Line: 73; upvalues: a1 (val), u8 (val)
            if not a1.canSeek then
                u8(-1)
            end
        end,
        v7
    )

    return {
        elapsed = v2,
        progress = u33,
        onScrubStarted = v1,
        onScrub = v3,
        onScrubEnded = v4,
    }
end