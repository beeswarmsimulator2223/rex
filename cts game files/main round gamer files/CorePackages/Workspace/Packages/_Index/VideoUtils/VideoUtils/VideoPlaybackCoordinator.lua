-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.VideoPlaybackCoordinator
-- Decompile time: 13.47 ms

local HttpService = game:GetService("HttpService")
local RunService = game:GetService("RunService")
local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local AppCommonLib = require(Parent.AppCommonLib)
local ArgCheck = require(Parent.ArgCheck)
local Signal = AppCommonLib.Signal

require(VideoUtils.Analytics.VideoAnalyticsTypes)

local VideoEndReason = require(VideoUtils.Analytics.Enums).VideoEndReason
local getIsInstanceVisible = require(VideoUtils.getIsInstanceVisible)
local FFlagLuaAppEdpMediaGalleryFullScreen = require(Parent.SharedFlags).FFlagLuaAppEdpMediaGalleryFullScreen
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(Parent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback = require(Parent.SharedFlags).FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback
local FFlagPromptsVideoSheetSupport = require(Parent.SharedFlags).FFlagPromptsVideoSheetSupport
local u51 = {}
u51.__index = u51
u51.preferredFramerateThrottling = false
u51.isSettingFramerateThrottleAllowedByPolicy = false
local u54 = 0
local u55 = {}
local u56 = 0
local u57 = {}
local default = nil
u51.exclusiveHoldChanged = if not FFlagPromptsVideoSheetSupport then nil else Signal.new()

function u51.new() -- Line: 82; upvalues: Signal (val), u51 (val)
    local v1 = {changed = Signal.new(), videoDwellTaskHandles = {}}
    setmetatable(v1, u51)

    return v1
end

function u51.__setRunServiceThrottleFramerateEnabled(a1, a2)
    -- Line: 99
    -- upvalues: u51 (val), RunService (val)
    -- types: a2: boolean
    if not u51.isSettingFramerateThrottleAllowedByPolicy then
        return
    end

    RunService:setThrottleFramerateEnabled(a2)
end

function u51.isPlaybackAllowed(a1, a2, a3)
    -- Line: 110
    -- upvalues: FFlagLuaAppEdpMediaGalleryFullScreen (val)
    -- types: a2: boolean, a3: boolean?
    if FFlagLuaAppEdpMediaGalleryFullScreen and a3 then
        return false
    end

    if not a2 then
        return false
    end

    return true
end

function u51.isPlaybackCandidate(a1, a2, a3, a4, a5, a6)
    -- Line: 122
    -- upvalues: getIsInstanceVisible (val)
    -- types: a2: boolean, a3: boolean?, a4: table, a5: table, a6: number
    if not a1:isPlaybackAllowed(a2, a3) then
        return false
    end

    return getIsInstanceVisible(a4.current, a5, a6)
end

function u51.forcePlayback(a1, a2, a3, a4, a5) -- Line: 138; types: a2: string, a3: string, a4: number?
    if a1.playingVideoKey == a2 then
        return
    end

    a1:__cancelCurrentPlayback(a3, a4, nil, a1.videoAnalytics)
    a1:requestPlayback(a2, false, 0, a4, a5)
end

function u51:requestPlayback(a2, a3, a4, a5, a6)
    -- Line: 155
    -- upvalues: FFlagPromptsVideoSheetSupport (val), default (ref), u55 (val)
    -- types: a2: string, a3: boolean, a4: number, a5: number?
    if FFlagPromptsVideoSheetSupport and self == default and #u55 > 0 then
        return
    end

    if self.playingVideoKey == a2 or self.videoDwellTaskHandles[a2] ~= nil then
        return
    end

    if not a3 then
        self:__startPlayback(a2, a5, a6)
        return
    end

    local v1 = task.delay(
        a4,
        function() -- Line: 179; upvalues: self (val), a2 (val), a5 (val), a6 (val)
            self.videoDwellTaskHandles[a2] = nil
            self:__startPlayback(a2, a5, a6)
        end
    )
    self.videoDwellTaskHandles[a2] = v1
end

function u51:__startPlayback(a2, a3, a4)
    -- Line: 190
    -- upvalues: u54 (ref), HttpService (val)
    -- types: a2: string, a3: number?
    self:__setRunServiceThrottleFramerateEnabled(false)

    if self.playingVideoKey == nil then
        u54 = u54 + 1
    end

    self.playingVideoKey = a2
    self.currentPlaybackSessionId = HttpService:GenerateGUID(false)
    self.currentPlaybackSessionStartTime = tick()
    self.videoAnalytics = a4
    self.playingVideoItemIndex = a3

    if a4 then
        a4.reportVideoPlay(a3, self.currentPlaybackSessionId)
    end

    self.changed:fire(a2)
end

function u51:cancelPlayback(a2, a3, a4, a5)
    -- Line: 216
    -- upvalues: u54 (ref), u51 (val)
    -- types: a2: string, a3: string, a4: number?
    if self.playingVideoKey == a2 then
        self:__cancelCurrentPlayback(a3, a4, nil, a5)
    elseif self.videoDwellTaskHandles[a2] ~= nil then
        task.cancel(self.videoDwellTaskHandles[a2])

        self.videoDwellTaskHandles[a2] = nil
    end

    if u54 == 0 then
        self:__setRunServiceThrottleFramerateEnabled(u51.preferredFramerateThrottling)
    end
end

function u51:reset(a2, a3, a4, a5)
    -- Line: 238
    -- upvalues: u54 (ref), u51 (val), FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (val)
    -- types: a2: string, a3: number?, a4: string?
    if self.playingVideoKey ~= nil then
        self:__cancelCurrentPlayback(a2, self.playingVideoItemIndex, a4, self.videoAnalytics)
    end

    for i, j in self.videoDwellTaskHandles do
        if j ~= nil then
            task.cancel(j)
        end
    end

    self.videoDwellTaskHandles = {}

    if u54 == 0 then
        self:__setRunServiceThrottleFramerateEnabled(u51.preferredFramerateThrottling)
    end

    if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback and self.onPlaybackReset then
        self.onPlaybackReset(a2, a4)
    end
end

function u51.cancelPendingDwells(a1) -- Line: 268
    for i, j in a1.videoDwellTaskHandles do
        if j ~= nil then
            task.cancel(j)
        end
    end

    a1.videoDwellTaskHandles = {}
end

function u51:__cancelCurrentPlayback(a2, a3, a4, a5)
    -- Line: 277
    -- upvalues: ArgCheck (val), u54 (ref), FFlagLuaAppOneByTwoHoverIdleAutoplay (val)
    -- types: a2: string, a3: number?, a4: string?
    local currentPlaybackSessionStartTime = self.currentPlaybackSessionStartTime

    if a5 then
        local v1 = tick()
        ArgCheck.assert(currentPlaybackSessionStartTime and currentPlaybackSessionStartTime <= v1)
        a5.reportVideoEnd(a3, a2, self.currentPlaybackSessionId, if not currentPlaybackSessionStartTime then -1 else if not (currentPlaybackSessionStartTime <= v1) then -1 else v1 - currentPlaybackSessionStartTime, a4)
    end

    if self.playingVideoKey ~= nil then
        u54 = u54 - 1
    end

    self.playingVideoKey = nil
    self.currentPlaybackSessionId = nil
    self.currentPlaybackSessionStartTime = nil
    self.videoAnalytics = nil
    self.playingVideoItemIndex = nil

    if FFlagLuaAppOneByTwoHoverIdleAutoplay then
        self.changed:fire(nil, a2)
        return
    end

    self.changed:fire(nil)
end

function u51.setIsSettingFramerateThrottleAllowedByPolicy(a1, a2)
    -- Line: 313
    -- upvalues: u51 (val)
    -- types: a2: boolean
    u51.isSettingFramerateThrottleAllowedByPolicy = a2
end

function u51.setPreferredFramerateThrottling(a1, a2) -- Line: 320; upvalues: u51 (val); types: a2: boolean
    u51.preferredFramerateThrottling = a2
end

function u51.isAnyPlaying() -- Line: 326; upvalues: u54 (ref)
    return u54 > 0
end

local u90 = nil

local function getExclusiveCoordinator() -- Line: 332; upvalues: u90 (ref), u51 (val)
    if u90 == nil then
        u90 = u51.new()
    end

    return u90
end

local function notifyFeedPauseHandlers(a1) -- Line: 340; upvalues: u57 (val), u51 (val); types: a1: boolean
    local v1 = {}

    for i in u57 do
        table.insert(v1, i)
    end

    for j, k in v1 do
        k(a1)
    end

    u51.exclusiveHoldChanged:fire(a1)
end

function u51.isExclusiveHeld() -- Line: 351; upvalues: FFlagPromptsVideoSheetSupport (val), u55 (val)
    return FFlagPromptsVideoSheetSupport and #u55 > 0
end

function u51.registerFeedPauseHandler(a1)
    -- Line: 357
    -- upvalues: FFlagPromptsVideoSheetSupport (val), u57 (val), u55 (val)
    -- types: a1: function
    if not FFlagPromptsVideoSheetSupport then
        return function() -- Line: 359
        end
    end

    u57[a1] = true

    if #u55 > 0 then
        a1(true)
    end

    return function() -- Line: 367; upvalues: u57 (upval), a1 (val)
        u57[a1] = nil
    end
end

function u51.acquireExclusivePlayback(a1, a2)
    -- Line: 375
    -- upvalues: FFlagPromptsVideoSheetSupport (val), u90 (ref), u51 (val), u55 (val), VideoEndReason (val), u56 (ref)
    -- upvalues: notifyFeedPauseHandlers (val)
    -- types: a1: string, a2: function
    if not FFlagPromptsVideoSheetSupport then
        return function() -- Line: 377
        end
    end

    if u90 == nil then
        u90 = u51.new()
    end

    local u8 = u90
    local v1 = u55[#u55]

    if v1 ~= nil and v1.isActive then
        v1.isActive = false
        u8:cancelPlayback(v1.key, VideoEndReason.OverlayTakeover)
        v1.onActiveChanged(false)
    end

    u56 = u56 + 1
    local u33 = ("%*_%*"):format(a1, u56)
    local u34 = {isActive = false, key = u33, onActiveChanged = a2}

    table.insert(u55, u34)

    if #u55 == 1 then
        notifyFeedPauseHandlers(true)
        u51.default:reset(VideoEndReason.OverlayTakeover)
    end

    if u55[#u55] == u34 then
        u34.isActive = true
        u8:requestPlayback(u33, false, 0)
        a2(true)
    end

    local u72 = false

    return function()
        -- Line: 409
        -- upvalues: u72 (ref), u55 (upval), u34 (val), u8 (val), u33 (val), VideoEndReason (upval)
        -- upvalues: notifyFeedPauseHandlers (upval)
        if u72 then
            return
        end

        u72 = true
        local v1 = table.find(u55, u34)

        if v1 == nil then
            return
        end

        local v2 = v1 == #u55
        table.remove(u55, v1)

        if u34.isActive then
            u34.isActive = false
            u8:cancelPlayback(u33, VideoEndReason.Unmounted)
        end

        if v2 then
            local v3 = u55[#u55]

            if v3 ~= nil then
                v3.isActive = true
                u8:requestPlayback(v3.key, false, 0)
                v3.onActiveChanged(true)

                return
            end

            notifyFeedPauseHandlers(false)
        end
    end
end

u51.default = u51.new()
default = u51.default

return u51