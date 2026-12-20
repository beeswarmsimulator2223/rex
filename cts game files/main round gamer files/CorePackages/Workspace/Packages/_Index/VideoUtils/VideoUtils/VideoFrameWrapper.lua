-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.VideoFrameWrapper
-- Decompile time: 2.13 ms

local Parent = script:FindFirstAncestor("VideoUtils").Parent
local React = require(Parent.React)
local FFlagLuaAppVideoPlayerTrimAndMusic = (require(Parent.SharedFlags)).FFlagLuaAppVideoPlayerTrimAndMusic

return function(a1) -- Line: 24; upvalues: React (val), FFlagLuaAppVideoPlayerTrimAndMusic (val); types: a1: table
    local useEffect = React.useEffect
    local v1 = {a1.videoFrameRef}

    useEffect(
        function() -- Line: 25; upvalues: a1 (val)
            local current = if not a1.videoFrameRef then nil else a1.videoFrameRef.current
            return function() -- Line: 28; upvalues: current (val)
                if current then
                    current.Video = ""
                end
            end
        end,
        v1
    )

    local createElement = React.createElement
    v1 = {Size = UDim2.fromScale(1, 1)}
    v1.Video = if not a1.isPlaying then "" else a1.video
    v1.Playing = if not FFlagLuaAppVideoPlayerTrimAndMusic then
        a1.isPlaying
    else
        if not a1.startPaused then a1.isPlaying else false
    v1.Looped = a1.looped
    v1.Volume = a1.volume
    v1.BackgroundTransparency = 1
    v1.BorderSizePixel = 0
    v1.ZIndex = a1.zIndex or 1
    v1.ref = a1.videoFrameRef
    v1[React.Event.Loaded] = a1.onLoaded
    v1[React.Event.DidLoop] = a1.onLooped
    v1[React.Event.Ended] = a1.onEnded

    return createElement(
        "VideoFrame",
        v1,
        {
            Corner = if not a1.cornerRadius then
                nil
            else
                React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0, a1.cornerRadius)}
                ),
        }
    )
end