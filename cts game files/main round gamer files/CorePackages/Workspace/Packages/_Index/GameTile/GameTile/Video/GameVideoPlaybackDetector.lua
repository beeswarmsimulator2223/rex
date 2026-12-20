-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Video.GameVideoPlaybackDetector
-- Decompile time: 6.75 ms

local GameTile = script:FindFirstAncestor("GameTile")
local Parent = GameTile.Parent
local React = require(Parent.React)
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local RoactUtils = require(Parent.RoactUtils)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local useIsVideoEligible = require(GameTile.Video.useIsVideoEligible)
local usePreferredInput = (require(Parent.Responsive)).usePreferredInput
local VideoUtils = require(Parent.VideoUtils)
local getPlaybackDetectionMethod = VideoUtils.getPlaybackDetectionMethod
local VideoPlaybackDetectionMethod = VideoUtils.VideoPlaybackDetectionMethod
local VideoPlaybackDetector = VideoUtils.VideoPlaybackDetector
local VideoEndReason = VideoUtils.AnalyticsEnums.VideoEndReason
local useCanDevicePlayVideoPreview = VideoUtils.useCanDevicePlayVideoPreview
local TileVideoBlockingConfig = require(GameTile.Video.TileVideoBlockingConfig)
local FetchGamePlayabilityAndProductInfo = require(Parent.GameDetailRodux).FetchGamePlayabilityAndProductInfo
local FFlagLuaAppEdpMediaGalleryVideoPreview = require(Parent.SharedFlags).FFlagLuaAppEdpMediaGalleryVideoPreview
local FFlagLuaAppUsePrevalidatedVideoGamePlayability = require(Parent.SharedFlags).FFlagLuaAppUsePrevalidatedVideoGamePlayability
local FFlagLuaAppGameTileSelectionVideoPlayback = require(Parent.SharedFlags).FFlagLuaAppGameTileSelectionVideoPlayback
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(Parent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppSuppressVideoDetectorDuringScroll = (require(Parent.SharedFlags)).FFlagLuaAppSuppressVideoDetectorDuringScroll

return function(a1)
    -- Line: 58
    -- upvalues: useDispatch (val), useRoactService (val), RoactNetworking (val), useSelector (val)
    -- upvalues: FetchGamePlayabilityAndProductInfo (val), useIsVideoEligible (val)
    -- upvalues: FFlagLuaAppUsePrevalidatedVideoGamePlayability (val), React (val)
    -- upvalues: FFlagLuaAppSuppressVideoDetectorDuringScroll (val), useCanDevicePlayVideoPreview (val)
    -- upvalues: TileVideoBlockingConfig (val), RetrievalStatus (val), VideoEndReason (val)
    -- upvalues: FFlagLuaAppGameTileSelectionVideoPlayback (val), FFlagLuaAppOneByTwoHoverIdleAutoplay (val)
    -- upvalues: usePreferredInput (val), getPlaybackDetectionMethod (val), VideoPlaybackDetector (val)
    -- upvalues: VideoPlaybackDetectionMethod (val), FFlagLuaAppEdpMediaGalleryVideoPreview (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u5 = useRoactService(RoactNetworking)
    local u8 = useSelector(function(a1_2) -- Line: 62; upvalues: FetchGamePlayabilityAndProductInfo (upval), a1 (val)
        return FetchGamePlayabilityAndProductInfo.GetFetchingStatus(a1_2, a1.universeId)
    end)
    local u17 = useIsVideoEligible(a1.universeId, if not FFlagLuaAppUsePrevalidatedVideoGamePlayability then nil else a1.hasPrevalidatedVideoGamePlayability)
    local v1, u22 = React.useState(false)
    local u29 = nil

    if FFlagLuaAppSuppressVideoDetectorDuringScroll then
        u29 = React.useRef(false)
    end

    local u36 = useCanDevicePlayVideoPreview(TileVideoBlockingConfig, a1.universeId, a1.pageContext)
    local useCallback = React.useCallback
    local v2 = {
        a1.videoAnalytics,
        u8,
        if not FFlagLuaAppSuppressVideoDetectorDuringScroll then nil else u17,
    }
    local v3 = useCallback(
        function(a1_2)
            -- Line: 83
            -- upvalues: FFlagLuaAppSuppressVideoDetectorDuringScroll (upval), u17 (val), u29 (ref), a1 (val), u8 (val)
            -- upvalues: RetrievalStatus (upval), VideoEndReason (upval)
            if FFlagLuaAppSuppressVideoDetectorDuringScroll and u17 and u29.current then
                return
            end

            if a1.videoAnalytics and u8 == RetrievalStatus.Done then
                a1.videoAnalytics.reportVideoEnd(a1.itemIndex, VideoEndReason.PlayabilityCheckFailed, a1_2, -1)
            end
        end,
        v2
    )
    local useCallback_2 = React.useCallback
    local v4 = {}
    local universeId_2 = a1.universeId
    local hasPrevalidatedVideoGamePlayability_2 = if not FFlagLuaAppUsePrevalidatedVideoGamePlayability then
        nil
    else
        a1.hasPrevalidatedVideoGamePlayability
    v4[1] = universeId_2
    v4[2] = u8
    v4[3] = u2
    v4[4] = u5
    v4[5] = u36
    v4[6] = hasPrevalidatedVideoGamePlayability_2
    local v5 = useCallback_2(
        function()
            -- Line: 104
            -- upvalues: u8 (val), RetrievalStatus (upval), FFlagLuaAppUsePrevalidatedVideoGamePlayability (upval)
            -- upvalues: a1 (val), u2 (val), FetchGamePlayabilityAndProductInfo (upval), u5 (val), u36 (val)
            -- upvalues: FFlagLuaAppSuppressVideoDetectorDuringScroll (upval), u29 (ref), u22 (val)
            if u8 == RetrievalStatus.NotStarted then
                if if not FFlagLuaAppUsePrevalidatedVideoGamePlayability then
                    true
                else
                    not a1.hasPrevalidatedVideoGamePlayability then
                    u2(FetchGamePlayabilityAndProductInfo.Fetch(u5, a1.universeId))
                end
            elseif u8 == RetrievalStatus.Failed
                and (if not FFlagLuaAppUsePrevalidatedVideoGamePlayability then
                    true
                else
                    not a1.hasPrevalidatedVideoGamePlayability) then
                u2(FetchGamePlayabilityAndProductInfo.Fetch(u5, a1.universeId))
            end

            local v1 = u36()

            if FFlagLuaAppSuppressVideoDetectorDuringScroll then
                u29.current = v1
            end

            u22(v1)
        end,
        v4
    )
    v2 = nil

    if FFlagLuaAppGameTileSelectionVideoPlayback or FFlagLuaAppOneByTwoHoverIdleAutoplay then
        v2 = getPlaybackDetectionMethod(usePreferredInput(), a1.isHoverSupported)
    end

    local createElement = React.createElement
    local v6 = {videoKey = a1.videoKey, itemIndex = a1.itemIndex, itemFrameRef = a1.tileRef}
    v6.playbackDetectionMethod = if FFlagLuaAppGameTileSelectionVideoPlayback then
        v2
    else
        if not FFlagLuaAppOneByTwoHoverIdleAutoplay then nil else v2
    v6.isHoverSupported = if not FFlagLuaAppGameTileSelectionVideoPlayback then a1.isHoverSupported else nil
    v6.isHovered = a1.isHovered
    v6.isSelected = if not FFlagLuaAppGameTileSelectionVideoPlayback then nil else a1.isSelected
    v6.hasVideoPlaybackUserIntent = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then
        nil
    else
        if v2 ~= VideoPlaybackDetectionMethod.Hover then nil else a1.isHovered
    v6.autoplay = if not FFlagLuaAppGameTileSelectionVideoPlayback then
        if not FFlagLuaAppEdpMediaGalleryVideoPreview then nil else a1.autoplay
    else
        nil
    v6.videoPlaybackCoordinator = if not a1.videoPlaybackContext then
        nil
    else
        a1.videoPlaybackContext.videoPlaybackCoordinator
    v6.onPlaybackChange = a1.onPlaybackChange
    v6.videoAnalytics = a1.videoAnalytics
    v6.videoDwellTimeInSec = a1.videoDwellTimeInSec
    v6.videoVisiblePercent = a1.videoVisiblePercent
    v6.isVideoEligible = u17 and v1
    v6.onVideoIneligible = v3
    v6.onPlaybackCandidate = v5
    v6.viewportVideoAutoplayController = if not a1.videoPlaybackContext then
        nil
    else
        a1.videoPlaybackContext.viewportVideoAutoplayController

    return (createElement(VideoPlaybackDetector, v6))
end