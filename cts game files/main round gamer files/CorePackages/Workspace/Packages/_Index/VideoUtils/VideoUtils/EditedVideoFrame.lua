-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.EditedVideoFrame
-- Decompile time: 3.33 ms

local Parent = (script:FindFirstAncestor("VideoUtils")).Parent
local React = require(Parent.React)
local VideoFrameWrapper = require(script.Parent.VideoFrameWrapper)
local createVideoEditPlayback = require(script.Parent.createVideoEditPlayback)

require(script.Parent.getVideoEdits)

return function(a1) -- Line: 19; upvalues: React (val), createVideoEditPlayback (val), VideoFrameWrapper (val)
    local v1 = React.useRef(nil)
    local u6 = a1.videoFrameRef or v1
    local u10 = React.useRef(nil)
    local u14 = React.useRef(nil)
    u14.current = {onEnded = a1.onEnded, onLooped = a1.onLooped}
    local u20 = a1.volume == 0
    local useLayoutEffect = React.useLayoutEffect
    local v2 = {u6, a1.video, a1.isPlaying, a1.edits, a1.looped}

    useLayoutEffect(
        function() -- Line: 27; upvalues: u6 (val), a1 (val), createVideoEditPlayback (upval), u14 (val), u10 (val)
            local current = u6.current

            if current ~= nil and a1.isPlaying then
                local u17 = createVideoEditPlayback(
                    current,
                    a1.edits,
                    a1.looped == true,
                    function() -- Line: 32; upvalues: u14 (upval)
                        return u14.current
                    end
                )
                u10.current = u17

                return function() -- Line: 36; upvalues: u17 (val), u10 (upval)
                    u17.destroy()

                    u10.current = nil
                end
            end

            return nil
        end,
        v2
    )

    local useLayoutEffect_2 = React.useLayoutEffect
    v2 = {u20, a1.video, a1.isPlaying, a1.edits, a1.looped}

    useLayoutEffect_2(
        function() -- Line: 42; upvalues: u10 (val), u20 (val)
            if u10.current then
                u10.current.setMuted(u20)
            end
        end,
        v2
    )

    local createElement = React.createElement
    v2 = {
        startPaused = true,
        videoFrameRef = u6,
        video = a1.video,
        isPlaying = a1.isPlaying,
    }
    local v3 = false

    if a1.looped == true then
        v3 = a1.edits.trim == nil
    end

    v2.looped = v3
    v2.volume = if not a1.edits.music then a1.volume else 0
    v2.onLoaded = a1.onLoaded
    v2.cornerRadius = a1.cornerRadius
    v2.zIndex = a1.zIndex

    return createElement(VideoFrameWrapper, v2)
end