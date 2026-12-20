-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Components.MobileGameJoinCard.JoinCardBannerVideo.useJoinCardBannerVideoViewModel
-- Decompile time: 7.25 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local HttpService = game:GetService("HttpService")
local React = require(Parent.React)
local useNavigationFocus = require(Parent.Navigation).useNavigationFocus
local VideoUtils = require(Parent.VideoUtils)
local VideoLogger = VideoUtils.VideoLogger
local VideoPlaybackCoordinator = VideoUtils.VideoPlaybackCoordinator
local VideoActions = VideoUtils.AnalyticsEnums.VideoActions
local VideoEndReason = VideoUtils.AnalyticsEnums.VideoEndReason
local useAppLifecycleCallbacks = require(GameJoinCard.Hooks.useAppLifecycleCallbacks)

require(script.Parent.JoinCardBannerVideoView)

return function(a1)
    -- Line: 46
    -- upvalues: useNavigationFocus (val), React (val), VideoPlaybackCoordinator (val), VideoEndReason (val)
    -- upvalues: useAppLifecycleCallbacks (val), HttpService (val), VideoLogger (val), VideoActions (val)
    -- types: a1: table
    local u2 = useNavigationFocus()
    local v1, u7 = React.useState(false)
    local videoPlaybackCoordinator = if not a1.videoPlaybackContext then
        VideoPlaybackCoordinator.default
    else
        a1.videoPlaybackContext.videoPlaybackCoordinator
    local viewportVideoAutoplayController = if not a1.videoPlaybackContext then
        nil
    else
        a1.videoPlaybackContext.viewportVideoAutoplayController
    local u21 = "game_join_card_banner_video_" .. a1.videoId
    local v2, u28 = React.useState(function() -- Line: 57; upvalues: videoPlaybackCoordinator (val), u21 (val)
        return videoPlaybackCoordinator.playingVideoKey == u21
    end)
    local v3 = u2 and v2
    local v4 = {videoPlaybackCoordinator, u21}

    React.useEffect(
        function() -- Line: 62; upvalues: u28 (val), u21 (val), videoPlaybackCoordinator (val)
            local u6 = videoPlaybackCoordinator.changed:connect(function(a1)
                -- Line: 63
                -- upvalues: u28 (upval), u21 (upval)
                -- types: a1: string?
                u28(a1 == u21)
            end)
            u28(videoPlaybackCoordinator.playingVideoKey == u21)

            return function() -- Line: 70; upvalues: u6 (val)
                u6:disconnect()
            end
        end,
        v4
    )

    v4 = {videoPlaybackCoordinator, u21}
    local u45 = React.useCallback(
        function() -- Line: 78; upvalues: videoPlaybackCoordinator (val), u21 (val), VideoEndReason (upval)
            if videoPlaybackCoordinator.playingVideoKey == u21 then
                return
            end

            videoPlaybackCoordinator:reset(VideoEndReason.OverlayTakeover)
            videoPlaybackCoordinator:requestPlayback(u21, false, 0)
        end,
        v4
    )
    local v5 = {videoPlaybackCoordinator, u21}
    local v6 = React.useCallback(
        function() -- Line: 86; upvalues: videoPlaybackCoordinator (val), u21 (val), VideoEndReason (upval)
            videoPlaybackCoordinator:cancelPlayback(u21, VideoEndReason.AppBackgrounded)
        end,
        v5
    )
    local v7 = {videoPlaybackCoordinator, u21, u2, u45}

    React.useEffect(
        function()
            -- Line: 90
            -- upvalues: u2 (val), u45 (val), videoPlaybackCoordinator (val), u21 (val), VideoEndReason (upval)
            if not u2 then
                return nil
            end

            u45()

            local u4 = nil
            local u10 = videoPlaybackCoordinator.changed:connect(function(a1)
                -- Line: 102
                -- upvalues: u21 (upval), u4 (ref), videoPlaybackCoordinator (upval), u45 (upval)
                -- types: a1: string?
                if a1 ~= nil and a1 ~= u21 and u4 == nil then
                    u4 = task.defer(function()
                        -- Line: 106
                        -- upvalues: u4 (upval), videoPlaybackCoordinator (upval), u21 (upval), u45 (upval)
                        u4 = nil
                        local playingVideoKey = videoPlaybackCoordinator.playingVideoKey

                        if playingVideoKey ~= nil and playingVideoKey ~= u21 then
                            u45()
                        end
                    end)
                end
            end)

            return function()
                -- Line: 115
                -- upvalues: u10 (val), u4 (ref), videoPlaybackCoordinator (upval), u21 (upval), VideoEndReason (upval)
                u10:disconnect()

                if u4 ~= nil then
                    task.cancel(u4)
                end

                videoPlaybackCoordinator:cancelPlayback(u21, VideoEndReason.OverlayTakeover)
            end
        end,
        v7
    )

    useAppLifecycleCallbacks(if not u2 then nil else v6, if not u2 then nil else u45)

    v7 = {viewportVideoAutoplayController}
    React.useEffect(
        function() -- Line: 133; upvalues: viewportVideoAutoplayController (val)
            if viewportVideoAutoplayController == nil then
                return nil
            end

            return function() -- Line: 138; upvalues: viewportVideoAutoplayController (upval)
                viewportVideoAutoplayController:reset("gameJoinCardClosed")
                viewportVideoAutoplayController:forceScheduleInitialWinnerUpdate()
            end
        end,
        v7
    )

    local useMemo = React.useMemo
    v7 = {a1.videoId, v3}
    local u94 = useMemo(
        function() -- Line: 144; upvalues: HttpService (upval)
            return HttpService:GenerateGUID(false)
        end,
        v7
    )
    local useEffect_4 = React.useEffect
    local v8 = {a1.videoId, v3}

    useEffect_4(
        function() -- Line: 148; upvalues: u7 (val)
            u7(false)
        end,
        v8
    )

    local useMemo_2 = React.useMemo
    v8 = {a1.universeId, u94}
    v5 = useMemo_2(
        function() -- Line: 152; upvalues: a1 (val), u94 (val)
            return {
                videoAnalyticsData = {source = "GameJoinCard", sourceId = a1.universeId},
                getPlaybackSessionId = function() -- Line: 158; upvalues: u94 (upval)
                    return u94
                end,
            }
        end,
        v8
    )
    local useCallback_3 = React.useCallback
    local v9 = {a1.videoId, a1.universeId, u94}
    v7 = useCallback_3(
        function(a1_2, a2)
            -- Line: 164
            -- upvalues: u7 (val), VideoLogger (upval), VideoActions (upval), a1 (val), u94 (val)
            -- types: a1_2: number, a2: number
            u7(true)

            VideoLogger.reportVideoAction(
                VideoActions.load,
                "GameJoinCard",
                {
                    source = "GameJoinCard",
                    isVisible = true,
                    isAudible = false,
                    volumeLevel = 0,
                    videoAssetId = a1.videoId,
                    sourceId = a1.universeId,
                    playbackSessionId = u94,
                    videoAssetDuration = a1_2,
                },
                {loadTime = a2}
            )
        end,
        v9
    )

    return {
        video = ("rbxassetid://%*"):format(a1.videoId),
        shouldStartPlayback = v3,
        isVisible = v3 and v1,
        Size = a1.Size,
        cornerRadius = a1.cornerRadius,
        ZIndex = a1.ZIndex,
        onActivated = a1.onActivated,
        videoAnalyticsContext = v5,
        onVideoLoaded = v7,
    }
end