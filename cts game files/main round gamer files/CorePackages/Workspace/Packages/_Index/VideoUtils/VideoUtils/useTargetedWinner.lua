-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.useTargetedWinner
-- Decompile time: 6.72 ms

local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local VideoEndReason = require(VideoUtils.Analytics.Enums).VideoEndReason

require(VideoUtils.VideoPlaybackCoordinator)
require(VideoUtils.ViewportVideoAutoplayController)

local FFlagLuaAppEdpMediaGalleryFullScreen = require(Parent.SharedFlags).FFlagLuaAppEdpMediaGalleryFullScreen
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(Parent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback = require(Parent.SharedFlags).FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback
local u40 = table.freeze({isWinner = false, shouldUseDwell = false})
local u43 = Signals.createSignal(u40)

local function verdictEquals(a1, a2) -- Line: 31; types: a1: table, a2: table
    local v1 = false

    if a1.isWinner == a2.isWinner then
        v1 = false

        if a1.shouldUseDwell == a2.shouldUseDwell then
            v1 = a1.isUserIntentWinner == a2.isUserIntentWinner
        end
    end

    return v1
end

return function(a1, a2, a3)
    -- Line: 42
    -- upvalues: React (val), Signals (val), u43 (val), FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (val)
    -- upvalues: FFlagLuaAppOneByTwoHoverIdleAutoplay (val), u40 (val), verdictEquals (val), SignalsReact (val)
    -- upvalues: VideoEndReason (val), FFlagLuaAppEdpMediaGalleryFullScreen (val)
    -- types: a1: table, a2: boolean, a3: boolean
    local u7 = React.useMemo(
        function() -- Line: 43; upvalues: Signals (upval)
            local v1, v2 = Signals.createSignal(nil)
            return {get = v1, set = v2}
        end,
        {}
    )
    React.useEffect(function() -- Line: 49; upvalues: u7 (val), a1 (val)
        if (u7.get(false)) ~= a1.itemFrameRef.current then
            u7.set(a1.itemFrameRef.current)
        end
    end)

    local useMemo_2 = React.useMemo
    local v1 = {}
    local viewportVideoAutoplayController = a1.viewportVideoAutoplayController
    local videoPlaybackCoordinator = if not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
        nil
    else
        a1.videoPlaybackCoordinator
    v1[1] = viewportVideoAutoplayController
    v1[2] = u7
    v1[3] = videoPlaybackCoordinator
    v1[4] = if not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then nil else a3
    local u42 = SignalsReact.useSignalState(
        (useMemo_2(
            function()
                -- Line: 56
                -- upvalues: a1 (val), u43 (upval), FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (upval)
                -- upvalues: Signals (upval), u7 (val), FFlagLuaAppOneByTwoHoverIdleAutoplay (upval), u40 (upval)
                -- upvalues: verdictEquals (upval)
                local viewportVideoAutoplayController = a1.viewportVideoAutoplayController

                if not viewportVideoAutoplayController then
                    return u43
                end

                local getWinnerState = if not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
                    viewportVideoAutoplayController.getWinnerState
                else
                    viewportVideoAutoplayController:getWinnerStateForCoordinator(a1.videoPlaybackCoordinator)

                return Signals.createComputed(
                    function(a1)
                        -- Line: 64
                        -- upvalues: getWinnerState (val), u7 (upval), FFlagLuaAppOneByTwoHoverIdleAutoplay (upval)
                        -- upvalues: u40 (upval)
                        local v1 = getWinnerState(a1)
                        local v2 = u7.get(a1)

                        if v2 ~= nil and v1.instance == v2 then
                            return {
                                isWinner = true,
                                shouldUseDwell = v1.shouldUseDwell,
                                isUserIntentWinner = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then
                                    nil
                                else
                                    v1.isUserIntentWinner,
                            }
                        end

                        return u40
                    end,
                    verdictEquals
                )
            end,
            v1
        ))
    )
    local useEffect_2 = React.useEffect
    local v2 = {}
    local viewportVideoAutoplayController_2 = a1.viewportVideoAutoplayController
    local videoPlaybackCoordinator_2 = a1.videoPlaybackCoordinator
    local requestVideoPlayback = a1.requestVideoPlayback
    local cancelVideoPlayback = a1.cancelVideoPlayback
    local videoKey = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then nil else a1.videoKey
    local isItemOccluded = if not FFlagLuaAppEdpMediaGalleryFullScreen then nil else a1.isItemOccluded
    v2[1] = viewportVideoAutoplayController_2
    v2[2] = videoPlaybackCoordinator_2
    v2[3] = requestVideoPlayback
    v2[4] = cancelVideoPlayback
    v2[5] = if not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then nil else a3
    v2[6] = videoKey
    v2[7] = u7
    v2[8] = a2
    v2[9] = u42
    v2[10] = isItemOccluded

    useEffect_2(
        function()
            -- Line: 90
            -- upvalues: a1 (val), u42 (val), FFlagLuaAppOneByTwoHoverIdleAutoplay (upval), VideoEndReason (upval)
            -- upvalues: a2 (val), FFlagLuaAppEdpMediaGalleryFullScreen (upval)
            -- upvalues: FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (upval), a3 (val), u7 (val)
            local viewportVideoAutoplayController = a1.viewportVideoAutoplayController

            if not viewportVideoAutoplayController then
                return
            end

            if not u42.isWinner then
                if FFlagLuaAppOneByTwoHoverIdleAutoplay
                    and viewportVideoAutoplayController:isUserIntentWithSelectiveAutoplay()
                    and a1.videoPlaybackCoordinator.playingVideoKey == a1.videoKey then
                    a1.cancelVideoPlayback(VideoEndReason.ExitViewport)
                end

                return
            end

            local videoPlaybackCoordinator = a1.videoPlaybackCoordinator

            if not videoPlaybackCoordinator:isPlaybackAllowed(a2, if not FFlagLuaAppEdpMediaGalleryFullScreen then nil else a1.isItemOccluded) then
                a1.cancelVideoPlayback(VideoEndReason.ExitViewport)
                return
            end

            if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback and a3 then
                a1.requestVideoPlayback(u42.shouldUseDwell)
                return
            end

            if FFlagLuaAppOneByTwoHoverIdleAutoplay then
                viewportVideoAutoplayController:requestWinnerPlayback(u7.get(false), a1.requestVideoPlayback)
                return
            end

            a1.requestVideoPlayback(u42.shouldUseDwell)
        end,
        v2
    )
end