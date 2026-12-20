-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoPlayer.VideoPlayer.VideoPlayerWrapper
-- Decompile time: 2.33 ms

local VideoPlayer = script:FindFirstAncestor("VideoPlayer")
local Parent = VideoPlayer.Parent
local React = require(Parent.React)
local ArgCheck = require(Parent.ArgCheck)
local FFlagLuaAppInterstitialAdVideoUsage = require(VideoPlayer.Flags.FFlagLuaAppInterstitialAdVideoUsage)

return function(a1)
    -- Line: 20
    -- upvalues: React (val), ArgCheck (val), FFlagLuaAppInterstitialAdVideoUsage (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.video}
    local v2 = useMemo(
        function() -- Line: 21; upvalues: a1 (val)
            return Content.fromUri(a1.video)
        end,
        v1
    )
    local useCallback = React.useCallback
    local v3 = {a1.onVideoLooped}
    local v4 = useCallback(
        function() -- Line: 25; upvalues: a1 (val)
            if a1.onVideoLooped then
                a1.onVideoLooped()
            end
        end,
        v3
    )
    local useCallback_2 = React.useCallback
    local v5 = {a1.onVideoEnded}
    v1 = useCallback_2(
        function() -- Line: 31; upvalues: a1 (val)
            if a1.onVideoEnded then
                a1.onVideoEnded()
            end
        end,
        v5
    )
    local useEffect = React.useEffect
    local v6 = {a1.videoPlayerRef, a1.videoDisplayRef}

    useEffect(
        function() -- Line: 37; upvalues: a1 (val), ArgCheck (upval)
            local current = a1.videoPlayerRef.current
            local current_2 = a1.videoDisplayRef.current
            local assert = ArgCheck.assert
            local v1 = false

            if current ~= nil then
                v1 = current_2 ~= nil
            end

            assert(v1, "VideoPlayerWrapper expects videoPlayer and videoDisplay refs to be set before wiring")

            local Wire = Instance.new("Wire")
            Wire.SourceInstance = current
            Wire.TargetInstance = current_2
            Wire.Parent = current
            local AudioDeviceOutput = Instance.new("AudioDeviceOutput")
            AudioDeviceOutput.Name = "VideoAudioOutput"
            AudioDeviceOutput.Parent = current
            local Wire_2 = Instance.new("Wire")
            Wire_2.SourceInstance = current
            Wire_2.TargetInstance = AudioDeviceOutput
            Wire_2.Parent = current

            return function() -- Line: 58; upvalues: Wire_2 (val), AudioDeviceOutput (val), Wire (val)
                Wire_2:Destroy()
                AudioDeviceOutput:Destroy()
                Wire:Destroy()
            end
        end,
        v6
    )

    return React.createElement(
        "VideoPlayer",
        {
            Name = "VideoPlayer",
            VideoContent = v2,
            Volume = if not a1.muted then 1 else 0,
            Looping = a1.looped or false,
            InternalVideoUsage = if not FFlagLuaAppInterstitialAdVideoUsage then nil else a1.internalVideoUsage,
            [React.Event.DidLoop] = v4,
            [React.Event.DidEnd] = v1,
            ["ref"] = a1.videoPlayerRef,
        }
    )
end