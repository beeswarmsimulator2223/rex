-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.VideoHoverPlaybackDetector
-- Decompile time: 1.03 ms

local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local React = require(Parent.React)
local VideoEndReason = (require(VideoUtils.Analytics.Enums)).VideoEndReason

return function(a1) -- Line: 14; upvalues: React (val), VideoEndReason (val); types: a1: table
    local useEffect = React.useEffect
    local v1 = {a1.isHovered, a1.requestVideoPlayback, a1.cancelVideoPlayback}

    useEffect(
        function() -- Line: 16; upvalues: a1 (val), VideoEndReason (upval)
            if a1.isHovered then
                a1.requestVideoPlayback(false)
                return
            end

            a1.cancelVideoPlayback(VideoEndReason.Unhovered)
        end,
        v1
    )

    return nil
end