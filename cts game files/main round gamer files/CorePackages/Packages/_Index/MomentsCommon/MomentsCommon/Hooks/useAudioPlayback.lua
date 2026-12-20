-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Hooks.useAudioPlayback
-- Decompile time: 7.76 ms

local MomentsCommon = script:FindFirstAncestor("MomentsCommon")
local Parent = MomentsCommon.Parent
local Players = game:GetService("Players")
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local useCallback = React.useCallback
local useEffect = React.useEffect
local useMemo = React.useMemo
local useRef = React.useRef
local useState = React.useState
local useToggleState = require(MomentsCommon.Hooks.useToggleState)

require(MomentsCommon.Types)

local LocalPlayer = Players.LocalPlayer

local function assetIdAsContent(a1) -- Line: 22; types: a1: number?
    if not a1 then
        return nil
    end

    return (("rbxassetid://%*"):format(a1))
end

local u31 = {autoplay = false, looping = false}
u31.playbackRegion = NumberRange.new(0, (1 / 0))

return function(a1, a2, a3)
    -- Line: 46
    -- upvalues: Cryo (val), u31 (val), useRef (val), useToggleState (val), useState (val), useCallback (val)
    -- upvalues: useMemo (val), useEffect (val), LocalPlayer (val)
    -- types: a1: boolean, a2: number?, a3: table?
    local u12 = Cryo.Dictionary.union(
        u31,
        a3 or {}
    )
    local u15 = useRef(nil)
    local u18 = useToggleState(u12.autoplay)
    local u21 = useToggleState(false)
    local u24, u25 = useState(0)
    local v1, u29 = useState(0)
    local v2, u33 = useState(0)
    local v3, u37 = useState(0)
    local v4 = {u24, u12.playbackRegion}
    local v5 = useCallback(
        function(a1) -- Line: 64; upvalues: u15 (val), u12 (val), u24 (val); types: a1: number
            local current = u15.current

            if current then
                current.TimePosition = math.clamp(a1 + u12.playbackRegion.Min, 0, u24)
            end
        end,
        v4
    )
    local v6 = {a1, a2, u12.playbackRegion}
    local u52 = useCallback(
        function() -- Line: 72; upvalues: a1 (val), u15 (val), u37 (val), u12 (val), u29 (val)
            if not a1 then
                return
            end

            local current = u15.current

            if current then
                u37(current.TimePosition - u12.playbackRegion.Min)
                u29(current.TimePosition)
            end
        end,
        v6
    )
    local v7 = {a2}
    a2 = useMemo(
        function() -- Line: 87; upvalues: a2 (ref)
            local v1 = a2

            if not v1 then
                return nil
            end

            return (("rbxassetid://%*"):format(v1))
        end,
        v7
    )
    v7 = {a2}

    useEffect(
        function() -- Line: 91; upvalues: a2 (ref), u12 (val), u25 (val), u15 (val), LocalPlayer (upval)
            if not a2 then
                return
            end

            local Folder = Instance.new("Folder")
            Folder.Name = ("AudioPlayback_%*"):format(a2)
            local AudioPlayer = Instance.new("AudioPlayer")
            AudioPlayer.Asset = a2
            AudioPlayer.PlaybackRegion = u12.playbackRegion
            AudioPlayer.Looping = u12.looping or false
            AudioPlayer.Parent = Folder
            AudioPlayer.Volume = 0.2

            ;(AudioPlayer:GetPropertyChangedSignal("TimeLength")):Connect(function()
                -- Line: 106
                -- upvalues: u25 (upval), AudioPlayer (val)
                u25(AudioPlayer.TimeLength)
            end)

            u25(AudioPlayer.TimeLength)

            local AudioDeviceOutput = Instance.new("AudioDeviceOutput")
            AudioDeviceOutput.Parent = Folder
            local Wire = Instance.new("Wire")
            Wire.SourceInstance = AudioPlayer
            Wire.TargetInstance = AudioDeviceOutput
            Wire.Parent = Folder
            u15.current = AudioPlayer

            task.spawn(function() -- Line: 123; upvalues: Folder (val), LocalPlayer (upval)
                Folder.Parent = LocalPlayer:WaitForChild("PlayerGui")
            end)

            return function() -- Line: 127; upvalues: Folder (val)
                Folder:Destroy()
            end
        end,
        v7
    )

    v7 = {u12.playbackRegion}
    useEffect(
        function() -- Line: 132; upvalues: u15 (val), u12 (val)
            local current = u15.current

            if current then
                current.PlaybackRegion = u12.playbackRegion
                current.TimePosition = 0
            end
        end,
        v7
    )

    v7 = {u24, u12.playbackRegion}
    useEffect(
        function() -- Line: 140; upvalues: u12 (val), u33 (val), u24 (val)
            u33((math.min(u12.playbackRegion.Max - u12.playbackRegion.Min, u24)))
        end,
        v7
    )

    v7 = {a2, u18.enabled}
    useEffect(
        function() -- Line: 145; upvalues: u15 (val), u18 (val)
            local current = u15.current

            if current then
                if not u18.enabled then
                    current.PlaybackSpeed = 0

                    if current.IsPlaying then
                        current:Stop()
                    end
                else
                    current.PlaybackSpeed = 1

                    if not current.IsPlaying then
                        current:Play()
                    end
                end
            end
        end,
        v7
    )

    v7 = {u21.enabled, u18.enabled}
    useEffect(
        function() -- Line: 163; upvalues: u15 (val), u21 (val), u18 (val)
            local current = u15.current

            if not current then
                return
            end

            if not u21.enabled and u18.enabled then
                current.Volume = 0.2
                return
            end

            current.Volume = 0
        end,
        v7
    )

    local u90 = useCallback(
        function() -- Line: 180; upvalues: u18 (val)
            u18.disable()
        end,
        {}
    )
    local v8 = {u52, u90}

    useEffect(
        function() -- Line: 184; upvalues: u15 (val), u52 (val), u90 (val)
            local u0 = {}

            if u15.current then
                table.insert(u0, (game:GetService("RunService").RenderStepped:Connect(u52)))
                table.insert(u0, (u15.current.Ended:Connect(u90)))
            end

            return function() -- Line: 192; upvalues: u0 (val)
                for i, j in u0 do
                    j:Disconnect()
                end
            end
        end,
        v8
    )

    return {
        timeline = {
            duration = v2,
            elapsed = v3,
            seek = v5,
            timeLength = u24,
            timePosition = v1,
        },
        playback = {
            isPlaying = u18.enabled,
            pause = u18.disable,
            play = u18.enable,
            toggle = u18.toggle,
        },
        volume = {
            isMuted = u21.enabled,
            mute = u21.enable,
            unmute = u21.disable,
            toggle = u21.toggle,
        },
        ref = u15,
    }
end