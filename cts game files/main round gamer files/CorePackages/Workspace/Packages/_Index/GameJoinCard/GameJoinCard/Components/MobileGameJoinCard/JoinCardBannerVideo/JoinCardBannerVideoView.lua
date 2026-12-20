-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.MobileGameJoinCard.JoinCardBannerVideo.JoinCardBannerVideoView
-- Decompile time: 1.15 ms

local Parent = script:FindFirstAncestor("GameJoinCard").Parent
local React = require(Parent.React)
local VideoPlayer = (require(Parent.VideoUtils)).VideoPlayer

return function(a1) -- Line: 21; upvalues: React (val), VideoPlayer (val); types: a1: table
    return React.createElement(
        "Frame",
        {
            [React.Tag] = "data-testid=JoinCardBannerVideoView",
            ["Size"] = a1.Size,
            ["BackgroundTransparency"] = 1,
            ["BorderSizePixel"] = 0,
            ["Visible"] = a1.isVisible,
            ["ZIndex"] = a1.ZIndex,
        },
        {
            VideoPlayer = React.createElement(
                VideoPlayer,
                {
                    muted = true,
                    looped = true,
                    hideCenterPlayButton = true,
                    video = a1.video,
                    shouldStartPlayback = a1.shouldStartPlayback,
                    Size = UDim2.fromScale(1, 1),
                    ScaleType = Enum.ScaleType.Crop,
                    cornerRadius = a1.cornerRadius,
                    disableActivation = a1.onActivated == nil,
                    onVideoPlayerActivated = a1.onActivated,
                    videoAnalyticsContext = a1.videoAnalyticsContext,
                    onVideoLoaded = a1.onVideoLoaded,
                }
            ),
        }
    )
end