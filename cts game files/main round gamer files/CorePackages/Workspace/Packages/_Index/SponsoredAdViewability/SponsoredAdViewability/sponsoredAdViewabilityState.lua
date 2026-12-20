-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SponsoredAdViewability.SponsoredAdViewability.sponsoredAdViewabilityState
-- Decompile time: 121.67 ms

require(script.Parent.calculateIntersectionRatio)
require(script.Parent.sponsoredAdViewabilityTypes)

local u10 = {0, 25, 50, 75, 100}
local u16 = {
    IabDisplayStandard = "IabDisplayStandard",
    IabDisplayLarge = "IabDisplayLarge",
    FullView = "FullView",
    IabVideoStandard = "IabVideoStandard",
    FullViewVideo = "FullViewVideo",
}

local function newBand(a1, a2) -- Line: 129; types: a1: number, a2: number?
    if a2 == nil then
        return {cumulativeMs = 0, maxContinuousMs = 0, threshold = a1}
    end

    return {
        pendingContinuity = false,
        cumulativeMs = 0,
        maxContinuousMs = 0,
        threshold = a1,
        currentContinuousMs = a2,
    }
end

local function recordClosedWindow(a1, a2) -- Line: 143; types: a1: table, a2: number
    a1.cumulativeMs = a1.cumulativeMs + a2

    if a1.maxContinuousMs < a2 then
        a1.maxContinuousMs = a2
    end

    a1.enteredAtMs = nil
end

local function closeWindow(a1, a2) -- Line: 151; types: a1: table, a2: number?
    local enteredAtMs = a1.enteredAtMs
    local currentContinuousMs = a1.currentContinuousMs

    if currentContinuousMs == nil then
        if enteredAtMs == nil then
            return
        end

        local v1 = assert(a2, "image band requires an end timestamp") - enteredAtMs
        a1.cumulativeMs = a1.cumulativeMs + v1

        if a1.maxContinuousMs < v1 then
            a1.maxContinuousMs = v1
        end

        a1.enteredAtMs = nil

        return
    end

    if enteredAtMs == nil and not a1.pendingContinuity then
        return
    end

    a1.cumulativeMs = a1.cumulativeMs + currentContinuousMs

    if a1.maxContinuousMs < currentContinuousMs then
        a1.maxContinuousMs = currentContinuousMs
    end

    a1.enteredAtMs = nil
    a1.currentContinuousMs = 0
    a1.pendingContinuity = false
end

local function updateBandTimer(a1, a2, a3) -- Line: 171; types: a1: table, a2: number, a3: number
    if a1.threshold <= a2 then
        if a1.enteredAtMs ~= nil then
            return
        end

        a1.enteredAtMs = a3

        return
    end

    local enteredAtMs = a1.enteredAtMs
    local currentContinuousMs = a1.currentContinuousMs

    if currentContinuousMs == nil then
        if enteredAtMs == nil then
            return
        end

        local v1 = assert(a3, "image band requires an end timestamp") - enteredAtMs
        a1.cumulativeMs = a1.cumulativeMs + v1

        if a1.maxContinuousMs < v1 then
            a1.maxContinuousMs = v1
        end

        a1.enteredAtMs = nil

        return
    end

    if enteredAtMs == nil and not a1.pendingContinuity then
        return
    end

    a1.cumulativeMs = a1.cumulativeMs + currentContinuousMs

    if a1.maxContinuousMs < currentContinuousMs then
        a1.maxContinuousMs = currentContinuousMs
    end

    a1.enteredAtMs = nil
    a1.currentContinuousMs = 0
    a1.pendingContinuity = false
end

local function durationAsOf(a1, a2) -- Line: 184; types: a1: table, a2: number?
    local cumulativeMs = a1.cumulativeMs
    local maxContinuousMs = a1.maxContinuousMs
    local enteredAtMs = a1.enteredAtMs
    local currentContinuousMs = a1.currentContinuousMs
    local v1 = nil

    if currentContinuousMs == nil then
        if enteredAtMs ~= nil then
            v1 = assert(a2, "image band requires the current timestamp") - enteredAtMs
        end
    elseif enteredAtMs ~= nil or a1.pendingContinuity then
        v1 = currentContinuousMs
    end

    if v1 ~= nil then
        cumulativeMs = cumulativeMs + v1

        if maxContinuousMs < v1 then
            maxContinuousMs = v1
        end
    end

    return cumulativeMs, maxContinuousMs
end

local function continuousVideoDurationAsOf(a1) -- Line: 205; types: a1: table
    if a1.enteredAtMs == nil then
        return 0
    end

    return a1.currentContinuousMs or 0
end

local function preserveVideoBandAcrossSourceChange(a1) -- Line: 212; types: a1: table
    if a1.enteredAtMs ~= nil then
        a1.enteredAtMs = nil
        a1.pendingContinuity = true
    end
end

local function copyGeometry(a1) -- Line: 219; types: a1: table
    return {
        adSize = a1.adSize,
        viewportBounds = {min = a1.viewportBounds.min, max = a1.viewportBounds.max},
    }
end

local function audioOn(a1) -- Line: 229
    local isPlaying = false

    if a1 ~= nil then
        isPlaying = a1.isPlaying and 0 < a1.audioLevel
    end

    return isPlaying
end

local function isNonnegativeInteger(a1) -- Line: 233
    local v1 = false

    if typeof(a1) == "number" then
        v1 = false

        if a1 >= 0 then
            v1 = a1 % 1 == 0
        end
    end

    return v1
end

local function isValidVideoPlaybackSnapshot(a1) -- Line: 237
    local playbackPositionMs = a1.playbackPositionMs
    local loopCount = a1.loopCount
    local endedCount = a1.endedCount
    local audioLevel = a1.audioLevel
    local videoLengthMs = a1.videoLengthMs
    local v1 = false

    if typeof(a1.isPlaying) == "boolean" then
        v1 = false

        if typeof(playbackPositionMs) == "number" then
            v1 = false

            if playbackPositionMs >= 0 then
                v1 = false

                if typeof(loopCount) == "number" then
                    v1 = false

                    if loopCount >= 0 then
                        v1 = loopCount % 1 == 0
                    end
                end

                if v1 then
                    if endedCount == nil then
                        v1 = false

                        if typeof(audioLevel) == "number" then
                            v1 = false

                            if audioLevel >= 0 then
                                v1 = false

                                if audioLevel <= 1 then
                                    v1 = true

                                    if videoLengthMs ~= nil then
                                        v1 = false

                                        if typeof(videoLengthMs) == "number" then
                                            v1 = videoLengthMs > 0
                                        end
                                    end
                                end
                            end
                        end
                    else
                        v1 = false

                        if typeof(endedCount) == "number" then
                            v1 = false

                            if endedCount >= 0 then
                                v1 = endedCount % 1 == 0
                            end
                        end

                        if v1 then
                            v1 = false

                            if typeof(audioLevel) == "number" then
                                v1 = false

                                if audioLevel >= 0 then
                                    v1 = false

                                    if audioLevel <= 1 then
                                        v1 = true

                                        if videoLengthMs ~= nil then
                                            v1 = false

                                            if typeof(videoLengthMs) == "number" then
                                                v1 = videoLengthMs > 0
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    return v1
end

local function realEstateOf(a1, a2) -- Line: 254; types: a1: number, a2: table?
    if a2 == nil then
        return 0
    end

    local viewportBounds = a2.viewportBounds
    local v1 = (viewportBounds.max.X - viewportBounds.min.X)
        * (viewportBounds.max.Y - viewportBounds.min.Y)

    if v1 <= 0 then
        return 0
    end

    return a1 * a2.adSize.X * a2.adSize.Y / v1
end

local u29 = {}
u29.__index = u29

function u29.new(a1, a2) -- Line: 304; upvalues: newBand (val), u29 (val); types: a1: number, a2: boolean
    local v1 = a2 == true
    return (setmetatable(
        {
            _lastRatio = 0,
            _lastRealEstate = 0,
            _percentWeightedSum = 0,
            _realEstateWeightedSum = 0,
            _visibleWeightedMs = 0,
            _pausedDurationMs = 0,
            _finalized = false,
            startTimestampMs = a1,
            _achieved = {},
            _band30 = newBand(0.3, if not v1 then nil else 0),
            _band50 = newBand(0.5, if not v1 then nil else 0),
            _band100 = newBand(1, if not v1 then nil else 0),
            _inGridBand50 = if not v1 then
                nil
            else
                {
                    threshold = 0.5,
                    currentContinuousMs = 0,
                    pendingContinuity = false,
                    cumulativeMs = 0,
                    maxContinuousMs = 0,
                },
            _fullscreenBand50 = if not v1 then
                nil
            else
                {
                    threshold = 0.5,
                    currentContinuousMs = 0,
                    pendingContinuity = false,
                    cumulativeMs = 0,
                    maxContinuousMs = 0,
                },
            _video = if not v1 then
                nil
            else
                {
                    cumulativePlaytimeMs = 0,
                    isFullscreen = false,
                    cumulativeAudioPlaybackMs = 0,
                    cumulative100PercentAudibleMs = 0,
                    maxAudioLevel = 0,
                    audioOnAtEvent = false,
                },
        },
        u29
    ))
end

function u29:_classifyDisplayOnce(a2) -- Line: 347; upvalues: u16 (val); types: a2: userdata
    if self._displayLabel ~= nil then
        return
    end

    local v1 = a2.X * a2.Y

    if v1 <= 0 then
        return
    end

    local IabDisplayLarge = if not (v1 > 242500) then u16.IabDisplayStandard else u16.IabDisplayLarge
    self._displayLabel = IabDisplayLarge
end

function u29:_tryFire(a2, a3, a4, a5, a6, a7)
    -- Line: 360
    -- upvalues: copyGeometry (val)
    -- types: a2: table, a3: string, a4: number, a5: table, a6: table, a7: number?
    local v1

    if self._achieved[a3] then
        return
    end

    local _video = self._video

    if _video ~= nil then
        v1 = (a7 or 1000) <= (a2.enteredAtMs ~= nil and a2.currentContinuousMs or 0)
    else
        local enteredAtMs = a2.enteredAtMs
        local v2 = false

        if enteredAtMs ~= nil then
            v2 = 1000 <= a4 - enteredAtMs
        end

        v1 = v2
    end

    if not v1 then
        return
    end

    local _band30 = self._band30
    local cumulativeMs = _band30.cumulativeMs
    local maxContinuousMs = _band30.maxContinuousMs
    local enteredAtMs_2 = _band30.enteredAtMs
    local currentContinuousMs = _band30.currentContinuousMs
    local v3 = nil

    if currentContinuousMs == nil then
        if enteredAtMs_2 ~= nil then
            v3 = assert(a4, "image band requires the current timestamp") - enteredAtMs_2
        end
    elseif enteredAtMs_2 ~= nil or _band30.pendingContinuity then
        v3 = currentContinuousMs
    end

    if v3 ~= nil then
        cumulativeMs = cumulativeMs + v3

        if maxContinuousMs < v3 then
            maxContinuousMs = v3
        end
    end

    local _band50 = self._band50
    local cumulativeMs_2 = _band50.cumulativeMs
    local maxContinuousMs_2 = _band50.maxContinuousMs
    local enteredAtMs_3 = _band50.enteredAtMs
    local currentContinuousMs_2 = _band50.currentContinuousMs
    local v4 = nil

    if currentContinuousMs_2 == nil then
        if enteredAtMs_3 ~= nil then
            v4 = assert(a4, "image band requires the current timestamp") - enteredAtMs_3
        end
    elseif enteredAtMs_3 ~= nil or _band50.pendingContinuity then
        v4 = currentContinuousMs_2
    end

    if v4 ~= nil then
        cumulativeMs_2 = cumulativeMs_2 + v4

        if maxContinuousMs_2 < v4 then
            maxContinuousMs_2 = v4
        end
    end

    local _band100 = self._band100
    local cumulativeMs_3 = _band100.cumulativeMs
    local maxContinuousMs_3 = _band100.maxContinuousMs
    local enteredAtMs_4 = _band100.enteredAtMs
    local currentContinuousMs_3 = _band100.currentContinuousMs
    local v5 = nil

    if currentContinuousMs_3 == nil then
        if enteredAtMs_4 ~= nil then
            v5 = assert(a4, "image band requires the current timestamp") - enteredAtMs_4
        end
    elseif enteredAtMs_4 ~= nil or _band100.pendingContinuity then
        v5 = currentContinuousMs_3
    end

    if v5 ~= nil then
        cumulativeMs_3 = cumulativeMs_3 + v5

        if maxContinuousMs_3 < v5 then
            maxContinuousMs_3 = v5
        end
    end

    local v6 = {
        milestoneLabel = a3,
        geometry = copyGeometry(a5),
        viewabilitySessionStartTimestampMs = self.startTimestampMs,
        cumulative30PercentInViewDurationMs = cumulativeMs,
        cumulative50PercentInViewDurationMs = cumulativeMs_2,
        cumulative100PercentInViewDurationMs = cumulativeMs_3,
        maxContinuous30PercentInViewDurationMs = maxContinuousMs,
        maxContinuous50PercentInViewDurationMs = maxContinuousMs_2,
        maxContinuous100PercentInViewDurationMs = maxContinuousMs_3,
    }

    if _video == nil then
        self._achieved[a3] = true
        table.insert(a6, v6)

        return
    end

    local _inGridBand50 = self._inGridBand50
    local _fullscreenBand50 = self._fullscreenBand50

    if _inGridBand50 ~= nil and _fullscreenBand50 ~= nil then
        v6.isFullScreen = _video.isFullscreen
        v6.videoLengthMs = _video.lengthMs
        v6.maxAudioLevel = _video.maxAudioLevel
        local cumulativeMs_4 = _inGridBand50.cumulativeMs
        local maxContinuousMs_4 = _inGridBand50.maxContinuousMs
        local enteredAtMs_5 = _inGridBand50.enteredAtMs
        local currentContinuousMs_4 = _inGridBand50.currentContinuousMs
        local v7 = nil

        if currentContinuousMs_4 == nil then
            if enteredAtMs_5 ~= nil then
                v7 = assert(nil, "image band requires the current timestamp") - enteredAtMs_5
            end
        elseif enteredAtMs_5 ~= nil or _inGridBand50.pendingContinuity then
            v7 = currentContinuousMs_4
        end

        if v7 ~= nil then
            cumulativeMs_4 = cumulativeMs_4 + v7

            if not (maxContinuousMs_4 < v7) then end
        end

        v6.cumulativeInGridViewDurationMs = cumulativeMs_4
        local cumulativeMs_5 = _fullscreenBand50.cumulativeMs
        local maxContinuousMs_5 = _fullscreenBand50.maxContinuousMs
        local enteredAtMs_6 = _fullscreenBand50.enteredAtMs
        local currentContinuousMs_5 = _fullscreenBand50.currentContinuousMs
        v7 = nil

        if currentContinuousMs_5 == nil then
            if enteredAtMs_6 ~= nil then
                v7 = assert(nil, "image band requires the current timestamp") - enteredAtMs_6
            end
        elseif enteredAtMs_6 ~= nil or _fullscreenBand50.pendingContinuity then
            v7 = currentContinuousMs_5
        end

        if v7 ~= nil then
            cumulativeMs_5 = cumulativeMs_5 + v7

            if not (maxContinuousMs_5 < v7) then end
        end

        v6.cumulativeFullScreenViewDurationMs = cumulativeMs_5
        self._achieved[a3] = true

        table.insert(a6, v6)
    end
end

function u29:_accumulate(a2, a3, a4) -- Line: 419; types: a2: number, a3: number, a4: table?
    local v1
    local _lastSampleMs = self._lastSampleMs

    if _lastSampleMs ~= nil and 0 < self._lastRatio then
        v1 = a2 - _lastSampleMs

        if v1 > 0 then
            self._percentWeightedSum = self._percentWeightedSum + self._lastRatio * v1
            self._realEstateWeightedSum = self._realEstateWeightedSum + self._lastRealEstate * v1
            self._visibleWeightedMs = self._visibleWeightedMs + v1
        end
    end

    self._lastSampleMs = a2
    self._lastRatio = a3

    if a4 ~= nil then
        local viewportBounds = a4.viewportBounds
        local v2 = (viewportBounds.max.X - viewportBounds.min.X)
            * (viewportBounds.max.Y - viewportBounds.min.Y)
        v1 = if not (v2 <= 0) then a3 * a4.adSize.X * a4.adSize.Y / v2 else 0
    else
        v1 = 0
    end

    self._lastRealEstate = v1

    if a3 > 0 then
        if self._minPercentSeen == nil or a3 < self._minPercentSeen then
            self._minPercentSeen = a3
        end

        if self._maxPercentSeen == nil or self._maxPercentSeen < a3 then
            self._maxPercentSeen = a3
        end
    end
end

local function updateVideoBand(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 449
    -- types: a1: table, a2: boolean, a3: boolean, a4: number, a5: number, a6: number, a7: number
    local v1

    if a1.pendingContinuity then
        if a3 and a1.threshold <= a5 then
            a1.pendingContinuity = false
            a1.enteredAtMs = a7
            local currentContinuousMs = a1.currentContinuousMs

            if a2 and currentContinuousMs ~= nil then
                a1.currentContinuousMs = currentContinuousMs + a6
                return
            end

            return
        end

        local enteredAtMs = a1.enteredAtMs
        local currentContinuousMs_2 = a1.currentContinuousMs

        if currentContinuousMs_2 == nil then
            if enteredAtMs == nil then
                return
            end

            v1 = assert(nil, "image band requires an end timestamp") - enteredAtMs
            a1.cumulativeMs = a1.cumulativeMs + v1

            if a1.maxContinuousMs < v1 then
                a1.maxContinuousMs = v1
            end

            a1.enteredAtMs = nil

            return
        end

        if enteredAtMs == nil and not a1.pendingContinuity then
            return
        end

        a1.cumulativeMs = a1.cumulativeMs + currentContinuousMs_2

        if a1.maxContinuousMs < currentContinuousMs_2 then
            a1.maxContinuousMs = currentContinuousMs_2
        end

        a1.enteredAtMs = nil
        a1.currentContinuousMs = 0
        a1.pendingContinuity = false

        return
    end

    if a2 and a1.threshold <= a5 then
        if a4 < a1.threshold then
            local enteredAtMs_2 = a1.enteredAtMs
            local currentContinuousMs_3 = a1.currentContinuousMs

            if currentContinuousMs_3 == nil then
                if enteredAtMs_2 ~= nil then
                    v1 = assert(nil, "image band requires an end timestamp") - enteredAtMs_2
                    a1.cumulativeMs = a1.cumulativeMs + v1

                    if a1.maxContinuousMs < v1 then
                        a1.maxContinuousMs = v1
                    end

                    a1.enteredAtMs = nil
                end
            elseif enteredAtMs_2 ~= nil or a1.pendingContinuity then
                a1.cumulativeMs = a1.cumulativeMs + currentContinuousMs_3

                if a1.maxContinuousMs < currentContinuousMs_3 then
                    a1.maxContinuousMs = currentContinuousMs_3
                end

                a1.enteredAtMs = nil
                a1.currentContinuousMs = 0
                a1.pendingContinuity = false
            end

            if a3 then
                a1.enteredAtMs = a7
            end

            return
        end

        if a1.enteredAtMs == nil then
            a1.enteredAtMs = a7
        end

        local currentContinuousMs_4 = a1.currentContinuousMs

        if currentContinuousMs_4 == nil then
            a1.enteredAtMs = nil
            a1.pendingContinuity = false

            return
        end

        a1.currentContinuousMs = currentContinuousMs_4 + a6

        if not a3 then
            local enteredAtMs_3 = a1.enteredAtMs
            local currentContinuousMs_5 = a1.currentContinuousMs

            if currentContinuousMs_5 ~= nil then
                if enteredAtMs_3 == nil and not a1.pendingContinuity then
                    return
                end

                a1.cumulativeMs = a1.cumulativeMs + currentContinuousMs_5

                if a1.maxContinuousMs < currentContinuousMs_5 then
                    a1.maxContinuousMs = currentContinuousMs_5
                end

                a1.enteredAtMs = nil
                a1.currentContinuousMs = 0
                a1.pendingContinuity = false

                return
            end

            if enteredAtMs_3 == nil then
                return
            end

            local v2 = assert(nil, "image band requires an end timestamp") - enteredAtMs_3
            a1.cumulativeMs = a1.cumulativeMs + v2

            if a1.maxContinuousMs < v2 then
                a1.maxContinuousMs = v2
            end

            a1.enteredAtMs = nil
        end

        return
    end

    local enteredAtMs_4 = a1.enteredAtMs
    local currentContinuousMs_6 = a1.currentContinuousMs

    if currentContinuousMs_6 == nil then
        if enteredAtMs_4 == nil then
            return
        end

        v1 = assert(nil, "image band requires an end timestamp") - enteredAtMs_4
        a1.cumulativeMs = a1.cumulativeMs + v1

        if a1.maxContinuousMs < v1 then
            a1.maxContinuousMs = v1
        end

        a1.enteredAtMs = nil

        return
    end

    if enteredAtMs_4 == nil and not a1.pendingContinuity then
        return
    end

    a1.cumulativeMs = a1.cumulativeMs + currentContinuousMs_6

    if a1.maxContinuousMs < currentContinuousMs_6 then
        a1.maxContinuousMs = currentContinuousMs_6
    end

    a1.enteredAtMs = nil
    a1.currentContinuousMs = 0
    a1.pendingContinuity = false
end

local function updateModeBand(a1, a2, a3, a4, a5, a6, a7, a8)
    -- Line: 500
    -- upvalues: updateVideoBand (val)
    -- types: a1: table, a2: boolean, a3: boolean, a4: boolean, a5: number, a6: number, a7: number, a8: number
    local v1 = a2 or a1.pendingContinuity == true
    updateVideoBand(a1, a3 and v1, a4 and v1, a5, a6, a7, a8)
end

local function observedVideoMovementMs(a1, a2, a3, a4, a5)
    -- Line: 522
    -- types: a1: number?, a2: number?, a3: number?, a4: number?, a5: number?
    if a1 ~= nil and a2 ~= nil and a3 ~= nil and a4 ~= nil then
        if a4 < a3 then
            return 0
        end

        local v1 = a4 - a3

        if v1 == 0 then
            return (math.max(0, a2 - a1))
        end

        if a5 ~= nil and not (a5 <= 0) then
            return (math.max(0, v1 * a5 + a2 - a1))
        end

        return 0
    end

    return 0
end

local function videoProgressPercent(a1, a2, a3) -- Line: 553; types: a1: boolean, a2: number?, a3: number
    if a1 then
        return 100
    end

    if a2 ~= nil and not (a2 <= 0) then
        return (math.clamp(a3 / a2 * 100, 0, 100))
    end

    return 0
end

function u29:_buildVideoProgressMilestone(a2, a3)
    -- Line: 567
    -- upvalues: copyGeometry (val)
    -- types: a2: number, a3: table
    local _video = self._video
    local _inGridBand50 = self._inGridBand50
    local _fullscreenBand50 = self._fullscreenBand50

    if _video ~= nil and _inGridBand50 ~= nil and _fullscreenBand50 ~= nil then
        local _band30 = self._band30
        local cumulativeMs = _band30.cumulativeMs
        local maxContinuousMs = _band30.maxContinuousMs
        local enteredAtMs = _band30.enteredAtMs
        local currentContinuousMs = _band30.currentContinuousMs
        local v1 = nil

        if currentContinuousMs == nil then
            if enteredAtMs ~= nil then
                v1 = assert(nil, "image band requires the current timestamp") - enteredAtMs
            end
        elseif enteredAtMs ~= nil or _band30.pendingContinuity then
            v1 = currentContinuousMs
        end

        if v1 ~= nil then
            cumulativeMs = cumulativeMs + v1

            if maxContinuousMs < v1 then
                maxContinuousMs = v1
            end
        end

        local _band50 = self._band50
        local cumulativeMs_2 = _band50.cumulativeMs
        local maxContinuousMs_2 = _band50.maxContinuousMs
        local enteredAtMs_2 = _band50.enteredAtMs
        local currentContinuousMs_2 = _band50.currentContinuousMs
        local v2 = nil

        if currentContinuousMs_2 == nil then
            if enteredAtMs_2 ~= nil then
                v2 = assert(nil, "image band requires the current timestamp") - enteredAtMs_2
            end
        elseif enteredAtMs_2 ~= nil or _band50.pendingContinuity then
            v2 = currentContinuousMs_2
        end

        if v2 ~= nil then
            cumulativeMs_2 = cumulativeMs_2 + v2

            if maxContinuousMs_2 < v2 then
                maxContinuousMs_2 = v2
            end
        end

        local _band100 = self._band100
        local cumulativeMs_3 = _band100.cumulativeMs
        local maxContinuousMs_3 = _band100.maxContinuousMs
        local enteredAtMs_3 = _band100.enteredAtMs
        local currentContinuousMs_3 = _band100.currentContinuousMs
        local v3 = nil

        if currentContinuousMs_3 == nil then
            if enteredAtMs_3 ~= nil then
                v3 = assert(nil, "image band requires the current timestamp") - enteredAtMs_3
            end
        elseif enteredAtMs_3 ~= nil or _band100.pendingContinuity then
            v3 = currentContinuousMs_3
        end

        if v3 ~= nil then
            cumulativeMs_3 = cumulativeMs_3 + v3

            if maxContinuousMs_3 < v3 then
                maxContinuousMs_3 = v3
            end
        end

        local cumulativeMs_4 = _inGridBand50.cumulativeMs
        local maxContinuousMs_4 = _inGridBand50.maxContinuousMs
        local enteredAtMs_4 = _inGridBand50.enteredAtMs
        local currentContinuousMs_4 = _inGridBand50.currentContinuousMs
        v3 = nil

        if currentContinuousMs_4 == nil then
            if enteredAtMs_4 ~= nil then
                v3 = assert(nil, "image band requires the current timestamp") - enteredAtMs_4
            end
        elseif enteredAtMs_4 ~= nil or _inGridBand50.pendingContinuity then
            v3 = currentContinuousMs_4
        end

        if v3 ~= nil then
            cumulativeMs_4 = cumulativeMs_4 + v3

            if not (maxContinuousMs_4 < v3) then end
        end

        local cumulativeMs_5 = _fullscreenBand50.cumulativeMs
        local maxContinuousMs_5 = _fullscreenBand50.maxContinuousMs
        local enteredAtMs_5 = _fullscreenBand50.enteredAtMs
        local currentContinuousMs_5 = _fullscreenBand50.currentContinuousMs
        local v4 = nil

        if currentContinuousMs_5 == nil then
            if enteredAtMs_5 ~= nil then
                v4 = assert(nil, "image band requires the current timestamp") - enteredAtMs_5
            end
        elseif enteredAtMs_5 ~= nil or _fullscreenBand50.pendingContinuity then
            v4 = currentContinuousMs_5
        end

        if v4 ~= nil then
            cumulativeMs_5 = cumulativeMs_5 + v4

            if not (maxContinuousMs_5 < v4) then end
        end

        return {
            geometry = copyGeometry(a3),
            viewabilitySessionStartTimestampMs = self.startTimestampMs,
            cumulative30PercentInViewDurationMs = cumulativeMs,
            cumulative50PercentInViewDurationMs = cumulativeMs_2,
            cumulative100PercentInViewDurationMs = cumulativeMs_3,
            maxContinuous30PercentInViewDurationMs = maxContinuousMs,
            maxContinuous50PercentInViewDurationMs = maxContinuousMs_2,
            maxContinuous100PercentInViewDurationMs = maxContinuousMs_3,
            videoProgress = a2,
            videoLengthMs = _video.lengthMs,
            videoCumulativePlaytimeMs = _video.cumulativePlaytimeMs,
            cumulativeAudioPlaybackDurationMs = _video.cumulativeAudioPlaybackMs,
            cumulative100PercentAudibleTimeMs = _video.cumulative100PercentAudibleMs,
            maxAudioLevel = _video.maxAudioLevel,
            audioOnAtEvent = _video.audioOnAtEvent,
            isFullScreen = _video.isFullscreen,
            cumulativeInGridViewDurationMs = cumulativeMs_4,
            cumulativeFullScreenViewDurationMs = cumulativeMs_5,
        }
    end

    return nil
end

function u29:_advanceVideo(a2, a3, a4, a5, a6, a7)
    -- Line: 606
    -- upvalues: isValidVideoPlaybackSnapshot (val), updateVideoBand (val), u10 (val)
    -- types: a2: number, a3: number, a4: number, a5: table?, a7: boolean
    local v1
    local v2 = {}

    if self._video ~= nil and self._inGridBand50 ~= nil and self._fullscreenBand50 ~= nil then
        local v3, v4
        local _video = self._video
        local _inGridBand50 = self._inGridBand50
        local _fullscreenBand50 = self._fullscreenBand50
        local lastSampleMs = _video.lastSampleMs
        local lastSnapshot = _video.lastSnapshot

        if a6 ~= nil and not isValidVideoPlaybackSnapshot(a6) then
            a6 = nil
        end

        _video.isFullscreen = a7
        local isPlaying = false

        if a6 ~= nil then
            isPlaying = a6.isPlaying and 0 < a6.audioLevel
        end

        _video.audioOnAtEvent = isPlaying

        if a6 ~= nil then
            local lengthMs_2, v5, v6, v7, v8, v9, v10, v11

            if a6.videoLengthMs ~= nil then
                _video.lengthMs = a6.videoLengthMs
            end

            local playbackPositionMs = a6.playbackPositionMs
            local loopCount = a6.loopCount
            v3 = a6.endedCount or 0
            v4 = if not lastSnapshot then nil else lastSnapshot.endedCount or 0
            local playbackPositionMs_2 = if not lastSnapshot then nil else lastSnapshot.playbackPositionMs
            local loopCount_2 = if not lastSnapshot then nil else lastSnapshot.loopCount
            local lengthMs = _video.lengthMs

            if playbackPositionMs_2 == nil
                or playbackPositionMs == nil
                or loopCount_2 == nil
                or loopCount == nil then
                v7 = 0
            elseif not (loopCount < loopCount_2) then
                v8 = loopCount - loopCount_2
                v7 = if v8 == 0 then
                    math.max(0, playbackPositionMs - playbackPositionMs_2)
                else
                    if lengthMs == nil then
                        0
                    else
                        if not (lengthMs <= 0) then
                            math.max(0, v8 * lengthMs + playbackPositionMs - playbackPositionMs_2)
                        else
                            0
            else
                v7 = 0
            end

            local v12 = false

            if lastSnapshot ~= nil then
                v12 = lastSnapshot.loopCount < loopCount
            end

            local v13 = false

            if v4 ~= nil then
                v13 = v3 < v4
            end

            local v14 = false

            if v4 ~= nil then
                v14 = not v13 and v4 < v3
            end

            v8 = v12 or v14
            local isPlaying_2 = false

            if lastSnapshot ~= nil then
                isPlaying_2 = lastSnapshot.isPlaying
            end

            local isPlaying_3 = a6.isPlaying
            local v15 = isPlaying_2

            if v15 then
                v15 = false

                if v7 > 0 then
                    v15 = not v13 and (isPlaying_3 or v14)
                end
            end

            local v16 = 0

            if lastSampleMs ~= nil then
                v16 = a2 - lastSampleMs
            end

            local v17 = if not v15 then 0 else math.min(v16, v7)
            local v18 = v14 and v15 and a5 ~= nil
            local v19 = isPlaying_3 or v18
            local v20 = {self._band30, self._band50, self._band100}
            local v21 = nil

            for i, j in v20, nil, v21 do
                updateVideoBand(j, v15, v19, a3, a4, v17, a2)
            end

            local v22 = not a7 or _inGridBand50.pendingContinuity == true
            updateVideoBand(_inGridBand50, v15 and v22, v19 and v22, a3, a4, v17, a2)

            v20 = a7 or _fullscreenBand50.pendingContinuity == true
            updateVideoBand(_fullscreenBand50, v15 and v20, v19 and v20, a3, a4, v17, a2)

            if v15 then
                _video.cumulativePlaytimeMs = _video.cumulativePlaytimeMs + v17

                if lastSnapshot ~= nil then
                    local isPlaying_4 = false

                    if lastSnapshot ~= nil then
                        isPlaying_4 = lastSnapshot.isPlaying and 0 < lastSnapshot.audioLevel
                    end

                    if isPlaying_4 then
                        local isPlaying_5 = false

                        if a6 ~= nil then
                            isPlaying_5 = a6.isPlaying and 0 < a6.audioLevel
                        end

                        if isPlaying_5 or v14 then
                            _video.cumulativeAudioPlaybackMs = _video.cumulativeAudioPlaybackMs + v17
                            _video.maxAudioLevel = math.max(_video.maxAudioLevel, lastSnapshot.audioLevel, a6.audioLevel)

                            if a3 >= 1 and a4 >= 1 then
                                _video.cumulative100PercentAudibleMs = _video.cumulative100PercentAudibleMs
                                    + v17
                            end
                        end
                    end
                end
            end

            if v15 then
                if a5 == nil then
                    v6 = a2
                else
                    lengthMs_2 = _video.lengthMs
                    v20 = if v8 then
                        100
                    else
                        if lengthMs_2 == nil then
                            0
                        else
                            if not (lengthMs_2 <= 0) then
                                math.clamp(playbackPositionMs / lengthMs_2 * 100, 0, 100)
                            else
                                0
                    v21 = nil
                    v9 = nil
                    v11, v5, v6 = a5, self, a2

                    for k, n in u10, v21, v9 do
                        if _video.highestProgress == nil then
                            if n <= v20 then
                                v10 = v5:_buildVideoProgressMilestone(n, v11)

                                if v10 ~= nil then
                                    _video.highestProgress = n
                                    table.insert(v2, v10)
                                end
                            end
                        elseif _video.highestProgress < n and n <= v20 then
                            v10 = v5:_buildVideoProgressMilestone(n, v11)

                            if v10 ~= nil then
                                _video.highestProgress = n
                                table.insert(v2, v10)
                            end
                        end
                    end
                end
            elseif not v8 or a5 == nil then
                v6 = a2
            else
                lengthMs_2 = _video.lengthMs
                v20 = if v8 then
                    100
                else
                    if lengthMs_2 == nil then
                        0
                    else
                        if not (lengthMs_2 <= 0) then
                            math.clamp(playbackPositionMs / lengthMs_2 * 100, 0, 100)
                        else
                            0
                v21 = nil
                v9 = nil
                v11, v5, v6 = a5, self, a2

                for m, i5 in u10, v21, v9 do
                    if _video.highestProgress == nil then
                        if i5 <= v20 then
                            v10 = v5:_buildVideoProgressMilestone(i5, v11)

                            if v10 ~= nil then
                                _video.highestProgress = i5
                                table.insert(v2, v10)
                            end
                        end
                    elseif _video.highestProgress < i5 and i5 <= v20 then
                        v10 = v5:_buildVideoProgressMilestone(i5, v11)

                        if v10 ~= nil then
                            _video.highestProgress = i5
                            table.insert(v2, v10)
                        end
                    end
                end
            end

            _video.lastSampleMs = v6
            _video.lastSnapshot = a6

            return v2, v15 and isPlaying_3 and not v14, v18
        end

        local _band30 = self._band30

        if not _band30.pendingContinuity then
            local enteredAtMs_2 = _band30.enteredAtMs
            local currentContinuousMs_2 = _band30.currentContinuousMs

            if currentContinuousMs_2 == nil then
                if enteredAtMs_2 ~= nil then
                    v4 = assert(nil, "image band requires an end timestamp") - enteredAtMs_2
                    _band30.cumulativeMs = _band30.cumulativeMs + v4

                    if _band30.maxContinuousMs < v4 then
                        _band30.maxContinuousMs = v4
                    end

                    _band30.enteredAtMs = nil
                end
            elseif enteredAtMs_2 ~= nil or _band30.pendingContinuity then
                _band30.cumulativeMs = _band30.cumulativeMs + currentContinuousMs_2

                if _band30.maxContinuousMs < currentContinuousMs_2 then
                    _band30.maxContinuousMs = currentContinuousMs_2
                end

                _band30.enteredAtMs = nil
                _band30.currentContinuousMs = 0
                _band30.pendingContinuity = false
            end
        else
            local enteredAtMs = _band30.enteredAtMs
            local currentContinuousMs = _band30.currentContinuousMs

            if currentContinuousMs == nil then
                if enteredAtMs ~= nil then
                    v4 = assert(nil, "image band requires an end timestamp") - enteredAtMs
                    _band30.cumulativeMs = _band30.cumulativeMs + v4

                    if _band30.maxContinuousMs < v4 then
                        _band30.maxContinuousMs = v4
                    end

                    _band30.enteredAtMs = nil
                end
            elseif enteredAtMs ~= nil or _band30.pendingContinuity then
                _band30.cumulativeMs = _band30.cumulativeMs + currentContinuousMs

                if _band30.maxContinuousMs < currentContinuousMs then
                    _band30.maxContinuousMs = currentContinuousMs
                end

                _band30.enteredAtMs = nil
                _band30.currentContinuousMs = 0
                _band30.pendingContinuity = false
            end
        end

        local _band50 = self._band50

        if not _band50.pendingContinuity then
            local enteredAtMs_4 = _band50.enteredAtMs
            local currentContinuousMs_4 = _band50.currentContinuousMs

            if currentContinuousMs_4 == nil then
                if enteredAtMs_4 ~= nil then
                    v4 = assert(nil, "image band requires an end timestamp") - enteredAtMs_4
                    _band50.cumulativeMs = _band50.cumulativeMs + v4

                    if _band50.maxContinuousMs < v4 then
                        _band50.maxContinuousMs = v4
                    end

                    _band50.enteredAtMs = nil
                end
            elseif enteredAtMs_4 ~= nil or _band50.pendingContinuity then
                _band50.cumulativeMs = _band50.cumulativeMs + currentContinuousMs_4

                if _band50.maxContinuousMs < currentContinuousMs_4 then
                    _band50.maxContinuousMs = currentContinuousMs_4
                end

                _band50.enteredAtMs = nil
                _band50.currentContinuousMs = 0
                _band50.pendingContinuity = false
            end
        else
            local enteredAtMs_3 = _band50.enteredAtMs
            local currentContinuousMs_3 = _band50.currentContinuousMs

            if currentContinuousMs_3 == nil then
                if enteredAtMs_3 ~= nil then
                    v4 = assert(nil, "image band requires an end timestamp") - enteredAtMs_3
                    _band50.cumulativeMs = _band50.cumulativeMs + v4

                    if _band50.maxContinuousMs < v4 then
                        _band50.maxContinuousMs = v4
                    end

                    _band50.enteredAtMs = nil
                end
            elseif enteredAtMs_3 ~= nil or _band50.pendingContinuity then
                _band50.cumulativeMs = _band50.cumulativeMs + currentContinuousMs_3

                if _band50.maxContinuousMs < currentContinuousMs_3 then
                    _band50.maxContinuousMs = currentContinuousMs_3
                end

                _band50.enteredAtMs = nil
                _band50.currentContinuousMs = 0
                _band50.pendingContinuity = false
            end
        end

        local _band100 = self._band100

        if not _band100.pendingContinuity then
            local enteredAtMs_6 = _band100.enteredAtMs
            local currentContinuousMs_6 = _band100.currentContinuousMs

            if currentContinuousMs_6 == nil then
                if enteredAtMs_6 ~= nil then
                    v4 = assert(nil, "image band requires an end timestamp") - enteredAtMs_6
                    _band100.cumulativeMs = _band100.cumulativeMs + v4

                    if _band100.maxContinuousMs < v4 then
                        _band100.maxContinuousMs = v4
                    end

                    _band100.enteredAtMs = nil
                end
            elseif enteredAtMs_6 ~= nil or _band100.pendingContinuity then
                _band100.cumulativeMs = _band100.cumulativeMs + currentContinuousMs_6

                if _band100.maxContinuousMs < currentContinuousMs_6 then
                    _band100.maxContinuousMs = currentContinuousMs_6
                end

                _band100.enteredAtMs = nil
                _band100.currentContinuousMs = 0
                _band100.pendingContinuity = false
            end
        else
            local enteredAtMs_5 = _band100.enteredAtMs
            local currentContinuousMs_5 = _band100.currentContinuousMs

            if currentContinuousMs_5 == nil then
                if enteredAtMs_5 ~= nil then
                    v4 = assert(nil, "image band requires an end timestamp") - enteredAtMs_5
                    _band100.cumulativeMs = _band100.cumulativeMs + v4

                    if _band100.maxContinuousMs < v4 then
                        _band100.maxContinuousMs = v4
                    end

                    _band100.enteredAtMs = nil
                end
            elseif enteredAtMs_5 ~= nil or _band100.pendingContinuity then
                _band100.cumulativeMs = _band100.cumulativeMs + currentContinuousMs_5

                if _band100.maxContinuousMs < currentContinuousMs_5 then
                    _band100.maxContinuousMs = currentContinuousMs_5
                end

                _band100.enteredAtMs = nil
                _band100.currentContinuousMs = 0
                _band100.pendingContinuity = false
            end
        end

        if not _inGridBand50.pendingContinuity then
            local enteredAtMs_8 = _inGridBand50.enteredAtMs
            local currentContinuousMs_8 = _inGridBand50.currentContinuousMs

            if currentContinuousMs_8 == nil then
                if enteredAtMs_8 ~= nil then
                    v3 = assert(nil, "image band requires an end timestamp") - enteredAtMs_8
                    _inGridBand50.cumulativeMs = _inGridBand50.cumulativeMs + v3

                    if _inGridBand50.maxContinuousMs < v3 then
                        _inGridBand50.maxContinuousMs = v3
                    end

                    _inGridBand50.enteredAtMs = nil
                end
            elseif enteredAtMs_8 ~= nil or _inGridBand50.pendingContinuity then
                _inGridBand50.cumulativeMs = _inGridBand50.cumulativeMs + currentContinuousMs_8

                if _inGridBand50.maxContinuousMs < currentContinuousMs_8 then
                    _inGridBand50.maxContinuousMs = currentContinuousMs_8
                end

                _inGridBand50.enteredAtMs = nil
                _inGridBand50.currentContinuousMs = 0
                _inGridBand50.pendingContinuity = false
            end
        else
            local enteredAtMs_7 = _inGridBand50.enteredAtMs
            local currentContinuousMs_7 = _inGridBand50.currentContinuousMs

            if currentContinuousMs_7 == nil then
                if enteredAtMs_7 ~= nil then
                    v3 = assert(nil, "image band requires an end timestamp") - enteredAtMs_7
                    _inGridBand50.cumulativeMs = _inGridBand50.cumulativeMs + v3

                    if _inGridBand50.maxContinuousMs < v3 then
                        _inGridBand50.maxContinuousMs = v3
                    end

                    _inGridBand50.enteredAtMs = nil
                end
            elseif enteredAtMs_7 ~= nil or _inGridBand50.pendingContinuity then
                _inGridBand50.cumulativeMs = _inGridBand50.cumulativeMs + currentContinuousMs_7

                if _inGridBand50.maxContinuousMs < currentContinuousMs_7 then
                    _inGridBand50.maxContinuousMs = currentContinuousMs_7
                end

                _inGridBand50.enteredAtMs = nil
                _inGridBand50.currentContinuousMs = 0
                _inGridBand50.pendingContinuity = false
            end
        end

        if not _fullscreenBand50.pendingContinuity then
            local enteredAtMs_10 = _fullscreenBand50.enteredAtMs
            local currentContinuousMs_10 = _fullscreenBand50.currentContinuousMs

            if currentContinuousMs_10 == nil then
                if enteredAtMs_10 ~= nil then
                    v3 = assert(nil, "image band requires an end timestamp") - enteredAtMs_10
                    _fullscreenBand50.cumulativeMs = _fullscreenBand50.cumulativeMs + v3

                    if _fullscreenBand50.maxContinuousMs < v3 then
                        _fullscreenBand50.maxContinuousMs = v3
                    end

                    _fullscreenBand50.enteredAtMs = nil
                end
            elseif enteredAtMs_10 ~= nil or _fullscreenBand50.pendingContinuity then
                _fullscreenBand50.cumulativeMs = _fullscreenBand50.cumulativeMs + currentContinuousMs_10

                if _fullscreenBand50.maxContinuousMs < currentContinuousMs_10 then
                    _fullscreenBand50.maxContinuousMs = currentContinuousMs_10
                end

                _fullscreenBand50.enteredAtMs = nil
                _fullscreenBand50.currentContinuousMs = 0
                _fullscreenBand50.pendingContinuity = false
            end
        else
            local enteredAtMs_9 = _fullscreenBand50.enteredAtMs
            local currentContinuousMs_9 = _fullscreenBand50.currentContinuousMs

            if currentContinuousMs_9 == nil then
                if enteredAtMs_9 ~= nil then
                    v3 = assert(nil, "image band requires an end timestamp") - enteredAtMs_9
                    _fullscreenBand50.cumulativeMs = _fullscreenBand50.cumulativeMs + v3

                    if _fullscreenBand50.maxContinuousMs < v3 then
                        _fullscreenBand50.maxContinuousMs = v3
                    end

                    _fullscreenBand50.enteredAtMs = nil
                end
            elseif enteredAtMs_9 ~= nil or _fullscreenBand50.pendingContinuity then
                _fullscreenBand50.cumulativeMs = _fullscreenBand50.cumulativeMs + currentContinuousMs_9

                if _fullscreenBand50.maxContinuousMs < currentContinuousMs_9 then
                    _fullscreenBand50.maxContinuousMs = currentContinuousMs_9
                end

                _fullscreenBand50.enteredAtMs = nil
                _fullscreenBand50.currentContinuousMs = 0
                _fullscreenBand50.pendingContinuity = false
            end
        end

        _video.lastSampleMs = a2
        _video.lastSnapshot = nil

        return v2, false, false
    end

    local _band30_2 = self._band30
    local enteredAtMs_11 = _band30_2.enteredAtMs
    local currentContinuousMs_11 = _band30_2.currentContinuousMs

    if currentContinuousMs_11 == nil then
        if enteredAtMs_11 ~= nil then
            v1 = assert(nil, "image band requires an end timestamp") - enteredAtMs_11
            _band30_2.cumulativeMs = _band30_2.cumulativeMs + v1

            if _band30_2.maxContinuousMs < v1 then
                _band30_2.maxContinuousMs = v1
            end

            _band30_2.enteredAtMs = nil
        end
    elseif enteredAtMs_11 ~= nil or _band30_2.pendingContinuity then
        _band30_2.cumulativeMs = _band30_2.cumulativeMs + currentContinuousMs_11

        if _band30_2.maxContinuousMs < currentContinuousMs_11 then
            _band30_2.maxContinuousMs = currentContinuousMs_11
        end

        _band30_2.enteredAtMs = nil
        _band30_2.currentContinuousMs = 0
        _band30_2.pendingContinuity = false
    end

    local _band50_2 = self._band50
    local enteredAtMs_12 = _band50_2.enteredAtMs
    local currentContinuousMs_12 = _band50_2.currentContinuousMs

    if currentContinuousMs_12 == nil then
        if enteredAtMs_12 ~= nil then
            v1 = assert(nil, "image band requires an end timestamp") - enteredAtMs_12
            _band50_2.cumulativeMs = _band50_2.cumulativeMs + v1

            if _band50_2.maxContinuousMs < v1 then
                _band50_2.maxContinuousMs = v1
            end

            _band50_2.enteredAtMs = nil
        end
    elseif enteredAtMs_12 ~= nil or _band50_2.pendingContinuity then
        _band50_2.cumulativeMs = _band50_2.cumulativeMs + currentContinuousMs_12

        if _band50_2.maxContinuousMs < currentContinuousMs_12 then
            _band50_2.maxContinuousMs = currentContinuousMs_12
        end

        _band50_2.enteredAtMs = nil
        _band50_2.currentContinuousMs = 0
        _band50_2.pendingContinuity = false
    end

    local _band100_2 = self._band100
    local enteredAtMs_13 = _band100_2.enteredAtMs
    local currentContinuousMs_13 = _band100_2.currentContinuousMs

    if currentContinuousMs_13 == nil then
        if enteredAtMs_13 ~= nil then
            v1 = assert(nil, "image band requires an end timestamp") - enteredAtMs_13
            _band100_2.cumulativeMs = _band100_2.cumulativeMs + v1

            if _band100_2.maxContinuousMs < v1 then
                _band100_2.maxContinuousMs = v1
            end

            _band100_2.enteredAtMs = nil
        end
    elseif enteredAtMs_13 ~= nil or _band100_2.pendingContinuity then
        _band100_2.cumulativeMs = _band100_2.cumulativeMs + currentContinuousMs_13

        if _band100_2.maxContinuousMs < currentContinuousMs_13 then
            _band100_2.maxContinuousMs = currentContinuousMs_13
        end

        _band100_2.enteredAtMs = nil
        _band100_2.currentContinuousMs = 0
        _band100_2.pendingContinuity = false
    end

    return v2, false, false
end

function u29.transitionVideoSource(a1, a2, a3) -- Line: 735; types: a2: number, a3: boolean?
    local _video = a1._video
    local _inGridBand50 = a1._inGridBand50
    local _fullscreenBand50 = a1._fullscreenBand50

    if not a1._finalized
        and a1._pausedAtMs == nil
        and _video ~= nil
        and _inGridBand50 ~= nil
        and _fullscreenBand50 ~= nil then
        local v1, v2, v3, v4
        local v5 = math.max(a2, _video.lastSampleMs or a1.startTimestampMs)

        if not a3 then
            local currentContinuousMs, enteredAtMs_5, v6
            v3 = {a1._band30, a1._band50, a1._band100}
            local v7 = nil
            v4 = nil
            v2, v1 = a3, a1

            for i, j in v3, v7, v4 do
                enteredAtMs_5 = j.enteredAtMs
                currentContinuousMs = j.currentContinuousMs

                if currentContinuousMs == nil then
                    if enteredAtMs_5 ~= nil then
                        v6 = assert(nil, "image band requires an end timestamp") - enteredAtMs_5
                        j.cumulativeMs = j.cumulativeMs + v6

                        if j.maxContinuousMs < v6 then
                            j.maxContinuousMs = v6
                        end

                        j.enteredAtMs = nil
                    end
                elseif enteredAtMs_5 ~= nil or j.pendingContinuity then
                    j.cumulativeMs = j.cumulativeMs + currentContinuousMs

                    if j.maxContinuousMs < currentContinuousMs then
                        j.maxContinuousMs = currentContinuousMs
                    end

                    j.enteredAtMs = nil
                    j.currentContinuousMs = 0
                    j.pendingContinuity = false
                end
            end

            local enteredAtMs_3 = _inGridBand50.enteredAtMs
            local currentContinuousMs_4 = _inGridBand50.currentContinuousMs

            if currentContinuousMs_4 == nil then
                if enteredAtMs_3 ~= nil then
                    v4 = assert(nil, "image band requires an end timestamp") - enteredAtMs_3
                    _inGridBand50.cumulativeMs = _inGridBand50.cumulativeMs + v4

                    if _inGridBand50.maxContinuousMs < v4 then
                        _inGridBand50.maxContinuousMs = v4
                    end

                    _inGridBand50.enteredAtMs = nil
                end
            elseif enteredAtMs_3 ~= nil or _inGridBand50.pendingContinuity then
                _inGridBand50.cumulativeMs = _inGridBand50.cumulativeMs + currentContinuousMs_4

                if _inGridBand50.maxContinuousMs < currentContinuousMs_4 then
                    _inGridBand50.maxContinuousMs = currentContinuousMs_4
                end

                _inGridBand50.enteredAtMs = nil
                _inGridBand50.currentContinuousMs = 0
                _inGridBand50.pendingContinuity = false
            end

            local enteredAtMs_4 = _fullscreenBand50.enteredAtMs
            local currentContinuousMs_5 = _fullscreenBand50.currentContinuousMs

            if currentContinuousMs_5 == nil then
                if enteredAtMs_4 ~= nil then
                    v4 = assert(nil, "image band requires an end timestamp") - enteredAtMs_4
                    _fullscreenBand50.cumulativeMs = _fullscreenBand50.cumulativeMs + v4

                    if _fullscreenBand50.maxContinuousMs < v4 then
                        _fullscreenBand50.maxContinuousMs = v4
                    end

                    _fullscreenBand50.enteredAtMs = nil
                end
            elseif enteredAtMs_4 ~= nil or _fullscreenBand50.pendingContinuity then
                _fullscreenBand50.cumulativeMs = _fullscreenBand50.cumulativeMs + currentContinuousMs_5

                if _fullscreenBand50.maxContinuousMs < currentContinuousMs_5 then
                    _fullscreenBand50.maxContinuousMs = currentContinuousMs_5
                end

                _fullscreenBand50.enteredAtMs = nil
                _fullscreenBand50.currentContinuousMs = 0
                _fullscreenBand50.pendingContinuity = false
            end
        else
            v3 = {a1._band30, a1._band50, a1._band100}
            v4 = nil

            for k, n in v3, nil, v4 do
                if n.enteredAtMs ~= nil then
                    n.enteredAtMs = nil
                    n.pendingContinuity = true
                end
            end

            if not _video.isFullscreen then
                if _inGridBand50.enteredAtMs ~= nil then
                    _inGridBand50.enteredAtMs = nil
                    _inGridBand50.pendingContinuity = true
                end

                local enteredAtMs_2 = _fullscreenBand50.enteredAtMs
                local currentContinuousMs_3 = _fullscreenBand50.currentContinuousMs

                if currentContinuousMs_3 == nil then
                    if enteredAtMs_2 ~= nil then
                        v4 = assert(nil, "image band requires an end timestamp") - enteredAtMs_2
                        _fullscreenBand50.cumulativeMs = _fullscreenBand50.cumulativeMs + v4

                        if _fullscreenBand50.maxContinuousMs < v4 then
                            _fullscreenBand50.maxContinuousMs = v4
                        end

                        _fullscreenBand50.enteredAtMs = nil
                    end
                elseif enteredAtMs_2 ~= nil or _fullscreenBand50.pendingContinuity then
                    _fullscreenBand50.cumulativeMs = _fullscreenBand50.cumulativeMs + currentContinuousMs_3

                    if _fullscreenBand50.maxContinuousMs < currentContinuousMs_3 then
                        _fullscreenBand50.maxContinuousMs = currentContinuousMs_3
                    end

                    _fullscreenBand50.enteredAtMs = nil
                    _fullscreenBand50.currentContinuousMs = 0
                    _fullscreenBand50.pendingContinuity = false
                end
            else
                local enteredAtMs = _inGridBand50.enteredAtMs
                local currentContinuousMs_2 = _inGridBand50.currentContinuousMs

                if currentContinuousMs_2 == nil then
                    if enteredAtMs ~= nil then
                        v4 = assert(nil, "image band requires an end timestamp") - enteredAtMs
                        _inGridBand50.cumulativeMs = _inGridBand50.cumulativeMs + v4

                        if _inGridBand50.maxContinuousMs < v4 then
                            _inGridBand50.maxContinuousMs = v4
                        end

                        _inGridBand50.enteredAtMs = nil
                    end
                elseif enteredAtMs ~= nil or _inGridBand50.pendingContinuity then
                    _inGridBand50.cumulativeMs = _inGridBand50.cumulativeMs + currentContinuousMs_2

                    if _inGridBand50.maxContinuousMs < currentContinuousMs_2 then
                        _inGridBand50.maxContinuousMs = currentContinuousMs_2
                    end

                    _inGridBand50.enteredAtMs = nil
                    _inGridBand50.currentContinuousMs = 0
                    _inGridBand50.pendingContinuity = false
                end

                if _fullscreenBand50.enteredAtMs ~= nil then
                    _fullscreenBand50.enteredAtMs = nil
                    _fullscreenBand50.pendingContinuity = true
                end
            end

            v2 = a3
        end

        if not v2 then
            _video.lastSampleMs = nil
            _video.lastSnapshot = nil
        end

        _video.audioOnAtEvent = false
        v1._lastSampleMs = v5
        v1._lastRatio = 0
        v1._lastRealEstate = 0
    end
end

function u29.pause(a1, a2) -- Line: 777; types: a2: number
    local _band100, _band100_2, _band30, _band30_2, _band50, _band50_2, _fullscreenBand50, _inGridBand50,
        _lastSampleMs, _lastSampleMs_2, _video, currentContinuousMs, currentContinuousMs_2, currentContinuousMs_3,
        currentContinuousMs_4, currentContinuousMs_5, currentContinuousMs_6, currentContinuousMs_7,
        currentContinuousMs_8, enteredAtMs, enteredAtMs_2, enteredAtMs_3, enteredAtMs_4, enteredAtMs_5, enteredAtMs_6,
        enteredAtMs_7, enteredAtMs_8, v1, v2, v3, v4, v5
    local dispatch = 0

    while true do
        if dispatch < 60 then
            if dispatch < 30 then
                if dispatch < 15 then
                    if dispatch < 7 then
                        if dispatch < 3 then
                            if dispatch < 1 then
                                dispatch = if a1._video ~= nil then 2 else 1
                            else
                                v2 = not (dispatch < 2)
                                dispatch = 3
                            end
                        elseif dispatch < 5 then
                            dispatch = if dispatch < 4 then
                                if not v2 then 10 else 4
                            else
                                if a1._finalized then 6 else 5
                        else
                            if not (dispatch < 6) then
                                return
                            end

                            dispatch = if a1._pausedAtMs == nil then 7 else 6
                        end
                    elseif dispatch < 11 then
                        if dispatch < 9 then
                            if dispatch < 8 then
                                _lastSampleMs = a1._lastSampleMs
                                dispatch = if _lastSampleMs then 9 else 8
                            else
                                _lastSampleMs = a1.startTimestampMs
                                dispatch = 9
                            end
                        elseif dispatch < 10 then
                            v1 = math.max(a2, _lastSampleMs)
                            dispatch = 19
                        else
                            assert(not a1._finalized, "pause called after finalize")

                            dispatch = if a1._pausedAtMs == nil then 12 else 11
                        end
                    elseif dispatch < 13 then
                        v3 = not (dispatch < 12)
                        dispatch = 13
                    elseif dispatch < 14 then
                        assert(v3, "pause called while already paused")

                        _lastSampleMs_2 = a1._lastSampleMs
                        dispatch = if _lastSampleMs_2 then 15 else 14
                    else
                        _lastSampleMs_2 = a1.startTimestampMs
                        dispatch = 15
                    end
                elseif dispatch < 22 then
                    if dispatch < 18 then
                        if dispatch < 16 then
                            dispatch = if _lastSampleMs_2 <= a2 then 17 else 16
                        else
                            v3 = not (dispatch < 17)
                            dispatch = 18
                        end
                    elseif dispatch < 20 then
                        if dispatch < 19 then
                            assert(v3, "pause timestamp precedes the last sample")

                            v1 = a2
                            dispatch = 19
                        else
                            a1:_accumulate(v1, 0, nil)

                            dispatch = if not v2 then 83 else 20
                        end
                    elseif dispatch < 21 then
                        _video = a1._video
                        _band30 = a1._band30
                        enteredAtMs = _band30.enteredAtMs
                        currentContinuousMs = _band30.currentContinuousMs
                        dispatch = if currentContinuousMs == nil then 27 else 21
                    else
                        dispatch = if enteredAtMs ~= nil then 24 else 22
                    end
                elseif dispatch < 26 then
                    if dispatch < 24 then
                        dispatch = if dispatch < 23 then
                            if _band30.pendingContinuity then 24 else 23
                        else
                            32
                    elseif dispatch < 25 then
                        _band30.cumulativeMs = _band30.cumulativeMs + currentContinuousMs
                        dispatch = if not (_band30.maxContinuousMs < currentContinuousMs) then 26 else 25
                    else
                        _band30.maxContinuousMs = currentContinuousMs
                        dispatch = 26
                    end
                elseif dispatch < 28 then
                    if dispatch < 27 then
                        _band30.enteredAtMs = nil
                        _band30.currentContinuousMs = 0
                        _band30.pendingContinuity = false
                        dispatch = 32
                    else
                        dispatch = if enteredAtMs ~= nil then 29 else 28
                    end
                elseif dispatch < 29 then
                    dispatch = 32
                else
                    v4 = assert(nil, "image band requires an end timestamp") - enteredAtMs
                    _band30.cumulativeMs = _band30.cumulativeMs + v4
                    dispatch = if not (_band30.maxContinuousMs < v4) then 31 else 30
                end
            elseif dispatch < 45 then
                if dispatch < 37 then
                    if dispatch < 33 then
                        if dispatch < 31 then
                            _band30.maxContinuousMs = v4
                            dispatch = 31
                        elseif dispatch < 32 then
                            _band30.enteredAtMs = nil
                            dispatch = 32
                        else
                            _band50 = a1._band50
                            enteredAtMs_2 = _band50.enteredAtMs
                            currentContinuousMs_2 = _band50.currentContinuousMs
                            dispatch = if currentContinuousMs_2 == nil then 39 else 33
                        end
                    elseif dispatch < 35 then
                        dispatch = if dispatch < 34 then
                            if enteredAtMs_2 ~= nil then 36 else 34
                        else
                            if _band50.pendingContinuity then 36 else 35
                    elseif dispatch < 36 then
                        dispatch = 44
                    else
                        _band50.cumulativeMs = _band50.cumulativeMs + currentContinuousMs_2
                        dispatch = if not (_band50.maxContinuousMs < currentContinuousMs_2) then 38 else 37
                    end
                elseif dispatch < 41 then
                    if not (dispatch < 39) then
                        dispatch = if dispatch < 40 then if enteredAtMs_2 ~= nil then 41 else 40 else 44
                    elseif dispatch < 38 then
                        _band50.maxContinuousMs = currentContinuousMs_2
                        dispatch = 38
                    else
                        _band50.enteredAtMs = nil
                        _band50.currentContinuousMs = 0
                        _band50.pendingContinuity = false
                        dispatch = 44
                    end
                elseif dispatch < 43 then
                    if dispatch < 42 then
                        v4 = assert(nil, "image band requires an end timestamp") - enteredAtMs_2
                        _band50.cumulativeMs = _band50.cumulativeMs + v4
                        dispatch = if not (_band50.maxContinuousMs < v4) then 43 else 42
                    else
                        _band50.maxContinuousMs = v4
                        dispatch = 43
                    end
                elseif dispatch < 44 then
                    _band50.enteredAtMs = nil
                    dispatch = 44
                else
                    _band100 = a1._band100
                    enteredAtMs_3 = _band100.enteredAtMs
                    currentContinuousMs_3 = _band100.currentContinuousMs
                    dispatch = if currentContinuousMs_3 == nil then 51 else 45
                end
            elseif dispatch < 52 then
                if dispatch < 48 then
                    dispatch = if dispatch < 46 then
                        if enteredAtMs_3 ~= nil then 48 else 46
                    else
                        if dispatch < 47 then if _band100.pendingContinuity then 48 else 47 else 56
                elseif dispatch < 50 then
                    if dispatch < 49 then
                        _band100.cumulativeMs = _band100.cumulativeMs + currentContinuousMs_3
                        dispatch = if not (_band100.maxContinuousMs < currentContinuousMs_3) then 50 else 49
                    else
                        _band100.maxContinuousMs = currentContinuousMs_3
                        dispatch = 50
                    end
                elseif dispatch < 51 then
                    _band100.enteredAtMs = nil
                    _band100.currentContinuousMs = 0
                    _band100.pendingContinuity = false
                    dispatch = 56
                else
                    dispatch = if enteredAtMs_3 ~= nil then 53 else 52
                end
            elseif dispatch < 56 then
                if dispatch < 54 then
                    if dispatch < 53 then
                        dispatch = 56
                    else
                        v4 = assert(nil, "image band requires an end timestamp") - enteredAtMs_3
                        _band100.cumulativeMs = _band100.cumulativeMs + v4
                        dispatch = if not (_band100.maxContinuousMs < v4) then 55 else 54
                    end
                elseif dispatch < 55 then
                    _band100.maxContinuousMs = v4
                    dispatch = 55
                else
                    _band100.enteredAtMs = nil
                    dispatch = 56
                end
            elseif not (dispatch < 58) then
                dispatch = if dispatch < 59 then
                    if enteredAtMs_4 ~= nil then 61 else 59
                else
                    if _inGridBand50.pendingContinuity then 61 else 60
            elseif dispatch < 57 then
                _inGridBand50 = a1._inGridBand50
                _fullscreenBand50 = a1._fullscreenBand50
                dispatch = if _inGridBand50 == nil then 69 else 57
            else
                enteredAtMs_4 = _inGridBand50.enteredAtMs
                currentContinuousMs_4 = _inGridBand50.currentContinuousMs
                dispatch = if currentContinuousMs_4 == nil then 64 else 58
            end
        elseif dispatch < 90 then
            if dispatch < 75 then
                if dispatch < 67 then
                    if dispatch < 63 then
                        if dispatch < 61 then
                            dispatch = 69
                        elseif dispatch < 62 then
                            _inGridBand50.cumulativeMs = _inGridBand50.cumulativeMs + currentContinuousMs_4
                            dispatch = if not (_inGridBand50.maxContinuousMs < currentContinuousMs_4) then
                                63
                            else
                                62
                        else
                            _inGridBand50.maxContinuousMs = currentContinuousMs_4
                            dispatch = 63
                        end
                    elseif dispatch < 65 then
                        if dispatch < 64 then
                            _inGridBand50.enteredAtMs = nil
                            _inGridBand50.currentContinuousMs = 0
                            _inGridBand50.pendingContinuity = false
                            dispatch = 69
                        else
                            dispatch = if enteredAtMs_4 ~= nil then 66 else 65
                        end
                    elseif dispatch < 66 then
                        dispatch = 69
                    else
                        v5 = assert(nil, "image band requires an end timestamp") - enteredAtMs_4
                        _inGridBand50.cumulativeMs = _inGridBand50.cumulativeMs + v5
                        dispatch = if not (_inGridBand50.maxContinuousMs < v5) then 68 else 67
                    end
                elseif dispatch < 71 then
                    if dispatch < 69 then
                        if dispatch < 68 then
                            _inGridBand50.maxContinuousMs = v5
                            dispatch = 68
                        else
                            _inGridBand50.enteredAtMs = nil
                            dispatch = 69
                        end
                    elseif dispatch < 70 then
                        dispatch = if _fullscreenBand50 == nil then 82 else 70
                    else
                        enteredAtMs_5 = _fullscreenBand50.enteredAtMs
                        currentContinuousMs_5 = _fullscreenBand50.currentContinuousMs
                        dispatch = if currentContinuousMs_5 == nil then 77 else 71
                    end
                elseif dispatch < 73 then
                    dispatch = if dispatch < 72 then
                        if enteredAtMs_5 ~= nil then 74 else 72
                    else
                        if _fullscreenBand50.pendingContinuity then 74 else 73
                elseif dispatch < 74 then
                    dispatch = 82
                else
                    _fullscreenBand50.cumulativeMs = _fullscreenBand50.cumulativeMs + currentContinuousMs_5
                    dispatch = if not (_fullscreenBand50.maxContinuousMs < currentContinuousMs_5) then
                        76
                    else
                        75
                end
            elseif dispatch < 82 then
                if dispatch < 78 then
                    if dispatch < 76 then
                        _fullscreenBand50.maxContinuousMs = currentContinuousMs_5
                        dispatch = 76
                    elseif dispatch < 77 then
                        _fullscreenBand50.enteredAtMs = nil
                        _fullscreenBand50.currentContinuousMs = 0
                        _fullscreenBand50.pendingContinuity = false
                        dispatch = 82
                    else
                        dispatch = if enteredAtMs_5 ~= nil then 79 else 78
                    end
                elseif dispatch < 80 then
                    if dispatch < 79 then
                        dispatch = 82
                    else
                        v5 = assert(nil, "image band requires an end timestamp") - enteredAtMs_5
                        _fullscreenBand50.cumulativeMs = _fullscreenBand50.cumulativeMs + v5
                        dispatch = if not (_fullscreenBand50.maxContinuousMs < v5) then 81 else 80
                    end
                elseif dispatch < 81 then
                    _fullscreenBand50.maxContinuousMs = v5
                    dispatch = 81
                else
                    _fullscreenBand50.enteredAtMs = nil
                    dispatch = 82
                end
            elseif dispatch < 86 then
                if not (dispatch < 84) then
                    dispatch = if dispatch < 85 then
                        if enteredAtMs_6 ~= nil then 87 else 85
                    else
                        if _band30_2.pendingContinuity then 87 else 86
                elseif dispatch < 83 then
                    _video.lastSampleMs = nil
                    _video.lastSnapshot = nil
                    _video.audioOnAtEvent = false
                    dispatch = 119
                else
                    _band30_2 = a1._band30
                    enteredAtMs_6 = _band30_2.enteredAtMs
                    currentContinuousMs_6 = _band30_2.currentContinuousMs
                    dispatch = if currentContinuousMs_6 == nil then 90 else 84
                end
            elseif dispatch < 88 then
                if dispatch < 87 then
                    dispatch = 95
                else
                    _band30_2.cumulativeMs = _band30_2.cumulativeMs + currentContinuousMs_6
                    dispatch = if not (_band30_2.maxContinuousMs < currentContinuousMs_6) then 89 else 88
                end
            elseif dispatch < 89 then
                _band30_2.maxContinuousMs = currentContinuousMs_6
                dispatch = 89
            else
                _band30_2.enteredAtMs = nil
                _band30_2.currentContinuousMs = 0
                _band30_2.pendingContinuity = false
                dispatch = 95
            end
        elseif dispatch < 105 then
            if dispatch < 97 then
                if dispatch < 93 then
                    if dispatch < 91 then
                        dispatch = if enteredAtMs_6 ~= nil then 92 else 91
                    elseif dispatch < 92 then
                        dispatch = 95
                    else
                        v4 = assert(v1, "image band requires an end timestamp") - enteredAtMs_6
                        _band30_2.cumulativeMs = _band30_2.cumulativeMs + v4
                        dispatch = if not (_band30_2.maxContinuousMs < v4) then 94 else 93
                    end
                elseif dispatch < 95 then
                    if dispatch < 94 then
                        _band30_2.maxContinuousMs = v4
                        dispatch = 94
                    else
                        _band30_2.enteredAtMs = nil
                        dispatch = 95
                    end
                elseif dispatch < 96 then
                    _band50_2 = a1._band50
                    enteredAtMs_7 = _band50_2.enteredAtMs
                    currentContinuousMs_7 = _band50_2.currentContinuousMs
                    dispatch = if currentContinuousMs_7 == nil then 102 else 96
                else
                    dispatch = if enteredAtMs_7 ~= nil then 99 else 97
                end
            elseif dispatch < 101 then
                if dispatch < 99 then
                    dispatch = if dispatch < 98 then
                        if _band50_2.pendingContinuity then 99 else 98
                    else
                        107
                elseif dispatch < 100 then
                    _band50_2.cumulativeMs = _band50_2.cumulativeMs + currentContinuousMs_7
                    dispatch = if not (_band50_2.maxContinuousMs < currentContinuousMs_7) then 101 else 100
                else
                    _band50_2.maxContinuousMs = currentContinuousMs_7
                    dispatch = 101
                end
            elseif dispatch < 103 then
                if dispatch < 102 then
                    _band50_2.enteredAtMs = nil
                    _band50_2.currentContinuousMs = 0
                    _band50_2.pendingContinuity = false
                    dispatch = 107
                else
                    dispatch = if enteredAtMs_7 ~= nil then 104 else 103
                end
            elseif dispatch < 104 then
                dispatch = 107
            else
                v4 = assert(v1, "image band requires an end timestamp") - enteredAtMs_7
                _band50_2.cumulativeMs = _band50_2.cumulativeMs + v4
                dispatch = if not (_band50_2.maxContinuousMs < v4) then 106 else 105
            end
        elseif dispatch < 112 then
            if dispatch < 108 then
                if dispatch < 106 then
                    _band50_2.maxContinuousMs = v4
                    dispatch = 106
                elseif dispatch < 107 then
                    _band50_2.enteredAtMs = nil
                    dispatch = 107
                else
                    _band100_2 = a1._band100
                    enteredAtMs_8 = _band100_2.enteredAtMs
                    currentContinuousMs_8 = _band100_2.currentContinuousMs
                    dispatch = if currentContinuousMs_8 == nil then 114 else 108
                end
            elseif dispatch < 110 then
                dispatch = if dispatch < 109 then
                    if enteredAtMs_8 ~= nil then 111 else 109
                else
                    if _band100_2.pendingContinuity then 111 else 110
            elseif dispatch < 111 then
                dispatch = 119
            else
                _band100_2.cumulativeMs = _band100_2.cumulativeMs + currentContinuousMs_8
                dispatch = if not (_band100_2.maxContinuousMs < currentContinuousMs_8) then 113 else 112
            end
        elseif dispatch < 116 then
            if not (dispatch < 114) then
                dispatch = if dispatch < 115 then if enteredAtMs_8 ~= nil then 116 else 115 else 119
            elseif dispatch < 113 then
                _band100_2.maxContinuousMs = currentContinuousMs_8
                dispatch = 113
            else
                _band100_2.enteredAtMs = nil
                _band100_2.currentContinuousMs = 0
                _band100_2.pendingContinuity = false
                dispatch = 119
            end
        elseif not (dispatch < 118) then
            if not (dispatch < 119) then
                a1._pausedAtMs = v1
                return
            end

            _band100_2.enteredAtMs = nil
            dispatch = 119
        elseif dispatch < 117 then
            v4 = assert(v1, "image band requires an end timestamp") - enteredAtMs_8
            _band100_2.cumulativeMs = _band100_2.cumulativeMs + v4
            dispatch = if not (_band100_2.maxContinuousMs < v4) then 118 else 117
        else
            _band100_2.maxContinuousMs = v4
            dispatch = 118
        end
    end
end

function u29.resume(a1, a2) -- Line: 815; types: a2: number
    local v1
    local _pausedAtMs = a1._pausedAtMs

    if a1._video ~= nil then
        if not a1._finalized and _pausedAtMs ~= nil then
            a1._pausedDurationMs = a1._pausedDurationMs
                + ((math.max(a2, _pausedAtMs)) - _pausedAtMs)
            a1._pausedAtMs = nil
            a1._lastSampleMs = v1
            a1._lastRatio = 0
            a1._lastRealEstate = 0

            return
        end

        return
    end

    assert(not a1._finalized, "resume called after finalize")
    assert(_pausedAtMs ~= nil, "resume called while not paused")
    assert(_pausedAtMs <= a2, "resume timestamp precedes pause")

    v1 = a2
    a1._pausedDurationMs = a1._pausedDurationMs + (v1 - _pausedAtMs)
    a1._pausedAtMs = nil
    a1._lastSampleMs = v1
    a1._lastRatio = 0
    a1._lastRealEstate = 0
end

function u29:_advance_deprecated(a2, a3, a4)
    -- Line: 838
    -- upvalues: u16 (val)
    -- types: a2: number, a3: number, a4: table?
    local v1
    assert(not self._finalized, "advance called after finalize")
    assert(self._pausedAtMs == nil, "advance called while paused")

    local v2 = {}

    if a4 ~= nil then
        self:_classifyDisplayOnce(a4.adSize)

        self._latchedGeometry = a4
    end

    self:_accumulate(a2, a3, a4)

    local _band30 = self._band30

    if not (_band30.threshold <= a3) then
        local enteredAtMs = _band30.enteredAtMs
        local currentContinuousMs = _band30.currentContinuousMs

        if currentContinuousMs == nil then
            if enteredAtMs ~= nil then
                v1 = assert(a2, "image band requires an end timestamp") - enteredAtMs
                _band30.cumulativeMs = _band30.cumulativeMs + v1

                if _band30.maxContinuousMs < v1 then
                    _band30.maxContinuousMs = v1
                end

                _band30.enteredAtMs = nil
            end
        elseif enteredAtMs ~= nil or _band30.pendingContinuity then
            _band30.cumulativeMs = _band30.cumulativeMs + currentContinuousMs

            if _band30.maxContinuousMs < currentContinuousMs then
                _band30.maxContinuousMs = currentContinuousMs
            end

            _band30.enteredAtMs = nil
            _band30.currentContinuousMs = 0
            _band30.pendingContinuity = false
        end
    elseif _band30.enteredAtMs == nil then
        _band30.enteredAtMs = a2
    end

    local _band50 = self._band50

    if not (_band50.threshold <= a3) then
        local enteredAtMs_2 = _band50.enteredAtMs
        local currentContinuousMs_2 = _band50.currentContinuousMs

        if currentContinuousMs_2 == nil then
            if enteredAtMs_2 ~= nil then
                v1 = assert(a2, "image band requires an end timestamp") - enteredAtMs_2
                _band50.cumulativeMs = _band50.cumulativeMs + v1

                if _band50.maxContinuousMs < v1 then
                    _band50.maxContinuousMs = v1
                end

                _band50.enteredAtMs = nil
            end
        elseif enteredAtMs_2 ~= nil or _band50.pendingContinuity then
            _band50.cumulativeMs = _band50.cumulativeMs + currentContinuousMs_2

            if _band50.maxContinuousMs < currentContinuousMs_2 then
                _band50.maxContinuousMs = currentContinuousMs_2
            end

            _band50.enteredAtMs = nil
            _band50.currentContinuousMs = 0
            _band50.pendingContinuity = false
        end
    elseif _band50.enteredAtMs == nil then
        _band50.enteredAtMs = a2
    end

    local _band100 = self._band100

    if not (_band100.threshold <= a3) then
        local enteredAtMs_3 = _band100.enteredAtMs
        local currentContinuousMs_3 = _band100.currentContinuousMs

        if currentContinuousMs_3 == nil then
            if enteredAtMs_3 ~= nil then
                v1 = assert(a2, "image band requires an end timestamp") - enteredAtMs_3
                _band100.cumulativeMs = _band100.cumulativeMs + v1

                if _band100.maxContinuousMs < v1 then
                    _band100.maxContinuousMs = v1
                end

                _band100.enteredAtMs = nil
            end
        elseif enteredAtMs_3 ~= nil or _band100.pendingContinuity then
            _band100.cumulativeMs = _band100.cumulativeMs + currentContinuousMs_3

            if _band100.maxContinuousMs < currentContinuousMs_3 then
                _band100.maxContinuousMs = currentContinuousMs_3
            end

            _band100.enteredAtMs = nil
            _band100.currentContinuousMs = 0
            _band100.pendingContinuity = false
        end
    elseif _band100.enteredAtMs == nil then
        _band100.enteredAtMs = a2
    end

    if a4 == nil then
        return v2
    end

    local _displayLabel = self._displayLabel

    if _displayLabel ~= nil then
        self:_tryFire(if _displayLabel ~= u16.IabDisplayLarge then self._band50 else self._band30, _displayLabel, a2, a4, v2)
    end

    self:_tryFire(self._band100, u16.FullView, a2, a4, v2)

    return v2
end

function u29.advance(a1, a2, a3, a4, a5, a6)
    -- Line: 873
    -- upvalues: u16 (val)
    -- types: a2: number, a3: number, a4: table?, a6: boolean?
    if a1._video == nil then
        return a1:_advance_deprecated(a2, a3, a4)
    end

    local v1 = {}

    if not a1._finalized and a1._pausedAtMs == nil then
        local _lastSampleMs = a1._lastSampleMs or a1.startTimestampMs

        if not (a2 < _lastSampleMs) then
            if a4 ~= nil then
                a1._latchedGeometry = a4
            end

            local _lastRatio = a1._lastRatio
            a1:_accumulate(a2, a3, a4)

            local v2, v3, v4 = a1:_advanceVideo(a2, _lastRatio, a3, a4, a5, a6 == true)

            if a4 == nil then
                return v1, v2
            end

            if v3 or v4 then
                a1:_tryFire(a1._band50, u16.IabVideoStandard, a2, a4, v1, 2000)
                a1:_tryFire(a1._band100, u16.FullViewVideo, a2, a4, v1, 1000)
            end

            if v4 then
                local v5, v6
                local _band30 = a1._band30
                local enteredAtMs = _band30.enteredAtMs
                local currentContinuousMs = _band30.currentContinuousMs

                if currentContinuousMs == nil then
                    if enteredAtMs ~= nil then
                        v5 = assert(nil, "image band requires an end timestamp") - enteredAtMs
                        _band30.cumulativeMs = _band30.cumulativeMs + v5

                        if _band30.maxContinuousMs < v5 then
                            _band30.maxContinuousMs = v5
                        end

                        _band30.enteredAtMs = nil
                    end
                elseif enteredAtMs ~= nil or _band30.pendingContinuity then
                    _band30.cumulativeMs = _band30.cumulativeMs + currentContinuousMs

                    if _band30.maxContinuousMs < currentContinuousMs then
                        _band30.maxContinuousMs = currentContinuousMs
                    end

                    _band30.enteredAtMs = nil
                    _band30.currentContinuousMs = 0
                    _band30.pendingContinuity = false
                end

                local _band50_2 = a1._band50
                local enteredAtMs_2 = _band50_2.enteredAtMs
                local currentContinuousMs_2 = _band50_2.currentContinuousMs

                if currentContinuousMs_2 == nil then
                    if enteredAtMs_2 ~= nil then
                        v5 = assert(nil, "image band requires an end timestamp") - enteredAtMs_2
                        _band50_2.cumulativeMs = _band50_2.cumulativeMs + v5

                        if _band50_2.maxContinuousMs < v5 then
                            _band50_2.maxContinuousMs = v5
                        end

                        _band50_2.enteredAtMs = nil
                    end
                elseif enteredAtMs_2 ~= nil or _band50_2.pendingContinuity then
                    _band50_2.cumulativeMs = _band50_2.cumulativeMs + currentContinuousMs_2

                    if _band50_2.maxContinuousMs < currentContinuousMs_2 then
                        _band50_2.maxContinuousMs = currentContinuousMs_2
                    end

                    _band50_2.enteredAtMs = nil
                    _band50_2.currentContinuousMs = 0
                    _band50_2.pendingContinuity = false
                end

                local _band100_2 = a1._band100
                local enteredAtMs_3 = _band100_2.enteredAtMs
                local currentContinuousMs_3 = _band100_2.currentContinuousMs

                if currentContinuousMs_3 == nil then
                    if enteredAtMs_3 ~= nil then
                        v5 = assert(nil, "image band requires an end timestamp") - enteredAtMs_3
                        _band100_2.cumulativeMs = _band100_2.cumulativeMs + v5

                        if _band100_2.maxContinuousMs < v5 then
                            _band100_2.maxContinuousMs = v5
                        end

                        _band100_2.enteredAtMs = nil
                    end
                elseif enteredAtMs_3 ~= nil or _band100_2.pendingContinuity then
                    _band100_2.cumulativeMs = _band100_2.cumulativeMs + currentContinuousMs_3

                    if _band100_2.maxContinuousMs < currentContinuousMs_3 then
                        _band100_2.maxContinuousMs = currentContinuousMs_3
                    end

                    _band100_2.enteredAtMs = nil
                    _band100_2.currentContinuousMs = 0
                    _band100_2.pendingContinuity = false
                end

                local _inGridBand50 = a1._inGridBand50
                local _fullscreenBand50 = a1._fullscreenBand50

                if _inGridBand50 ~= nil then
                    local enteredAtMs_4 = _inGridBand50.enteredAtMs
                    local currentContinuousMs_4 = _inGridBand50.currentContinuousMs

                    if currentContinuousMs_4 == nil then
                        if enteredAtMs_4 ~= nil then
                            v6 = assert(nil, "image band requires an end timestamp") - enteredAtMs_4
                            _inGridBand50.cumulativeMs = _inGridBand50.cumulativeMs + v6

                            if _inGridBand50.maxContinuousMs < v6 then
                                _inGridBand50.maxContinuousMs = v6
                            end

                            _inGridBand50.enteredAtMs = nil
                        end
                    elseif enteredAtMs_4 ~= nil or _inGridBand50.pendingContinuity then
                        _inGridBand50.cumulativeMs = _inGridBand50.cumulativeMs + currentContinuousMs_4

                        if _inGridBand50.maxContinuousMs < currentContinuousMs_4 then
                            _inGridBand50.maxContinuousMs = currentContinuousMs_4
                        end

                        _inGridBand50.enteredAtMs = nil
                        _inGridBand50.currentContinuousMs = 0
                        _inGridBand50.pendingContinuity = false
                    end
                end

                if _fullscreenBand50 ~= nil then
                    local enteredAtMs_5 = _fullscreenBand50.enteredAtMs
                    local currentContinuousMs_5 = _fullscreenBand50.currentContinuousMs

                    if currentContinuousMs_5 == nil then
                        if enteredAtMs_5 ~= nil then
                            v6 = assert(nil, "image band requires an end timestamp") - enteredAtMs_5
                            _fullscreenBand50.cumulativeMs = _fullscreenBand50.cumulativeMs + v6

                            if _fullscreenBand50.maxContinuousMs < v6 then
                                _fullscreenBand50.maxContinuousMs = v6
                            end

                            _fullscreenBand50.enteredAtMs = nil
                        end
                    elseif enteredAtMs_5 ~= nil or _fullscreenBand50.pendingContinuity then
                        _fullscreenBand50.cumulativeMs = _fullscreenBand50.cumulativeMs
                            + currentContinuousMs_5

                        if _fullscreenBand50.maxContinuousMs < currentContinuousMs_5 then
                            _fullscreenBand50.maxContinuousMs = currentContinuousMs_5
                        end

                        _fullscreenBand50.enteredAtMs = nil
                        _fullscreenBand50.currentContinuousMs = 0
                        _fullscreenBand50.pendingContinuity = false
                    end
                end
            end

            return v1, v2
        end
    end

    return v1, {}
end

function u29:_finalize_deprecated(a2) -- Line: 933; types: a2: number
    local v1, v2
    assert(not self._finalized, "finalize called more than once on the same session")

    self._finalized = true
    self:_accumulate(a2, self._lastRatio, self._latchedGeometry)

    local _band30 = self._band30
    local enteredAtMs = _band30.enteredAtMs
    local currentContinuousMs = _band30.currentContinuousMs

    if currentContinuousMs == nil then
        if enteredAtMs ~= nil then
            v1 = assert(a2, "image band requires an end timestamp") - enteredAtMs
            _band30.cumulativeMs = _band30.cumulativeMs + v1

            if _band30.maxContinuousMs < v1 then
                _band30.maxContinuousMs = v1
            end

            _band30.enteredAtMs = nil
        end
    elseif enteredAtMs ~= nil or _band30.pendingContinuity then
        _band30.cumulativeMs = _band30.cumulativeMs + currentContinuousMs

        if _band30.maxContinuousMs < currentContinuousMs then
            _band30.maxContinuousMs = currentContinuousMs
        end

        _band30.enteredAtMs = nil
        _band30.currentContinuousMs = 0
        _band30.pendingContinuity = false
    end

    local _band50 = self._band50
    local enteredAtMs_2 = _band50.enteredAtMs
    local currentContinuousMs_2 = _band50.currentContinuousMs

    if currentContinuousMs_2 == nil then
        if enteredAtMs_2 ~= nil then
            v1 = assert(a2, "image band requires an end timestamp") - enteredAtMs_2
            _band50.cumulativeMs = _band50.cumulativeMs + v1

            if _band50.maxContinuousMs < v1 then
                _band50.maxContinuousMs = v1
            end

            _band50.enteredAtMs = nil
        end
    elseif enteredAtMs_2 ~= nil or _band50.pendingContinuity then
        _band50.cumulativeMs = _band50.cumulativeMs + currentContinuousMs_2

        if _band50.maxContinuousMs < currentContinuousMs_2 then
            _band50.maxContinuousMs = currentContinuousMs_2
        end

        _band50.enteredAtMs = nil
        _band50.currentContinuousMs = 0
        _band50.pendingContinuity = false
    end

    local _band100 = self._band100
    local enteredAtMs_3 = _band100.enteredAtMs
    local currentContinuousMs_3 = _band100.currentContinuousMs

    if currentContinuousMs_3 == nil then
        if enteredAtMs_3 ~= nil then
            v1 = assert(a2, "image band requires an end timestamp") - enteredAtMs_3
            _band100.cumulativeMs = _band100.cumulativeMs + v1

            if _band100.maxContinuousMs < v1 then
                _band100.maxContinuousMs = v1
            end

            _band100.enteredAtMs = nil
        end
    elseif enteredAtMs_3 ~= nil or _band100.pendingContinuity then
        _band100.cumulativeMs = _band100.cumulativeMs + currentContinuousMs_3

        if _band100.maxContinuousMs < currentContinuousMs_3 then
            _band100.maxContinuousMs = currentContinuousMs_3
        end

        _band100.enteredAtMs = nil
        _band100.currentContinuousMs = 0
        _band100.pendingContinuity = false
    end

    local _visibleWeightedMs = self._visibleWeightedMs
    local _latchedGeometry_2 = self._latchedGeometry
    local _pausedDurationMs = self._pausedDurationMs
    local _pausedAtMs = self._pausedAtMs

    if _pausedAtMs ~= nil then
        assert(_pausedAtMs <= a2, "session end precedes pause")

        _pausedDurationMs = _pausedDurationMs + (a2 - _pausedAtMs)
    end

    local v3 = {}

    if _latchedGeometry_2 == nil then
        v2 = {adSize = Vector2.zero}
        v2.viewportBounds = {min = Vector2.zero, max = Vector2.zero}
    else
        v2 = {adSize = _latchedGeometry_2.adSize}
        v2.viewportBounds = {
            min = _latchedGeometry_2.viewportBounds.min,
            max = _latchedGeometry_2.viewportBounds.max,
        }
    end

    v3.geometry = v2
    v3.viewabilitySessionStartTimestampMs = self.startTimestampMs
    v3.viewabilitySessionEndTimestampMs = a2
    v3.dwellDurationMs = a2 - self.startTimestampMs - _pausedDurationMs
    v3.cumulative30PercentInViewDurationMs = self._band30.cumulativeMs
    v3.cumulative50PercentInViewDurationMs = self._band50.cumulativeMs
    v3.cumulative100PercentInViewDurationMs = self._band100.cumulativeMs
    v3.maxContinuous30PercentInViewDurationMs = self._band30.maxContinuousMs
    v3.maxContinuous50PercentInViewDurationMs = self._band50.maxContinuousMs
    v3.maxContinuous100PercentInViewDurationMs = self._band100.maxContinuousMs
    v3.averagePercentSeen = if not (_visibleWeightedMs > 0) then
        0
    else
        self._percentWeightedSum / _visibleWeightedMs
    v3.minPercentSeen = self._minPercentSeen or 0
    v3.maxPercentSeen = self._maxPercentSeen or 0
    v3.averageOnScreenRealEstate = if not (_visibleWeightedMs > 0) then
        0
    else
        self._realEstateWeightedSum / _visibleWeightedMs

    return v3
end

function u29.finalize(a1, a2) -- Line: 981; upvalues: copyGeometry (val); types: a2: number
    if a1._video == nil then
        return a1:_finalize_deprecated(a2)
    end

    if a1._finalized then
        return a1._terminalSnapshot
    end

    local _video = a1._video
    local _inGridBand50 = a1._inGridBand50
    local _fullscreenBand50 = a1._fullscreenBand50
    local v1 = math.max(a2, a1.startTimestampMs, a1._lastSampleMs or a1.startTimestampMs, a1._pausedAtMs or a1.startTimestampMs)

    if _video ~= nil and _inGridBand50 ~= nil and _fullscreenBand50 ~= nil then
        local v2, v3, v4
        a1._finalized = true

        a1:_accumulate(v1, a1._lastRatio, a1._latchedGeometry)

        local _band30 = a1._band30
        local enteredAtMs = _band30.enteredAtMs
        local currentContinuousMs = _band30.currentContinuousMs

        if currentContinuousMs == nil then
            if enteredAtMs ~= nil then
                v4 = assert(nil, "image band requires an end timestamp") - enteredAtMs
                _band30.cumulativeMs = _band30.cumulativeMs + v4

                if _band30.maxContinuousMs < v4 then
                    _band30.maxContinuousMs = v4
                end

                _band30.enteredAtMs = nil
            end
        elseif enteredAtMs ~= nil or _band30.pendingContinuity then
            _band30.cumulativeMs = _band30.cumulativeMs + currentContinuousMs

            if _band30.maxContinuousMs < currentContinuousMs then
                _band30.maxContinuousMs = currentContinuousMs
            end

            _band30.enteredAtMs = nil
            _band30.currentContinuousMs = 0
            _band30.pendingContinuity = false
        end

        local _band50 = a1._band50
        local enteredAtMs_2 = _band50.enteredAtMs
        local currentContinuousMs_2 = _band50.currentContinuousMs

        if currentContinuousMs_2 == nil then
            if enteredAtMs_2 ~= nil then
                v4 = assert(nil, "image band requires an end timestamp") - enteredAtMs_2
                _band50.cumulativeMs = _band50.cumulativeMs + v4

                if _band50.maxContinuousMs < v4 then
                    _band50.maxContinuousMs = v4
                end

                _band50.enteredAtMs = nil
            end
        elseif enteredAtMs_2 ~= nil or _band50.pendingContinuity then
            _band50.cumulativeMs = _band50.cumulativeMs + currentContinuousMs_2

            if _band50.maxContinuousMs < currentContinuousMs_2 then
                _band50.maxContinuousMs = currentContinuousMs_2
            end

            _band50.enteredAtMs = nil
            _band50.currentContinuousMs = 0
            _band50.pendingContinuity = false
        end

        local _band100 = a1._band100
        local enteredAtMs_3 = _band100.enteredAtMs
        local currentContinuousMs_3 = _band100.currentContinuousMs

        if currentContinuousMs_3 == nil then
            if enteredAtMs_3 ~= nil then
                v4 = assert(nil, "image band requires an end timestamp") - enteredAtMs_3
                _band100.cumulativeMs = _band100.cumulativeMs + v4

                if _band100.maxContinuousMs < v4 then
                    _band100.maxContinuousMs = v4
                end

                _band100.enteredAtMs = nil
            end
        elseif enteredAtMs_3 ~= nil or _band100.pendingContinuity then
            _band100.cumulativeMs = _band100.cumulativeMs + currentContinuousMs_3

            if _band100.maxContinuousMs < currentContinuousMs_3 then
                _band100.maxContinuousMs = currentContinuousMs_3
            end

            _band100.enteredAtMs = nil
            _band100.currentContinuousMs = 0
            _band100.pendingContinuity = false
        end

        local enteredAtMs_4 = _inGridBand50.enteredAtMs
        local currentContinuousMs_4 = _inGridBand50.currentContinuousMs

        if currentContinuousMs_4 == nil then
            if enteredAtMs_4 ~= nil then
                v3 = assert(nil, "image band requires an end timestamp") - enteredAtMs_4
                _inGridBand50.cumulativeMs = _inGridBand50.cumulativeMs + v3

                if _inGridBand50.maxContinuousMs < v3 then
                    _inGridBand50.maxContinuousMs = v3
                end

                _inGridBand50.enteredAtMs = nil
            end
        elseif enteredAtMs_4 ~= nil or _inGridBand50.pendingContinuity then
            _inGridBand50.cumulativeMs = _inGridBand50.cumulativeMs + currentContinuousMs_4

            if _inGridBand50.maxContinuousMs < currentContinuousMs_4 then
                _inGridBand50.maxContinuousMs = currentContinuousMs_4
            end

            _inGridBand50.enteredAtMs = nil
            _inGridBand50.currentContinuousMs = 0
            _inGridBand50.pendingContinuity = false
        end

        local enteredAtMs_5 = _fullscreenBand50.enteredAtMs
        local currentContinuousMs_5 = _fullscreenBand50.currentContinuousMs

        if currentContinuousMs_5 == nil then
            if enteredAtMs_5 ~= nil then
                v3 = assert(nil, "image band requires an end timestamp") - enteredAtMs_5
                _fullscreenBand50.cumulativeMs = _fullscreenBand50.cumulativeMs + v3

                if _fullscreenBand50.maxContinuousMs < v3 then
                    _fullscreenBand50.maxContinuousMs = v3
                end

                _fullscreenBand50.enteredAtMs = nil
            end
        elseif enteredAtMs_5 ~= nil or _fullscreenBand50.pendingContinuity then
            _fullscreenBand50.cumulativeMs = _fullscreenBand50.cumulativeMs + currentContinuousMs_5

            if _fullscreenBand50.maxContinuousMs < currentContinuousMs_5 then
                _fullscreenBand50.maxContinuousMs = currentContinuousMs_5
            end

            _fullscreenBand50.enteredAtMs = nil
            _fullscreenBand50.currentContinuousMs = 0
            _fullscreenBand50.pendingContinuity = false
        end

        local _visibleWeightedMs = a1._visibleWeightedMs
        local _latchedGeometry_2 = a1._latchedGeometry
        local _pausedDurationMs = a1._pausedDurationMs
        local _pausedAtMs_2 = a1._pausedAtMs

        if _pausedAtMs_2 ~= nil then
            _pausedDurationMs = _pausedDurationMs + (v1 - _pausedAtMs_2)
        end

        local v5 = {}

        if _latchedGeometry_2 == nil then
            v2 = {adSize = Vector2.zero}
            v2.viewportBounds = {min = Vector2.zero, max = Vector2.zero}
        else
            v2 = copyGeometry(_latchedGeometry_2)
        end

        v5.geometry = v2
        v5.viewabilitySessionStartTimestampMs = a1.startTimestampMs
        v5.viewabilitySessionEndTimestampMs = v1
        v5.dwellDurationMs = v1 - a1.startTimestampMs - _pausedDurationMs
        v5.cumulative30PercentInViewDurationMs = a1._band30.cumulativeMs
        v5.cumulative50PercentInViewDurationMs = a1._band50.cumulativeMs
        v5.cumulative100PercentInViewDurationMs = a1._band100.cumulativeMs
        v5.maxContinuous30PercentInViewDurationMs = a1._band30.maxContinuousMs
        v5.maxContinuous50PercentInViewDurationMs = a1._band50.maxContinuousMs
        v5.maxContinuous100PercentInViewDurationMs = a1._band100.maxContinuousMs
        v5.averagePercentSeen = if not (_visibleWeightedMs > 0) then
            0
        else
            a1._percentWeightedSum / _visibleWeightedMs
        v5.minPercentSeen = a1._minPercentSeen or 0
        v5.maxPercentSeen = a1._maxPercentSeen or 0
        v5.averageOnScreenRealEstate = if not (_visibleWeightedMs > 0) then
            0
        else
            a1._realEstateWeightedSum / _visibleWeightedMs
        v5.isFullScreen = _video.isFullscreen
        v5.videoProgress = _video.highestProgress
        v5.videoLengthMs = _video.lengthMs
        v5.videoCumulativePlaytimeMs = _video.cumulativePlaytimeMs
        v5.cumulativeAudioPlaybackDurationMs = _video.cumulativeAudioPlaybackMs
        v5.cumulative100PercentAudibleTimeMs = _video.cumulative100PercentAudibleMs
        v5.maxAudioLevel = _video.maxAudioLevel
        v5.audioOnAtEvent = if _video.highestProgress == nil then nil else _video.audioOnAtEvent
        v5.cumulativeInGridViewDurationMs = _inGridBand50.cumulativeMs
        v5.cumulativeFullScreenViewDurationMs = _fullscreenBand50.cumulativeMs
        a1._terminalSnapshot = v5

        return v5
    end

    local v6 = a1:_finalize_deprecated(v1)
    a1._terminalSnapshot = v6

    return v6
end

u29.MilestoneLabels = u16
u29.MilestoneDurationMs = 1000

return u29