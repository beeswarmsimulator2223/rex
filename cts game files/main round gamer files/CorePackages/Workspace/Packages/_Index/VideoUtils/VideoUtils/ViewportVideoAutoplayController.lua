-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.ViewportVideoAutoplayController
-- Decompile time: 88.34 ms

local CollectionService = game:GetService("CollectionService")
local VideoUtils = script:FindFirstAncestor("VideoUtils")
local Parent = VideoUtils.Parent
local Signals = require(Parent.Signals)
local DiscoveryEventErrorLogger = require(Parent.DiscoveryUtils).DiscoveryEventErrorLogger
local ViewportVideoAutoplayMode = require(VideoUtils.ViewportVideoAutoplayMode)
local ViewportAutoplayVideoKeyAttribute = require(VideoUtils.ViewportAutoplayVideoKeyAttribute)
local UserIntentModeAutoplayCandidateTag = require(VideoUtils.UserIntentModeAutoplayCandidateTag)

require(VideoUtils.VideoPlaybackCoordinator)

local VideoEndReason = require(VideoUtils.Analytics.Enums).VideoEndReason
local getIsInstanceVisible = require(VideoUtils.getIsInstanceVisible)
local ViewportAutoplayCandidateTag = require(VideoUtils.ViewportAutoplayCandidateTag)
local ViewportAutoplayHelpers = require(VideoUtils.ViewportAutoplayHelpers)
local getTileRowSpan = ViewportAutoplayHelpers.getTileRowSpan
local resolveOneByOneHeight = ViewportAutoplayHelpers.resolveOneByOneHeight
local getReadingOrderPositions = ViewportAutoplayHelpers.getReadingOrderPositions
local isTilePinnedLeft = ViewportAutoplayHelpers.isTilePinnedLeft
local computeRowAnchorOverrides = ViewportAutoplayHelpers.computeRowAnchorOverrides
local findGridCell = ViewportAutoplayHelpers.findGridCell
local getTopRowReadingOrderPositions = ViewportAutoplayHelpers.getTopRowReadingOrderPositions
local ReadingOrderPosition = require(VideoUtils.ReadingOrderPosition)
local FIntLuaAppGameTileVideoVisiblePercent = require(Parent.SharedFlags).FIntLuaAppGameTileVideoVisiblePercent
local FIntLuaAppOneByTwoTileVideoVisiblePercent = require(Parent.SharedFlags).FIntLuaAppOneByTwoTileVideoVisiblePercent
local FFlagLuaAppOneByTwoHoverIdleAutoplay = require(Parent.SharedFlags).FFlagLuaAppOneByTwoHoverIdleAutoplay
local FFlagLuaAppSuppressVideoDetectorDuringScroll = require(Parent.SharedFlags).FFlagLuaAppSuppressVideoDetectorDuringScroll
local FFlagLuaAppSuppressOneByTwoVideoDetectorDuringScroll = require(Parent.SharedFlags).FFlagLuaAppSuppressOneByTwoVideoDetectorDuringScroll
local FFlagLuaAppSduiSuppressVideoDetectorDuringScroll = require(Parent.SharedFlags).FFlagLuaAppSduiSuppressVideoDetectorDuringScroll
local FFlagLuaAppTileVideoKeepPlayingOnScroll = require(Parent.SharedFlags).FFlagLuaAppTileVideoKeepPlayingOnScroll
local FFlagLuaAppVideoAutoplayFeedElection = require(Parent.SharedFlags).FFlagLuaAppVideoAutoplayFeedElection
local FFlagMobileGameJoinCardVideo = require(Parent.SharedFlags).FFlagMobileGameJoinCardVideo
local FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback = require(Parent.SharedFlags).FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback
local FFlagLuaAppVideoAutoplayElectOnNewCandidate = require(script.Parent.FFlagLuaAppVideoAutoplayElectOnNewCandidate)
local FFlagLuaAppVideoAutoplayPause = require(Parent.SharedFlags).FFlagLuaAppVideoAutoplayPause
local FFlagLuaAppSduiSearchResultsVideoPreview = require(Parent.SharedFlags).FFlagLuaAppSduiSearchResultsVideoPreview
local u112 = game:DefineFastInt("LuaAppVideoAutoplayMaxDistanceToWinnerLinePercent", 50)
local u118 = game:DefineFastInt("LuaAppVideoAutoplayScrollUpdateIntervalMs", 100)
local FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx = require(Parent.SharedFlags).FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx
local u123 = {
    shouldUseDwell = true,
    isUserIntentWinner = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then nil else false,
}

local function winnerStateEquals(a1, a2)
    -- Line: 101
    -- upvalues: FFlagLuaAppOneByTwoHoverIdleAutoplay (val)
    -- types: a1: table, a2: table
    local v1 = false

    if a1.instance == a2.instance then
        v1 = false

        if a1.shouldUseDwell == a2.shouldUseDwell then
            v1 = not FFlagLuaAppOneByTwoHoverIdleAutoplay
                or a1.isUserIntentWinner == a2.isUserIntentWinner
        end
    end

    return v1
end

local function shouldSuppressReelection(a1)
    -- Line: 107
    -- upvalues: VideoEndReason (val), FFlagMobileGameJoinCardVideo (val)
    -- types: a1: string?
    local v1 = true

    if a1 ~= VideoEndReason.TileClicked then
        v1 = true

        if a1 ~= VideoEndReason.ExperienceLaunched then
            v1 = true

            if a1 ~= VideoEndReason.AppBackgrounded then
                v1 = FFlagMobileGameJoinCardVideo and a1 == VideoEndReason.OverlayTakeover
            end
        end
    end

    return v1
end

local function reportCandidateOverlap(a1, a2, a3)
    -- Line: 114
    -- upvalues: DiscoveryEventErrorLogger (val)
    -- types: a1: userdata, a2: userdata, a3: number
    DiscoveryEventErrorLogger.reportError(
        "ViewportAutoplayCandidateOverlap",
        "Two visible autoplay candidates share identical reading-order position and AbsolutePosition.X",
        {
            candidateA = a1.Name,
            candidateB = a2.Name,
            absolutePositionX = a3,
            absolutePositionY = a2.AbsolutePosition.Y,
            absoluteSizeX = a2.AbsoluteSize.X,
            absoluteSizeY = a2.AbsoluteSize.Y,
        }
    )
end

local u135 = {}
u135.__index = u135

function u135.new(a1, a2, a3, a4)
    -- Line: 163
    -- upvalues: Signals (val), u123 (val), winnerStateEquals (val)
    -- upvalues: FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (val), FFlagLuaAppOneByTwoHoverIdleAutoplay (val)
    -- upvalues: FFlagLuaAppSduiSearchResultsVideoPreview (val), FFlagLuaAppVideoAutoplayFeedElection (val)
    -- upvalues: FFlagLuaAppSuppressVideoDetectorDuringScroll (val)
    -- upvalues: FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (val), FFlagLuaAppVideoAutoplayPause (val)
    -- upvalues: u135 (val), ViewportVideoAutoplayMode (val), ViewportAutoplayVideoKeyAttribute (val)
    -- upvalues: VideoEndReason (val), FFlagMobileGameJoinCardVideo (val)
    -- types: a2: boolean?, a4: table?
    local v1
    local v2, v3 = Signals.createSignal(u123, winnerStateEquals)
    local v4 = nil
    local v5 = nil

    if FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then
        local v6
        v6, v1 = Signals.createSignal(false)
        v4 = v6
        v5 = v1
    end

    v1 = {isScrolling = false}
    v1.coordinator = a1
    v1.mode = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then nil else a3
    v1.winnerLineOffsetFromTopBarPx = if not FFlagLuaAppSduiSearchResultsVideoPreview then 0 else nil
    v1.electOnNewCandidate = if not FFlagLuaAppVideoAutoplayFeedElection then false else a2 == true
    v1.playedVideoKeys = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then nil else {}
    v1.suppressDetectorsDuringScroll = if FFlagLuaAppSuppressVideoDetectorDuringScroll then
        false
    else
        if not FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then nil else false
    v1.getWinnerState = v2
    v1.setWinnerState = v3
    v1.isResettingPairedPlayback = if not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then nil else false
    v1.getDetectorsUnmounted = if not FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then nil else v4
    v1.setDetectorsUnmounted = if not FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then nil else v5
    v1.electionOptions = if not FFlagLuaAppSduiSearchResultsVideoPreview then nil else a4
    v1.isPaused = if not FFlagLuaAppVideoAutoplayPause then nil else false
    local u129 = setmetatable(v1, u135)

    if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
        function a1.onPlaybackReset(a1_2, a2)
            -- Line: 206
            -- upvalues: u129 (val), a1 (val)
            -- types: a1_2: string, a2: string?
            u129:_resetPairedPlayback(a1, a1_2, a2)
        end
    end

    if FFlagLuaAppOneByTwoHoverIdleAutoplay
        and a3 == ViewportVideoAutoplayMode.UserIntentWithSelectiveAutoplay then
        u129.playbackChangedConnection = a1.changed:connect(function(a1, a2)
            -- Line: 213
            -- upvalues: u129 (val), ViewportAutoplayVideoKeyAttribute (upval), u123 (upval), VideoEndReason (upval)
            -- upvalues: FFlagMobileGameJoinCardVideo (upval)
            -- types: a1: string?, a2: string?
            local instance = u129.getWinnerState(false).instance
            local Attribute = if not instance then
                nil
            else
                instance:GetAttribute(ViewportAutoplayVideoKeyAttribute)

            if a1 ~= nil then
                if Attribute ~= a1 then
                    u129.setWinnerState(u123)
                end

                return
            end

            if instance ~= nil then
                u129.setWinnerState(u123)
            end

            local v1 = true

            if a2 ~= VideoEndReason.TileClicked then
                v1 = true

                if a2 ~= VideoEndReason.ExperienceLaunched then
                    v1 = true

                    if a2 ~= VideoEndReason.AppBackgrounded then
                        v1 = FFlagMobileGameJoinCardVideo and a2 == VideoEndReason.OverlayTakeover
                    end
                end
            end

            if not v1 then
                u129:scheduleUpdateWinner("Y", nil, false)
                return
            end

            u129:_cancelPendingUpdate()
            u129:_cancelScrollUpdate()
        end)
    end

    return u129
end

function u135:isUserIntentWithSelectiveAutoplay() -- Line: 238; upvalues: ViewportVideoAutoplayMode (val)
    return self.mode == ViewportVideoAutoplayMode.UserIntentWithSelectiveAutoplay
end

function u135.setCandidateUserIntent(a1, a2, a3) -- Line: 245; types: a2: userdata, a3: boolean
    if not a1:isUserIntentWithSelectiveAutoplay() then
        return
    end

    if a3 then
        if a1.currentUserIntentCandidate == a2 then
            return
        end

        a1.currentUserIntentCandidate = a2

        if a1.isScrolling then
            a1:_scheduleScrollUpdate()
            return
        end

        a1:scheduleUpdateWinner("Y", nil, false)

        return
    end

    if a1.currentUserIntentCandidate ~= a2 then
        return
    end

    a1.currentUserIntentCandidate = nil

    if a1.isScrolling then
        a1:_scheduleScrollUpdate()
        return
    end

    a1:scheduleUpdateWinner("Y", nil, false)
end

function u135.clearUserIntentCandidate(a1) -- Line: 273
    a1.currentUserIntentCandidate = nil
end

function u135.requestWinnerPlayback(a1, a2, a3)
    -- Line: 278
    -- upvalues: ViewportAutoplayVideoKeyAttribute (val)
    -- types: a2: userdata, a3: function
    local v1 = a1.getWinnerState(false)

    if v1.instance ~= a2 then
        return
    end

    if not a1:isUserIntentWithSelectiveAutoplay() then
        a3(v1.shouldUseDwell)
        return
    end

    if v1.isUserIntentWinner then
        a3(false)
        return
    end

    local Attribute = a2:GetAttribute(ViewportAutoplayVideoKeyAttribute)

    if typeof(Attribute) == "string"
        and not a1.playedVideoKeys[Attribute]
        and a1.coordinator.playingVideoKey == nil then
        a3(false)
    end
end

function u135.onVideoCompleted(a1, a2)
    -- Line: 308
    -- upvalues: ViewportAutoplayVideoKeyAttribute (val), VideoEndReason (val)
    -- types: a2: userdata
    if not a1:isUserIntentWithSelectiveAutoplay() then
        return
    end

    local Attribute = a2:GetAttribute(ViewportAutoplayVideoKeyAttribute)

    if typeof(Attribute) == "string"
        and a1.coordinator.playingVideoKey == Attribute
        and a1.currentUserIntentCandidate ~= a2 then
        a1.playedVideoKeys[Attribute] = true
        a1.coordinator:reset(VideoEndReason.Completed)
    end
end

function u135.getAdsPlaybackCoordinator(a1) -- Line: 326
    local adsPlaybackCoordinatorInfo = a1.adsPlaybackCoordinatorInfo

    if adsPlaybackCoordinatorInfo then
        return adsPlaybackCoordinatorInfo.coordinator
    end

    return nil
end

function u135.getWinnerStateForCoordinator(a1, a2) -- Line: 333
    local adsPlaybackCoordinatorInfo = a1.adsPlaybackCoordinatorInfo

    if adsPlaybackCoordinatorInfo and adsPlaybackCoordinatorInfo.coordinator == a2 then
        return adsPlaybackCoordinatorInfo.getWinnerState
    end

    return a1.getWinnerState
end

function u135.completeAdsPlayback(a1, a2, a3)
    -- Line: 342
    -- upvalues: VideoEndReason (val)
    -- types: a2: userdata, a3: string
    local adsPlaybackCoordinatorInfo = a1.adsPlaybackCoordinatorInfo

    if not adsPlaybackCoordinatorInfo then
        return
    end

    adsPlaybackCoordinatorInfo.completedVideoKeys[a3] = true
    adsPlaybackCoordinatorInfo.handedOffInstances[a2] = true

    if adsPlaybackCoordinatorInfo.getWinnerState(false).instance == a2 then
        adsPlaybackCoordinatorInfo.coordinator:reset(VideoEndReason.Completed)
        adsPlaybackCoordinatorInfo.setWinnerState({shouldUseDwell = false})
    end
end

function u135:_consumeAdsHandoff(a2) -- Line: 360; types: a2: userdata
    local adsPlaybackCoordinatorInfo = self.adsPlaybackCoordinatorInfo

    if adsPlaybackCoordinatorInfo and adsPlaybackCoordinatorInfo.handedOffInstances[a2] then
        adsPlaybackCoordinatorInfo.handedOffInstances[a2] = nil
        return true
    end

    return false
end

function u135.hasCompletedAdsPlayback(a1, a2) -- Line: 373; types: a2: string
    local adsPlaybackCoordinatorInfo = a1.adsPlaybackCoordinatorInfo
    local v1 = false

    if adsPlaybackCoordinatorInfo ~= nil then
        v1 = adsPlaybackCoordinatorInfo.completedVideoKeys[a2] == true
    end

    return v1
end

function u135.attachAdsPlaybackCoordinator(a1, a2, a3)
    -- Line: 381
    -- upvalues: Signals (val), u123 (val), winnerStateEquals (val)
    -- types: a3: string
    if a1.adsPlaybackCoordinatorInfo then
        return
    end

    local v1, v2 = Signals.createSignal(u123, winnerStateEquals)
    a1.adsPlaybackCoordinatorInfo = {
        coordinator = a2,
        candidateTag = a3,
        getWinnerState = v1,
        setWinnerState = v2,
        completedVideoKeys = {},
        handedOffInstances = setmetatable(
            {},
            {__mode = "k"}
        ),
    }

    function a2.onPlaybackReset(a1_2, a2_2)
        -- Line: 399
        -- upvalues: a1 (val), a2 (val)
        -- types: a1_2: string, a2_2: string?
        a1:_resetPairedPlayback(a2, a1_2, a2_2)
    end
end

function u135:_hasUsableViewportBounds() -- Line: 404
    if not self.viewPortBounds then
        return false
    end

    local v1 = false

    if self.viewPortBounds.min.X < self.viewPortBounds.max.X then
        v1 = self.viewPortBounds.min.Y < self.viewPortBounds.max.Y
    end

    return v1
end

function u135:_getWinnerLineY(a2)
    -- Line: 413
    -- upvalues: FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx (val)
    -- types: a2: table
    local electionOptions = self.electionOptions
    local getWinnerLineOffsetPx = if not electionOptions then nil else electionOptions.getWinnerLineOffsetPx
    local current = if not self.feedScopeRef then nil else self.feedScopeRef.current

    return a2.min.Y
        + ((if not getWinnerLineOffsetPx then
            nil
        else
            if not current then nil else getWinnerLineOffsetPx(a2, current))
            or FIntLuaAppVideoAutoplayWinnerLineOffsetFromTopBarPx)
end

function u135:_getVisibilityBounds(a2) -- Line: 424; types: a2: table
    local v1
    local electionOptions = self.electionOptions
    local getVisibleTopY = if not electionOptions then nil else electionOptions.getVisibleTopY

    if (if not getVisibleTopY then nil else getVisibleTopY()) == nil then
        return a2
    end

    return {min = Vector2.new(a2.min.X, v1), max = a2.max}
end

function u135:_maybeScheduleInitialWinnerUpdate() -- Line: 440
    if self.getWinnerState(false).instance == nil and not self.isScrolling then
        if not self:_hasUsableViewportBounds() then
            return
        end

        self:scheduleUpdateWinner("Y", nil, true)
    end
end

function u135.onCandidateRegistered(a1, a2)
    -- Line: 456
    -- upvalues: FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (val), FFlagLuaAppOneByTwoHoverIdleAutoplay (val)
    -- upvalues: FFlagLuaAppVideoAutoplayFeedElection (val)
    -- types: a2: userdata
    if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback and a1:_consumeAdsHandoff(a2) then
        return
    end

    local current = if not a1.feedScopeRef then nil else a1.feedScopeRef.current

    if current and a2:IsDescendantOf(current) then
        if a1.isScrolling or not a1:_hasUsableViewportBounds() then
            return
        end

        if FFlagLuaAppOneByTwoHoverIdleAutoplay and a1:isUserIntentWithSelectiveAutoplay() then
            a1:scheduleUpdateWinner("Y", nil, false)
            return
        end

        if a1.coordinator.playingVideoKey ~= nil then
            return
        end

        if not FFlagLuaAppVideoAutoplayFeedElection then
            a1:scheduleUpdateWinner("Y", nil, true)
            return
        end

        if a1.getWinnerState(false).instance == nil then
            a1:_maybeScheduleInitialWinnerUpdate()
            return
        end

        if a1.pendingUpdateTask ~= nil then
            return
        end

        a1.pendingUpdateTask = task.defer(function() -- Line: 500; upvalues: a1 (val)
            a1.pendingUpdateTask = nil

            if a1.isScrolling or a1.coordinator.playingVideoKey ~= nil then
                return
            end

            a1:_updateWinner("Y", nil, true)
        end)
    end
end

function u135:forceScheduleInitialWinnerUpdate() -- Line: 517
    self:_cancelPendingUpdate()
    self:scheduleUpdateWinner("Y", nil, true)
end

function u135.setViewPortBounds(a1, a2)
    -- Line: 522
    -- upvalues: FFlagLuaAppOneByTwoHoverIdleAutoplay (val), VideoEndReason (val)
    -- upvalues: FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (val)
    -- types: a2: table
    a1.viewPortBounds = a2
    a1:_maybeScheduleInitialWinnerUpdate()

    local v1 = a1.getWinnerState(false)
    local instance = v1.instance

    if instance ~= nil and not a1.isScrolling and a1:_hasUsableViewportBounds() then
        local v2
        a1:_cancelPendingUpdate()

        local v3 = nil

        if not FFlagLuaAppOneByTwoHoverIdleAutoplay or not a1:isUserIntentWithSelectiveAutoplay() then
            v2 = a1:_selectWinner("Y", nil)
        else
            local v4, v5 = a1:_selectUserIntentOrAutoplayWinner("Y", nil)
            v2 = v4
            v3 = v5
        end

        local shouldUseDwell = v1.shouldUseDwell

        if v2 ~= instance then
            a1.coordinator:reset(VideoEndReason.ViewportResized)

            shouldUseDwell = true
        end

        local setWinnerState = a1.setWinnerState
        local v6 = {instance = v2, shouldUseDwell = shouldUseDwell}
        v6.isUserIntentWinner = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then
            nil
        else
            if not a1:isUserIntentWithSelectiveAutoplay() then nil else v3

        setWinnerState(v6)
    end

    if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
        a1:_refreshAdsWinnerForViewportChange()
    end
end

function u135.setWinnerLineOffsetFromTopBarPx(a1, a2)
    -- Line: 568
    -- upvalues: FFlagLuaAppSduiSearchResultsVideoPreview (val)
    -- types: a2: number
    if FFlagLuaAppSduiSearchResultsVideoPreview then
        return
    end

    a1.winnerLineOffsetFromTopBarPx = a2
end

function u135.setPaused(a1, a2)
    -- Line: 580
    -- upvalues: FFlagLuaAppVideoAutoplayPause (val), VideoEndReason (val)
    -- types: a2: boolean
    if not FFlagLuaAppVideoAutoplayPause or a2 == a1.isPaused then
        return
    end

    a1.isPaused = a2

    if a2 then
        a1:reset(VideoEndReason.ExitViewport)
        return
    end

    a1:forceScheduleInitialWinnerUpdate()
end

function u135.setSuppressDetectorsDuringScroll(a1, a2) -- Line: 596; types: a2: boolean
    a1.suppressDetectorsDuringScroll = a2
end

function u135.setFeedScopeRef(a1, a2) -- Line: 606; types: a2: table
    a1.feedScopeRef = a2
    a1:_maybeScheduleInitialWinnerUpdate()
end

function u135:_cancelPendingUpdate() -- Line: 612
    if self.pendingUpdateTask ~= nil then
        task.cancel(self.pendingUpdateTask)

        self.pendingUpdateTask = nil
    end
end

function u135:_cancelPendingAdsUpdate() -- Line: 620
    if self.pendingAdsUpdateTask ~= nil then
        task.cancel(self.pendingAdsUpdateTask)

        self.pendingAdsUpdateTask = nil
    end
end

function u135:_deferApplyAdsWinner() -- Line: 627; upvalues: VideoEndReason (val)
    self:_cancelPendingAdsUpdate()

    self.pendingAdsUpdateTask = task.defer(function() -- Line: 629; upvalues: self (val), VideoEndReason (upval)
        self.pendingAdsUpdateTask = nil

        if not self.isScrolling and self.adsPlaybackCoordinatorInfo then
            self:_applyAdsWinner(true, VideoEndReason.ExitViewport)
        end
    end)
end

function u135:_cancelScrollUpdate() -- Line: 640
    if self.scrollUpdateTask ~= nil then
        task.cancel(self.scrollUpdateTask)

        self.scrollUpdateTask = nil
    end
end

function u135:_scheduleScrollUpdate() -- Line: 648; upvalues: u118 (val)
    if self.scrollUpdateTask == nil
        and self.isScrolling
        and self:isUserIntentWithSelectiveAutoplay() then
        self.scrollUpdateTask = task.delay(
            u118 / 1000,
            function() -- Line: 653; upvalues: self (val)
                self.scrollUpdateTask = nil

                if not self.isScrolling then
                    return
                end

                self:_updateWinner("Y", nil, false)
            end
        )
    end
end

function u135.onScrollStart(a1)
    -- Line: 664
    -- upvalues: FFlagLuaAppOneByTwoHoverIdleAutoplay (val), FFlagLuaAppTileVideoKeepPlayingOnScroll (val)
    -- upvalues: FFlagLuaAppSuppressVideoDetectorDuringScroll (val)
    -- upvalues: FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (val), VideoEndReason (val)
    -- upvalues: FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (val)
    -- upvalues: FFlagLuaAppSuppressOneByTwoVideoDetectorDuringScroll (val)
    local adsPlaybackCoordinatorInfo
    a1:_cancelPendingUpdate()

    a1.isScrolling = true

    if FFlagLuaAppOneByTwoHoverIdleAutoplay and a1:isUserIntentWithSelectiveAutoplay() then
        return
    end

    if not FFlagLuaAppTileVideoKeepPlayingOnScroll then
        if not FFlagLuaAppSuppressVideoDetectorDuringScroll
            and not FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then
            a1.coordinator:reset(VideoEndReason.ScrollStart)
            a1.setWinnerState({shouldUseDwell = false})

            if not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
                return
            end

            a1:_resetAdsPlayback(VideoEndReason.ScrollStart)

            return
        end

        if not a1.suppressDetectorsDuringScroll then
            a1.coordinator:reset(VideoEndReason.ScrollStart)
            a1.setWinnerState({shouldUseDwell = false})

            if not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
                return
            end

            a1:_resetAdsPlayback(VideoEndReason.ScrollStart)

            return
        end
    end

    if FFlagLuaAppSuppressVideoDetectorDuringScroll then
        if a1.suppressDetectorsDuringScroll then
            a1.coordinator:cancelPendingDwells()

            adsPlaybackCoordinatorInfo = a1.adsPlaybackCoordinatorInfo

            if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback
                and FFlagLuaAppSuppressOneByTwoVideoDetectorDuringScroll
                and adsPlaybackCoordinatorInfo then
                adsPlaybackCoordinatorInfo.coordinator:cancelPendingDwells()
            end
        end
    elseif FFlagLuaAppSduiSuppressVideoDetectorDuringScroll and a1.suppressDetectorsDuringScroll then
        a1.coordinator:cancelPendingDwells()

        adsPlaybackCoordinatorInfo = a1.adsPlaybackCoordinatorInfo

        if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback
            and FFlagLuaAppSuppressOneByTwoVideoDetectorDuringScroll
            and adsPlaybackCoordinatorInfo then
            adsPlaybackCoordinatorInfo.coordinator:cancelPendingDwells()
        end
    end
end

function u135.onScrollSettled(a1, a2, a3, a4)
    -- Line: 707
    -- upvalues: FFlagLuaAppOneByTwoHoverIdleAutoplay (val), FFlagLuaAppTileVideoKeepPlayingOnScroll (val)
    -- upvalues: FFlagLuaAppSuppressVideoDetectorDuringScroll (val)
    -- upvalues: FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (val), VideoEndReason (val)
    -- upvalues: FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (val)
    -- types: a2: string, a3: number, a4: table?
    a1:_cancelPendingUpdate()

    a1.isScrolling = false

    if FFlagLuaAppOneByTwoHoverIdleAutoplay then
        a1:_cancelScrollUpdate()
    end

    if FFlagLuaAppOneByTwoHoverIdleAutoplay and a1:isUserIntentWithSelectiveAutoplay() then
        a1:_updateWinner(a2, a4, false)
        return
    end

    if not FFlagLuaAppTileVideoKeepPlayingOnScroll then
        if not FFlagLuaAppSuppressVideoDetectorDuringScroll
            and not FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then
            a1:_updateWinner(a2, a4, false)
            return
        end

        if not a1.suppressDetectorsDuringScroll then
            a1:_updateWinner(a2, a4, false)
            return
        end
    end

    local instance = a1.getWinnerState(false).instance
    local v1 = a1:_selectWinner(a2, a4)

    if not FFlagLuaAppSuppressVideoDetectorDuringScroll and not FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then
        if instance ~= v1 and instance ~= nil then
            a1.coordinator:reset(VideoEndReason.ScrollSettled)
        end

        a1.setWinnerState({shouldUseDwell = false, instance = v1})

        if not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
            return
        end

        a1:_applyAdsWinner(false, VideoEndReason.ScrollSettled)

        return
    end

    if a1.suppressDetectorsDuringScroll and v1 == nil and instance ~= nil then
        a1.pendingUpdateTask = task.defer(function()
            -- Line: 743
            -- upvalues: a1 (val), a2 (val), a4 (val), VideoEndReason (upval)
            -- upvalues: FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (upval)
            a1.pendingUpdateTask = nil

            if a1.isScrolling then
                return
            end

            local v1 = a1:_selectWinner(a2, a4)
            local instance = a1.getWinnerState(false).instance

            if v1 ~= instance and instance ~= nil then
                a1.coordinator:reset(VideoEndReason.ScrollSettled)
            end

            a1.setWinnerState({shouldUseDwell = false, instance = v1})

            if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
                a1:_applyAdsWinner(false, VideoEndReason.ScrollSettled)
            end
        end)
        return
    end

    if instance ~= v1 and instance ~= nil then
        a1.coordinator:reset(VideoEndReason.ScrollSettled)
    end

    a1.setWinnerState({shouldUseDwell = false, instance = v1})

    if not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
        return
    end

    a1:_applyAdsWinner(false, VideoEndReason.ScrollSettled)
end

function u135:_resetPairedPlayback(a2, a3, a4)
    -- Line: 776
    -- upvalues: VideoEndReason (val), FFlagMobileGameJoinCardVideo (val)
    -- types: a3: string, a4: string?
    local adsPlaybackCoordinatorInfo

    if self.isResettingPairedPlayback then
        return
    end

    if a3 ~= VideoEndReason.TileClicked and a3 ~= VideoEndReason.ExperienceLaunched then
        if FFlagMobileGameJoinCardVideo and a3 == VideoEndReason.OverlayTakeover then
            self.isResettingPairedPlayback = true
            self:_cancelPendingUpdate()
            self:_cancelPendingAdsUpdate()

            if a2 ~= self.coordinator then
                self.coordinator:reset(a3, nil, a4, nil)
            else
                adsPlaybackCoordinatorInfo = self.adsPlaybackCoordinatorInfo

                if adsPlaybackCoordinatorInfo then
                    adsPlaybackCoordinatorInfo.coordinator:reset(a3, nil, a4, nil)
                end
            end

            self.isResettingPairedPlayback = false

            return
        end

        return
    end

    self.isResettingPairedPlayback = true
    self:_cancelPendingUpdate()
    self:_cancelPendingAdsUpdate()

    if a2 ~= self.coordinator then
        self.coordinator:reset(a3, nil, a4, nil)
    else
        adsPlaybackCoordinatorInfo = self.adsPlaybackCoordinatorInfo

        if adsPlaybackCoordinatorInfo then
            adsPlaybackCoordinatorInfo.coordinator:reset(a3, nil, a4, nil)
        end
    end

    self.isResettingPairedPlayback = false
end

function u135:reset(a2)
    -- Line: 807
    -- upvalues: FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (val), FFlagLuaAppOneByTwoHoverIdleAutoplay (val)
    -- upvalues: FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (val)
    -- types: a2: string
    if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
        self:_resetOrganicPlayback(a2)
        self:_cancelPendingAdsUpdate()
        self:_resetAdsPlayback(a2)

        return
    end

    self:_cancelPendingUpdate()

    if FFlagLuaAppOneByTwoHoverIdleAutoplay then
        self:_cancelScrollUpdate()
    end

    self.isScrolling = false

    if FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then
        self.setDetectorsUnmounted(false)
    end

    self.coordinator:reset(a2)

    self.setWinnerState({
        shouldUseDwell = false,
        isUserIntentWinner = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then
            nil
        else
            if not self:isUserIntentWithSelectiveAutoplay() then nil else false,
    })
end

function u135:_resetOrganicPlayback(a2)
    -- Line: 833
    -- upvalues: FFlagLuaAppOneByTwoHoverIdleAutoplay (val), FFlagLuaAppSduiSuppressVideoDetectorDuringScroll (val)
    -- types: a2: string
    self:_cancelPendingUpdate()

    if FFlagLuaAppOneByTwoHoverIdleAutoplay then
        self:_cancelScrollUpdate()
    end

    self.isScrolling = false

    if FFlagLuaAppSduiSuppressVideoDetectorDuringScroll then
        self.setDetectorsUnmounted(false)
    end

    self.coordinator:reset(a2)

    self.setWinnerState({
        shouldUseDwell = false,
        isUserIntentWinner = if not FFlagLuaAppOneByTwoHoverIdleAutoplay then
            nil
        else
            if not self:isUserIntentWithSelectiveAutoplay() then nil else false,
    })
end

function u135.resetIfActiveInstance(a1, a2, a3)
    -- Line: 853
    -- upvalues: FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (val)
    -- types: a2: userdata, a3: string
    if a1.getWinnerState(false).instance == a2 then
        if not FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
            a1:reset(a3)
        else
            a1:_resetOrganicPlayback(a3)
        end

        a1:_maybeScheduleInitialWinnerUpdate()

        return
    end

    if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
        local adsPlaybackCoordinatorInfo = a1.adsPlaybackCoordinatorInfo

        if adsPlaybackCoordinatorInfo
            and adsPlaybackCoordinatorInfo.getWinnerState(false).instance == a2 then
            a1:_resetAdsPlayback(a3)

            if not a1.isScrolling and a1:_hasUsableViewportBounds() then
                a1:_deferApplyAdsWinner()
            end
        end
    end
end

function u135.onAdsCandidateRegistered(a1, a2) -- Line: 879; types: a2: userdata
    if not a1.adsPlaybackCoordinatorInfo then
        return
    end

    local current = if not a1.feedScopeRef then nil else a1.feedScopeRef.current

    if current and a2:IsDescendantOf(current) then
        if not a1.isScrolling and a1:_hasUsableViewportBounds() then
            a1:_deferApplyAdsWinner()
        end
    end
end

function u135:scheduleUpdateWinner(a2, a3, a4) -- Line: 899; types: a2: string, a3: table?, a4: boolean
    if self.pendingUpdateTask ~= nil then
        return
    end

    self.pendingUpdateTask = task.defer(function() -- Line: 909; upvalues: self (val), a2 (val), a3 (val), a4 (val)
        self.pendingUpdateTask = nil

        if self.isScrolling then
            return
        end

        self:_updateWinner(a2, a3, a4)
    end)
end

function u135:_updateWinner(a2, a3, a4)
    -- Line: 921
    -- upvalues: FFlagLuaAppOneByTwoHoverIdleAutoplay (val), ViewportAutoplayVideoKeyAttribute (val)
    -- upvalues: CollectionService (val), UserIntentModeAutoplayCandidateTag (val), VideoEndReason (val)
    -- upvalues: FFlagLuaAppVideoAutoplayFeedElection (val), FFlagLuaAppVideoAutoplayElectOnNewCandidate (val)
    -- upvalues: FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback (val)
    -- types: a2: string, a3: table?, a4: boolean
    if FFlagLuaAppOneByTwoHoverIdleAutoplay and self:isUserIntentWithSelectiveAutoplay() then
        local v1 = self.getWinnerState(false)
        local instance = v1.instance
        local v2, v3 = self:_selectUserIntentOrAutoplayWinner(a2, a3)

        if v2 == instance and v3 == v1.isUserIntentWinner then
            return
        end

        local playingVideoKey = self.coordinator.playingVideoKey
        local Attribute = if not v2 then nil else v2:GetAttribute(ViewportAutoplayVideoKeyAttribute)
        local Attribute_2 = if not instance then
            nil
        else
            instance:GetAttribute(ViewportAutoplayVideoKeyAttribute)

        if playingVideoKey ~= nil and Attribute ~= playingVideoKey then
            if v3 or Attribute_2 == playingVideoKey then
                local v4 = false

                if instance ~= nil then
                    v4 = CollectionService:HasTag(instance, UserIntentModeAutoplayCandidateTag)
                end

                self.coordinator:reset(if not v3 then if not instance then VideoEndReason.ExitViewport else if not v4 then VideoEndReason.Unhovered else if typeof(Attribute_2) ~= "string" then VideoEndReason.ExitViewport else if not self.playedVideoKeys[Attribute_2] then VideoEndReason.ExitViewport else VideoEndReason.Unhovered else VideoEndReason.HoverTakeover)
            end
        end

        self.setWinnerState({shouldUseDwell = false, instance = v2, isUserIntentWinner = v3})

        return
    end

    if not FFlagLuaAppVideoAutoplayFeedElection then
        self.setWinnerState({instance = self:_selectWinner(a2, a3), shouldUseDwell = a4})

        if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
            self:_applyAdsWinner(a4, VideoEndReason.ExitViewport)
        end

        return
    end

    local instance_2 = self.getWinnerState(false).instance
    local v5 = self:_selectWinner(a2, a3)

    if self.electOnNewCandidate then
        if instance_2 ~= nil and v5 ~= instance_2 then
            self.coordinator:reset(VideoEndReason.ExitViewport)
        end
    elseif FFlagLuaAppVideoAutoplayElectOnNewCandidate and instance_2 ~= nil and v5 ~= instance_2 then
        self.coordinator:reset(VideoEndReason.ExitViewport)
    end

    self.setWinnerState({instance = v5, shouldUseDwell = a4})

    if FFlagLuaAppVideoAutoplayOneByTwoConcurrentPlayback then
        self:_applyAdsWinner(a4, VideoEndReason.ExitViewport)
    end
end

function u135:_resetAdsPlayback(a2) -- Line: 992; types: a2: string
    local adsPlaybackCoordinatorInfo = self.adsPlaybackCoordinatorInfo

    if not adsPlaybackCoordinatorInfo then
        return
    end

    adsPlaybackCoordinatorInfo.coordinator:reset(a2)
    adsPlaybackCoordinatorInfo.setWinnerState({shouldUseDwell = false})
end

function u135:_refreshAdsWinnerForViewportChange() -- Line: 1002; upvalues: VideoEndReason (val)
    local adsPlaybackCoordinatorInfo = self.adsPlaybackCoordinatorInfo

    if adsPlaybackCoordinatorInfo and not self.isScrolling and self:_hasUsableViewportBounds() then
        local v1 = adsPlaybackCoordinatorInfo.getWinnerState(false)
        local v2 = self:_selectAdsWinner()
        local shouldUseDwell = v1.shouldUseDwell

        if v2 ~= v1.instance and v1.instance ~= nil then
            adsPlaybackCoordinatorInfo.coordinator:reset(VideoEndReason.ViewportResized)

            shouldUseDwell = true
        end

        adsPlaybackCoordinatorInfo.setWinnerState({instance = v2, shouldUseDwell = shouldUseDwell})
    end
end

function u135:_applyAdsWinner(a2, a3) -- Line: 1019; types: a2: boolean, a3: string
    local adsPlaybackCoordinatorInfo = self.adsPlaybackCoordinatorInfo

    if not adsPlaybackCoordinatorInfo then
        return
    end

    local instance = adsPlaybackCoordinatorInfo.getWinnerState(false).instance
    local v1 = self:_selectAdsWinner()

    if v1 ~= instance and instance ~= nil then
        adsPlaybackCoordinatorInfo.coordinator:reset(a3)
    end

    adsPlaybackCoordinatorInfo.setWinnerState({instance = v1, shouldUseDwell = a2})
end

function u135:_selectAdsWinner()
    -- Line: 1038
    -- upvalues: FFlagLuaAppVideoAutoplayPause (val), FFlagLuaAppSduiSearchResultsVideoPreview (val)
    -- upvalues: CollectionService (val), getIsInstanceVisible (val), FIntLuaAppOneByTwoTileVideoVisiblePercent (val)
    -- upvalues: ReadingOrderPosition (val), reportCandidateOverlap (val)
    local adsPlaybackCoordinatorInfo = self.adsPlaybackCoordinatorInfo
    local viewPortBounds = self.viewPortBounds
    local current = if not self.feedScopeRef then nil else self.feedScopeRef.current

    if adsPlaybackCoordinatorInfo and viewPortBounds and current then
        local X, v1, v2

        if FFlagLuaAppVideoAutoplayPause and self.isPaused then
            return nil
        end

        local v3 = if not FFlagLuaAppSduiSearchResultsVideoPreview then
            viewPortBounds.min.Y + self.winnerLineOffsetFromTopBarPx
        else
            self:_getWinnerLineY(viewPortBounds)
        local v4 = math.max(viewPortBounds.max.X - viewPortBounds.min.X, 1)
        local v5 = nil
        local v6 = (1 / 0)
        local v7 = (1 / 0)
        local v8 = false

        for i, j in CollectionService:GetTagged(adsPlaybackCoordinatorInfo.candidateTag) do
            if j:IsA("GuiObject") and j:IsDescendantOf(current) then
                v1 = if not FFlagLuaAppSduiSearchResultsVideoPreview then
                    viewPortBounds
                else
                    self:_getVisibilityBounds(viewPortBounds)

                if getIsInstanceVisible(j, v1, FIntLuaAppOneByTwoTileVideoVisiblePercent) then
                    X = j.AbsolutePosition.X
                    v1 = math.abs((if not FFlagLuaAppSduiSearchResultsVideoPreview then j.AbsolutePosition.Y + X / v4 * j.AbsoluteSize.Y else ReadingOrderPosition.get(j.AbsolutePosition.Y, X, j.AbsoluteSize.Y, v4)) - v3)
                    v2 = false

                    if v1 < v6 then
                        v2 = true
                    elseif v1 ~= v6 then
                        if v1 == v6 and X == v7 and not v8 and v5 then
                            v8 = true
                            reportCandidateOverlap(v5, j, X)
                        end
                    elseif X < v7 then
                        v2 = true
                    elseif v1 == v6 and X == v7 and not v8 and v5 then
                        v8 = true
                        reportCandidateOverlap(v5, j, X)
                    end

                    if v2 then
                        v6 = v1
                        v7 = X
                        v5 = j
                    end
                end
            end
        end

        return v5
    end

    return nil
end

function u135:_selectUserIntentOrAutoplayWinner(a2, a3)
    -- Line: 1108
    -- upvalues: FFlagLuaAppVideoAutoplayPause (val), UserIntentModeAutoplayCandidateTag (val)
    -- types: a2: string, a3: table?
    if FFlagLuaAppVideoAutoplayPause and self.isPaused then
        return nil, false
    end

    local v1 = self:_selectUserIntentWinner()

    if v1 then
        return v1, true
    end

    local playingVideoKey = self.coordinator.playingVideoKey

    if playingVideoKey ~= nil then
        return self:_selectCurrentIdleWinner(playingVideoKey), false
    end

    if not self.isScrolling then
        return (self:_selectWinner(a2, a3, UserIntentModeAutoplayCandidateTag, true)), false
    end

    return nil, false
end

function u135:_selectUserIntentWinner()
    -- Line: 1134
    -- upvalues: CollectionService (val), ViewportAutoplayCandidateTag (val)
    local currentUserIntentCandidate = self.currentUserIntentCandidate
    local current = if not self.feedScopeRef then nil else self.feedScopeRef.current

    if currentUserIntentCandidate ~= nil
        and current ~= nil
        and currentUserIntentCandidate:IsDescendantOf(current)
        and CollectionService:HasTag(currentUserIntentCandidate, ViewportAutoplayCandidateTag) then
        return currentUserIntentCandidate
    end

    return nil
end

function u135:_selectCurrentIdleWinner(a2)
    -- Line: 1150
    -- upvalues: CollectionService (val), UserIntentModeAutoplayCandidateTag (val)
    -- upvalues: ViewportAutoplayVideoKeyAttribute (val), getTileRowSpan (val)
    -- upvalues: FIntLuaAppOneByTwoTileVideoVisiblePercent (val), FIntLuaAppGameTileVideoVisiblePercent (val)
    -- upvalues: getIsInstanceVisible (val), FFlagLuaAppSduiSearchResultsVideoPreview (val)
    -- types: a2: string
    local current = if not self.feedScopeRef then nil else self.feedScopeRef.current
    local viewPortBounds = self.viewPortBounds

    if current ~= nil and viewPortBounds ~= nil then
        local v1, v2
        local v3, v4 = a2, self

        for i, j in CollectionService:GetTagged(UserIntentModeAutoplayCandidateTag) do
            if j:IsA("GuiObject")
                and j:GetAttribute(ViewportAutoplayVideoKeyAttribute) == v3
                and not v4.playedVideoKeys[v3]
                and j:IsDescendantOf(current) then
                v1 = if getTileRowSpan(j) ~= 2 then
                    FIntLuaAppGameTileVideoVisiblePercent
                else
                    FIntLuaAppOneByTwoTileVideoVisiblePercent
                v2 = if not FFlagLuaAppSduiSearchResultsVideoPreview then
                    viewPortBounds
                else
                    v4:_getVisibilityBounds(viewPortBounds)

                if getIsInstanceVisible(j, v2, v1) then
                    return j
                end
            end
        end

        return nil
    end

    return nil
end

function u135:_isCandidateEligibleForSelection(a2, a3)
    -- Line: 1192
    -- upvalues: ViewportAutoplayVideoKeyAttribute (val)
    -- types: a2: userdata, a3: boolean?
    if not a3 then
        return true
    end

    local Attribute = a2:GetAttribute(ViewportAutoplayVideoKeyAttribute)
    local v1 = false

    if typeof(Attribute) == "string" then
        v1 = not self.playedVideoKeys[Attribute]
    end

    return v1
end

function u135:_selectWinner(a2, a3, a4, a5)
    -- Line: 1207
    -- upvalues: FFlagLuaAppVideoAutoplayPause (val), FFlagLuaAppSduiSearchResultsVideoPreview (val), u112 (val)
    -- upvalues: reportCandidateOverlap (val), CollectionService (val), FFlagLuaAppOneByTwoHoverIdleAutoplay (val)
    -- upvalues: ViewportAutoplayCandidateTag (val), computeRowAnchorOverrides (val), getTileRowSpan (val)
    -- upvalues: FIntLuaAppOneByTwoTileVideoVisiblePercent (val), FIntLuaAppGameTileVideoVisiblePercent (val)
    -- upvalues: getIsInstanceVisible (val), findGridCell (val), getTopRowReadingOrderPositions (val)
    -- upvalues: resolveOneByOneHeight (val), getReadingOrderPositions (val), isTilePinnedLeft (val)
    -- upvalues: ReadingOrderPosition (val)
    -- types: a2: string, a3: table?, a4: string?, a5: boolean?
    local X, absoluteX, electionOptions, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
    local viewPortBounds = self.viewPortBounds

    if not viewPortBounds then
        return nil
    end

    if FFlagLuaAppVideoAutoplayPause and self.isPaused then
        return nil
    end

    local current = nil

    if a2 ~= "X" then
        if self.feedScopeRef then
            current = self.feedScopeRef.current
        end
    elseif a3 then
        current = a3.current
    elseif self.feedScopeRef then
        current = self.feedScopeRef.current
    end

    if not current then
        return nil
    end

    local u542 = if not FFlagLuaAppSduiSearchResultsVideoPreview then
        viewPortBounds.min.Y + self.winnerLineOffsetFromTopBarPx
    else
        self:_getWinnerLineY(viewPortBounds)
    local v13 = math.max(viewPortBounds.max.X - viewPortBounds.min.X, 1)
    local v14 = (viewPortBounds.max.Y - viewPortBounds.min.Y) * (u112 / 100)
    local u581 = nil
    local u586 = (1 / 0)
    local u591 = (1 / 0)
    local u445 = false

    local function shouldReplaceByLeftmostX(a1, a2)
        -- Line: 1247
        -- upvalues: u591 (ref), u445 (ref), u581 (ref), reportCandidateOverlap (upval)
        -- types: a1: number, a2: userdata
        if a1 < u591 then
            return true
        end

        if a1 == u591 and not u445 and u581 then
            u445 = true
            reportCandidateOverlap(u581, a2, a1)
        end

        return false
    end

    local function considerFoldXCandidate(a1, a2, a3)
        -- Line: 1257
        -- upvalues: u542 (val), u586 (ref), u591 (ref), u581 (ref), u445 (ref), reportCandidateOverlap (upval)
        -- types: a1: userdata, a2: number, a3: number
        local v1 = math.abs(a3 - u542)

        if v1 < u586 then
            u586 = v1
            u591 = a2
            u581 = a1

            return
        end

        if v1 == u586 then
            local v2

            if not (a2 < u591) then
                if a2 == u591 and not u445 and u581 then
                    u445 = true
                    reportCandidateOverlap(u581, a1, a2)
                end

                v2 = false
            else
                v2 = true
            end

            if v2 then
                u586 = v1
                u591 = a2
                u581 = a1
            end
        end
    end

    local Tagged = CollectionService:GetTagged(if not FFlagLuaAppOneByTwoHoverIdleAutoplay then ViewportAutoplayCandidateTag else if not a4 then ViewportAutoplayCandidateTag else a4)
    local v15 = {}
    local v16 = nil
    local v17 = nil
    local v18, v19 = self, a5

    for i, j in Tagged, v16, v17 do
        if j:IsA("GuiObject") and j:IsDescendantOf(current) then
            if not FFlagLuaAppOneByTwoHoverIdleAutoplay or v18:_isCandidateEligibleForSelection(j, v19) then
                table.insert(v15, j)
            end
        end
    end

    local v20 = computeRowAnchorOverrides(v15, v13)
    v17 = nil
    local v21 = nil

    for k, n in Tagged, v17, v21 do
        if n:IsA("GuiObject") and n:IsDescendantOf(current) then
            if not FFlagLuaAppOneByTwoHoverIdleAutoplay then
                v1 = if getTileRowSpan(n) ~= 2 then
                    FIntLuaAppGameTileVideoVisiblePercent
                else
                    FIntLuaAppOneByTwoTileVideoVisiblePercent
                v3 = if not FFlagLuaAppSduiSearchResultsVideoPreview then
                    viewPortBounds
                else
                    v18:_getVisibilityBounds(viewPortBounds)

                if getIsInstanceVisible(n, v3, v1) then
                    X = n.AbsolutePosition.X
                    v2 = getTileRowSpan(n)
                    v3 = v20[n]
                    electionOptions = v18.electionOptions
                    v4 = if not FFlagLuaAppSduiSearchResultsVideoPreview then
                        nil
                    else
                        if not electionOptions then
                            nil
                        else
                            if not electionOptions.scoreWideTilesByTopRow then
                                nil
                            else
                                findGridCell(n, current)
                    v5 = if not FFlagLuaAppSduiSearchResultsVideoPreview then
                        nil
                    else
                        if not v4 then nil else getTopRowReadingOrderPositions(v4, v13)

                    if v5 then
                        v7 = nil
                        v8 = nil

                        for i6, i7 in v5, v7, v8 do
                            absoluteX = i7.absoluteX
                            v11 = math.abs(i7.readingOrderPosition - u542)

                            if v11 < u586 then
                                u586 = v11
                                u591 = absoluteX
                                u581 = n
                            elseif v11 == u586 then
                                if not (absoluteX < u591) then
                                    if absoluteX == u591 and not u445 and u581 then
                                        u445 = true
                                        reportCandidateOverlap(u581, n, absoluteX)
                                    end

                                    v12 = false
                                else
                                    v12 = true
                                end

                                if v12 then
                                    u586 = v11
                                    u591 = absoluteX
                                    u581 = n
                                end
                            end
                        end
                    elseif v2 == 2 then
                        v6 = resolveOneByOneHeight(n, v2)
                        v7 = getReadingOrderPositions(n, X, v13, v2, v6)

                        if v3 ~= nil then
                            v7[if not isTilePinnedLeft(n) then v2 else 1] = v3
                        end

                        v9 = nil
                        v10 = nil

                        for m, i5 in v7, v9, v10 do
                            v11 = math.abs(i5 - u542)

                            if v11 < u586 then
                                u586 = v11
                                u591 = X
                                u581 = n
                            elseif v11 == u586 then
                                if not (X < u591) then
                                    if X == u591 and not u445 and u581 then
                                        u445 = true
                                        reportCandidateOverlap(u581, n, X)
                                    end

                                    v12 = false
                                else
                                    v12 = true
                                end

                                if v12 then
                                    u586 = v11
                                    u591 = X
                                    u581 = n
                                end
                            end
                        end
                    elseif v3 == nil then
                        v7 = math.abs((if not FFlagLuaAppSduiSearchResultsVideoPreview then n.AbsolutePosition.Y + X / v13 * n.AbsoluteSize.Y else ReadingOrderPosition.get(n.AbsolutePosition.Y, X, n.AbsoluteSize.Y, v13)) - u542)

                        if v7 < u586 then
                            u586 = v7
                            u591 = X
                            u581 = n
                        elseif v7 == u586 then
                            if not (X < u591) then
                                if X == u591 and not u445 and u581 then
                                    u445 = true
                                    reportCandidateOverlap(u581, n, X)
                                end

                                v8 = false
                            else
                                v8 = true
                            end

                            if v8 then
                                u586 = v7
                                u591 = X
                                u581 = n
                            end
                        end
                    else
                        v6 = math.abs(v3 - u542)

                        if v6 < u586 then
                            u586 = v6
                            u591 = X
                            u581 = n
                        elseif v6 == u586 then
                            if not (X < u591) then
                                if X == u591 and not u445 and u581 then
                                    u445 = true
                                    reportCandidateOverlap(u581, n, X)
                                end

                                v7 = false
                            else
                                v7 = true
                            end

                            if v7 then
                                u586 = v6
                                u591 = X
                                u581 = n
                            end
                        end
                    end
                end
            elseif v18:_isCandidateEligibleForSelection(n, v19) then
                v1 = if getTileRowSpan(n) ~= 2 then
                    FIntLuaAppGameTileVideoVisiblePercent
                else
                    FIntLuaAppOneByTwoTileVideoVisiblePercent
                v3 = if not FFlagLuaAppSduiSearchResultsVideoPreview then
                    viewPortBounds
                else
                    v18:_getVisibilityBounds(viewPortBounds)

                if getIsInstanceVisible(n, v3, v1) then
                    X = n.AbsolutePosition.X
                    v2 = getTileRowSpan(n)
                    v3 = v20[n]
                    electionOptions = v18.electionOptions
                    v4 = if not FFlagLuaAppSduiSearchResultsVideoPreview then
                        nil
                    else
                        if not electionOptions then
                            nil
                        else
                            if not electionOptions.scoreWideTilesByTopRow then
                                nil
                            else
                                findGridCell(n, current)
                    v5 = if not FFlagLuaAppSduiSearchResultsVideoPreview then
                        nil
                    else
                        if not v4 then nil else getTopRowReadingOrderPositions(v4, v13)

                    if v5 then
                        v7 = nil
                        v8 = nil

                        for i10, i11 in v5, v7, v8 do
                            absoluteX = i11.absoluteX
                            v11 = math.abs(i11.readingOrderPosition - u542)

                            if v11 < u586 then
                                u586 = v11
                                u591 = absoluteX
                                u581 = n
                            elseif v11 == u586 then
                                if not (absoluteX < u591) then
                                    if absoluteX == u591 and not u445 and u581 then
                                        u445 = true
                                        reportCandidateOverlap(u581, n, absoluteX)
                                    end

                                    v12 = false
                                else
                                    v12 = true
                                end

                                if v12 then
                                    u586 = v11
                                    u591 = absoluteX
                                    u581 = n
                                end
                            end
                        end
                    elseif v2 == 2 then
                        v6 = resolveOneByOneHeight(n, v2)
                        v7 = getReadingOrderPositions(n, X, v13, v2, v6)

                        if v3 ~= nil then
                            v7[if not isTilePinnedLeft(n) then v2 else 1] = v3
                        end

                        v9 = nil
                        v10 = nil

                        for i8, i9 in v7, v9, v10 do
                            v11 = math.abs(i9 - u542)

                            if v11 < u586 then
                                u586 = v11
                                u591 = X
                                u581 = n
                            elseif v11 == u586 then
                                if not (X < u591) then
                                    if X == u591 and not u445 and u581 then
                                        u445 = true
                                        reportCandidateOverlap(u581, n, X)
                                    end

                                    v12 = false
                                else
                                    v12 = true
                                end

                                if v12 then
                                    u586 = v11
                                    u591 = X
                                    u581 = n
                                end
                            end
                        end
                    elseif v3 == nil then
                        v7 = math.abs((if not FFlagLuaAppSduiSearchResultsVideoPreview then n.AbsolutePosition.Y + X / v13 * n.AbsoluteSize.Y else ReadingOrderPosition.get(n.AbsolutePosition.Y, X, n.AbsoluteSize.Y, v13)) - u542)

                        if v7 < u586 then
                            u586 = v7
                            u591 = X
                            u581 = n
                        elseif v7 == u586 then
                            if not (X < u591) then
                                if X == u591 and not u445 and u581 then
                                    u445 = true
                                    reportCandidateOverlap(u581, n, X)
                                end

                                v8 = false
                            else
                                v8 = true
                            end

                            if v8 then
                                u586 = v7
                                u591 = X
                                u581 = n
                            end
                        end
                    else
                        v6 = math.abs(v3 - u542)

                        if v6 < u586 then
                            u586 = v6
                            u591 = X
                            u581 = n
                        elseif v6 == u586 then
                            if not (X < u591) then
                                if X == u591 and not u445 and u581 then
                                    u445 = true
                                    reportCandidateOverlap(u581, n, X)
                                end

                                v7 = false
                            else
                                v7 = true
                            end

                            if v7 then
                                u586 = v6
                                u591 = X
                                u581 = n
                            end
                        end
                    end
                end
            end
        end
    end

    if v14 < u586 then
        return nil
    end

    return u581
end

return u135