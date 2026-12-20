-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Hooks.useVideoPlayback
-- Decompile time: 6.47 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local useCallback = React.useCallback
local useEffect = React.useEffect
local useRef = React.useRef
local useState = React.useState
local useToggleState = require(MomentsCommon.Hooks.useToggleState)
local Signal = require(MomentsCommon.Utils.Signal)

require(MomentsCommon.Types)

local u27 = {autoplay = false, looping = false}
u27.playbackRegion = NumberRange.new(0, (1 / 0))

return function(a1, a2, a3)
    -- Line: 41
    -- upvalues: Cryo (val), u27 (val), useRef (val), useToggleState (val), useState (val), Signal (val)
    -- upvalues: useCallback (val), useEffect (val)
    -- types: a1: boolean, a2: userdata, a3: table?
    local u12 = Cryo.Dictionary.union(
        u27,
        a3 or {}
    )
    local u15 = useRef(nil)
    local u18 = useToggleState(false)
    local u21 = useToggleState(u12.autoplay)
    local u24 = useToggleState(false)
    local u27_2, u28 = useState(0)
    local u31, u32 = useState(0)
    local v1, u36 = useState(0)
    local v2, u40 = useState(0)
    local u45 = useRef(Signal.new())
    local u50 = useRef(Signal.new())
    local v3 = {u27_2, u12.playbackRegion}
    local v4 = useCallback(
        function(a1) -- Line: 64; upvalues: u15 (val), u12 (val), u27_2 (val); types: a1: number
            local current = u15.current

            if current then
                current.TimePosition = math.clamp(a1 + u12.playbackRegion.Min, 0, u27_2)
            end
        end,
        v3
    )
    local v5 = {u12.playbackRegion, u24.enabled}
    local u62 = useCallback(
        function() -- Line: 72; upvalues: u15 (val), u50 (val), u12 (val), u24 (val), u36 (val), u28 (val)
            local current = u15.current

            if current then
                u50.current:fire()

                local v1 = u12.playbackRegion.Max - u12.playbackRegion.Min
                current.Volume = if not u24.enabled then 0.2 else 0

                u36((math.min(v1, current.TimeLength)))
                u28(current.TimeLength)
            end
        end,
        v5
    )
    local v6 = {a1, u12.playbackRegion}
    local u69 = useCallback(
        function() -- Line: 83; upvalues: a1 (val), u15 (val), u40 (val), u12 (val), u32 (val)
            if not a1 then
                return
            end

            local current = u15.current

            if current then
                u40(current.TimePosition - u12.playbackRegion.Min)
                u32(current.TimePosition)
            end
        end,
        v6
    )
    local v7 = {u12.playbackRegion}
    local u74 = useCallback(
        function() -- Line: 95; upvalues: u15 (val), u12 (val), u45 (val)
            if not u15.current then
                return
            end

            u15.current.TimePosition = u12.playbackRegion.Min
            u45.current:fire()
        end,
        v7
    )
    local v8 = {u18.enabled, a2}

    useEffect(
        function() -- Line: 106; upvalues: u15 (val), a2 (val)
            local current = u15.current

            if not current then
                return
            end

            if a2 then
                current.VideoContent = a2
            end
        end,
        v8
    )

    v8 = {u18.enabled, u69, u62, u74}
    useEffect(
        function() -- Line: 117; upvalues: u15 (val), u62 (val), u69 (val), u74 (val)
            local current = u15.current

            if not current then
                return
            end

            local u6 = current.Loaded:Connect(u62)
            local u16 = game:GetService("RunService").RenderStepped:Connect(u69)
            local u21 = current.DidLoop:Connect(u74)

            return function() -- Line: 127; upvalues: u6 (val), u16 (val), u21 (val)
                u6:Disconnect()
                u16:Disconnect()
                u21:Disconnect()
            end
        end,
        v8
    )

    v8 = {u18.enabled, u12.looping}
    useEffect(
        function() -- Line: 134; upvalues: u15 (val), u12 (val)
            local current = u15.current

            if current then
                current.Looped = u12.looping
            end
        end,
        v8
    )

    v8 = {u18.enabled, u21.enabled}
    useEffect(
        function() -- Line: 141; upvalues: u15 (val), u21 (val)
            local current = u15.current

            if current then
                current.Playing = u21.enabled
            end
        end,
        v8
    )

    v8 = {u18.enabled, u24.enabled}
    useEffect(
        function() -- Line: 148; upvalues: u15 (val), u24 (val)
            local current = u15.current

            if current then
                current.Volume = if not u24.enabled then 0.2 else 0
            end
        end,
        v8
    )

    v8 = {u31, u12.playbackRegion, u12.looping, u21.disable}
    useEffect(
        function() -- Line: 155; upvalues: u15 (val), u31 (ref), u12 (val), u21 (val), u45 (val)
            local current = u15.current

            if not current then
                return
            end

            local v1 = u31

            if u12.playbackRegion.Max + 0.001 <= v1 then
                if not u21.enabled then
                    u31 = u12.playbackRegion.Max
                elseif not u12.looping then
                    u21.disable()
                else
                    current.TimePosition = u12.playbackRegion.Min
                    u45.current:fire()
                end
            end

            if u31 < u12.playbackRegion.Min - 0.001 then
                current.TimePosition = u12.playbackRegion.Min
            end
        end,
        v8
    )

    v8 = {u12.playbackRegion}
    useEffect(
        function() -- Line: 182; upvalues: u15 (val), u12 (val), u36 (val)
            local current = u15.current

            if current then
                u36((math.min(u12.playbackRegion.Max - u12.playbackRegion.Min, current.TimeLength)))
            end
        end,
        v8
    )

    v8 = {u18.toggle}
    v6 = useCallback(
        function(a1) -- Line: 190; upvalues: u18 (val), u15 (val); types: a1: userdata
            u18.toggle()

            u15.current = a1
        end,
        v8
    )

    return {
        timeline = {
            duration = v1,
            elapsed = v2,
            seek = v4,
            timeLength = u27_2,
            timePosition = u31,
        },
        playback = {
            isPlaying = u21.enabled,
            pause = u21.disable,
            play = u21.enable,
            toggle = u21.toggle,
        },
        volume = {
            isMuted = u24.enabled,
            mute = u24.enable,
            unmute = u24.disable,
            toggle = u24.toggle,
        },
        onVideoDidLoopSignalRef = u45,
        onVideoLoadedSignalRef = u50,
        ref = u15,
        updateRef = v6,
    }
end