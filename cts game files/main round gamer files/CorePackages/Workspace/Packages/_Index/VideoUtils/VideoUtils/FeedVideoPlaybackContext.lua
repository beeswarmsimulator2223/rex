-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.FeedVideoPlaybackContext
-- Decompile time: 4.49 ms

local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local ViewportVideoAutoplayMode = require(VideoUtils.ViewportVideoAutoplayMode)
local VideoPlaybackCoordinator = require(VideoUtils.VideoPlaybackCoordinator)
local VideoPlaybackDetectionMethod = require(VideoUtils.VideoPlaybackDetectionMethod)
local ViewportVideoAutoplayController = require(VideoUtils.ViewportVideoAutoplayController)
local FFlagLuaAppVideoAutoplayFeedElection = require(Parent.SharedFlags).FFlagLuaAppVideoAutoplayFeedElection
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(Parent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppSduiSearchResultsVideoPreview = (require(Parent.SharedFlags)).FFlagLuaAppSduiSearchResultsVideoPreview
local u30 = {}
u30.__index = u30

function u30.new(a1, a2, a3, a4)
    -- Line: 34
    -- upvalues: VideoPlaybackCoordinator (val), FFlagLuaAppOneByTwoHoverIdleAutoplay (val)
    -- upvalues: VideoPlaybackDetectionMethod (val), ViewportVideoAutoplayMode (val)
    -- upvalues: ViewportVideoAutoplayController (val), FFlagLuaAppVideoAutoplayFeedElection (val)
    -- upvalues: FFlagLuaAppSduiSearchResultsVideoPreview (val), u30 (val)
    -- types: a1: boolean?, a2: boolean?
    local v1 = VideoPlaybackCoordinator.new()
    local AutoplayAllCandidates = nil

    if FFlagLuaAppOneByTwoHoverIdleAutoplay then
        if a3 == VideoPlaybackDetectionMethod.Viewport then
            AutoplayAllCandidates = ViewportVideoAutoplayMode.AutoplayAllCandidates
        elseif a3 == VideoPlaybackDetectionMethod.Hover then
            AutoplayAllCandidates = ViewportVideoAutoplayMode.UserIntentWithSelectiveAutoplay
        end
    end

    local v2 = nil

    if FFlagLuaAppOneByTwoHoverIdleAutoplay and AutoplayAllCandidates ~= nil then
        v2 = ViewportVideoAutoplayController.new(v1, if not FFlagLuaAppVideoAutoplayFeedElection then nil else a2, AutoplayAllCandidates, if not FFlagLuaAppSduiSearchResultsVideoPreview then nil else a4)
    end

    if a1 then
        v2 = ViewportVideoAutoplayController.new(v1, if not FFlagLuaAppVideoAutoplayFeedElection then nil else a2, nil, if not FFlagLuaAppSduiSearchResultsVideoPreview then nil else a4)
    end

    local v3 = {videoPlaybackCoordinator = v1, viewportVideoAutoplayController = v2}
    setmetatable(v3, u30)

    return v3
end

return u30