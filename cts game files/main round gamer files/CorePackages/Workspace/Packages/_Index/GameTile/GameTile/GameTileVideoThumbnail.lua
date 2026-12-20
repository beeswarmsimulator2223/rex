-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.GameTileVideoThumbnail
-- Decompile time: 2.84 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local React = require(Parent.React)
local VideoUtils = require(Parent.VideoUtils)
local VideoPlayer = VideoUtils.VideoPlayer
local VideoPlaybackCoordinator = VideoUtils.VideoPlaybackCoordinator

require(GameTile.GameTileTypes)

local FFlagLuaAppEdpMediaGalleryFullScreen = require(Parent.SharedFlags).FFlagLuaAppEdpMediaGalleryFullScreen
local FFlagLuaAppVideoTileDisableActivation = require(Parent.SharedFlags).FFlagLuaAppVideoTileDisableActivation
local FFlagLuaAppVideoTileHideCenterPlayButton = require(Parent.SharedFlags).FFlagLuaAppVideoTileHideCenterPlayButton
local FFlagLuaAppHomeMomentVideoFallback = (require(Parent.SharedFlags)).FFlagLuaAppHomeMomentVideoFallback

return function(a1)
    -- Line: 40
    -- upvalues: React (val), VideoPlaybackCoordinator (val), VideoPlayer (val)
    -- upvalues: FFlagLuaAppHomeMomentVideoFallback (val), FFlagLuaAppVideoTileHideCenterPlayButton (val)
    -- upvalues: FFlagLuaAppVideoTileDisableActivation (val), FFlagLuaAppEdpMediaGalleryFullScreen (val)
    -- types: a1: table
    return React.createElement(
        VideoPlayer,
        {
            muted = true,
            video = a1.video,
            accessContext = if not FFlagLuaAppHomeMomentVideoFallback then nil else a1.accessContext,
            thumbnail = a1.image,
            shouldStartPlayback = a1.playing,
            looped = a1.looped,
            Size = a1.Size,
            ScaleType = if not a1.isTileContained then nil else Enum.ScaleType.Tile,
            ZIndex = a1.ZIndex,
            cornerRadius = a1.cornerRadius,
            hideCenterPlayButton = if not FFlagLuaAppVideoTileHideCenterPlayButton then nil else true,
            disableActivation = if not FFlagLuaAppVideoTileDisableActivation then nil else true,
            onVideoLoaded = React.useCallback(
                function(a1_2, a2)
                    -- Line: 42
                    -- upvalues: a1 (val), VideoPlaybackCoordinator (upval)
                    -- types: a1_2: number, a2: number
                    if a1.videoAnalytics then
                        a1.videoAnalytics.reportVideoLoad(a1.itemIndex, if not a1.videoPlaybackCoordinator then VideoPlaybackCoordinator.default.currentPlaybackSessionId else a1.videoPlaybackCoordinator.currentPlaybackSessionId, a1_2, a2)
                    end
                end,
                {a1.itemIndex, a1.videoAnalytics, a1.videoPlaybackCoordinator}
            ),
            onVideoLooped = React.useCallback(
                function() -- Line: 62; upvalues: a1 (val), VideoPlaybackCoordinator (upval)
                    if a1.videoAnalytics then
                        a1.videoAnalytics.reportVideoLoop(a1.itemIndex, if not a1.videoPlaybackCoordinator then VideoPlaybackCoordinator.default.currentPlaybackSessionId else a1.videoPlaybackCoordinator.currentPlaybackSessionId)
                    end
                end,
                {a1.itemIndex, a1.videoAnalytics, a1.videoPlaybackCoordinator}
            ),
            onVideoPlayerActivated = if not FFlagLuaAppVideoTileDisableActivation then
                if not FFlagLuaAppEdpMediaGalleryFullScreen then nil else a1.onActivated
            else
                nil,
            videoAnalyticsContext = React.useMemo(
                function() -- Line: 79; upvalues: a1 (val), VideoPlaybackCoordinator (upval)
                    return {
                        videoAnalyticsData = {source = "universe", sourceId = a1.universeId},
                        getPlaybackSessionId = function() -- Line: 85; upvalues: a1 (upval), VideoPlaybackCoordinator (upval)
                            if a1.videoPlaybackCoordinator then
                                return a1.videoPlaybackCoordinator.currentPlaybackSessionId
                            end

                            return VideoPlaybackCoordinator.default.currentPlaybackSessionId
                        end,
                    }
                end,
                {a1.universeId, a1.videoPlaybackCoordinator}
            ),
        }
    )
end