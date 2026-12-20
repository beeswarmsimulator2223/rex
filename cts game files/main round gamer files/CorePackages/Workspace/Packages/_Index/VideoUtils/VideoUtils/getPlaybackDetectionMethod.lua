-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.getPlaybackDetectionMethod
-- Decompile time: 1.31 ms

local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local Responsive = require(Parent.Responsive)
local VideoPlaybackDetectionMethod = require(VideoUtils.VideoPlaybackDetectionMethod)

return function(a1, a2)
    -- Line: 10
    -- upvalues: VideoPlaybackDetectionMethod (val), Responsive (val)
    -- types: a1: string?, a2: boolean?
    if a2 then
        return VideoPlaybackDetectionMethod.Hover
    end

    if a1 == Responsive.Input.Touch then
        return VideoPlaybackDetectionMethod.Viewport
    end

    if a1 == Responsive.Input.Directional then
        return VideoPlaybackDetectionMethod.Selection
    end

    return nil
end