-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Components.SplitPaneEducationalTourVideo
-- Decompile time: 3.56 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local React = require(Parent.React)
local AppAppLifecycleObserverService = require(Parent.RoactServiceTags).AppAppLifecycleObserverService
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local VideoUtils = require(Parent.VideoUtils)
local VideoPlayer = VideoUtils.VideoPlayer
local VideoPlaybackCoordinator = VideoUtils.VideoPlaybackCoordinator
local VideoPlaybackDetectionMethod = VideoUtils.VideoPlaybackDetectionMethod
local VideoPlaybackDetector = VideoUtils.VideoPlaybackDetector

return function(a1)
    -- Line: 33
    -- upvalues: React (val), useRoactService (val), AppAppLifecycleObserverService (val), VideoPlayer (val)
    -- upvalues: VideoPlaybackDetector (val), VideoPlaybackDetectionMethod (val), VideoPlaybackCoordinator (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local v1, v2 = React.useState(false)
    local u12 = useRoactService(AppAppLifecycleObserverService)
    local v3, u17 = React.useState(true)
    local v4 = {u12}

    React.useEffect(
        function() -- Line: 39; upvalues: u12 (val), u17 (val)
            if u12 == nil then
                return
            end

            local u6 = u12.OnHide:Connect(function() -- Line: 43; upvalues: u17 (upval)
                u17(false)
            end)
            local u12_2 = u12.OnUnhide:Connect(function() -- Line: 46; upvalues: u17 (upval)
                u17(true)
            end)

            return function() -- Line: 49; upvalues: u6 (val), u12_2 (val)
                u6:Disconnect()
                u12_2:Disconnect()
            end
        end,
        v4
    )

    local v5 = React.useCallback(
        function(a1) -- Line: 55; upvalues: u4 (val); types: a1: userdata?
            u4.current = a1
        end,
        {}
    )
    local v6 = a1.mediaWidth + 2
    v4 = math.ceil(v6 / a1.videoAspectRatio)

    return React.createElement(
        "Frame",
        {
            Name = "TourVideoPlayer",
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            Size = UDim2.fromOffset(a1.mediaWidth, v4 - 1 - a1.topRadius),
            ref = v5,
        },
        {
            Viewport = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Position = UDim2.fromOffset(-1, -1),
                    Size = UDim2.fromOffset(v6, v4),
                },
                {
                    Player = React.createElement(
                        VideoPlayer,
                        {
                            muted = true,
                            looped = true,
                            disableActivation = true,
                            hideCenterPlayButton = true,
                            video = a1.videoAssetId,
                            shouldStartPlayback = v1,
                            Size = UDim2.fromScale(1, 1),
                            ScaleType = Enum.ScaleType.Crop,
                            cornerRadius = a1.topRadius + 1,
                        }
                    ),
                }
            ),
            PlaybackDetector = React.createElement(
                VideoPlaybackDetector,
                {
                    videoKey = "SplitPaneEducationalTour",
                    isHoverSupported = true,
                    videoDwellTimeInSec = 0,
                    videoVisiblePercent = 0,
                    isVideoEligible = true,
                    itemFrameRef = u4,
                    playbackDetectionMethod = VideoPlaybackDetectionMethod.Selection,
                    isHovered = v3,
                    isSelected = v3,
                    videoPlaybackCoordinator = VideoPlaybackCoordinator.default,
                    onPlaybackChange = v2,
                }
            ),
        }
    )
end