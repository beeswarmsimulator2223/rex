-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Analytics.reportMomentsRealtimeEvent
-- Decompile time: 7.99 ms

local RealtimeEventNames = require(script.Parent.RealtimeEventNames)
local RealtimeTelemetryActionList = require(script.Parent.RealtimeTelemetryActionList)
local realtimeTelemetryEmitter = require(script.Parent.realtimeTelemetryEmitter)

local function emit(a1, a2, a3) -- Line: 27; upvalues: realtimeTelemetryEmitter (val); types: a3: function?
    (a3 or realtimeTelemetryEmitter.emit)(a1, a2)
end

return {
    reportMomentsFeedLoadAttempt = function(a1, a2)
        -- Line: 32
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsFeedLoadAttempt]
        ;(a2 or realtimeTelemetryEmitter.emit)(
            v1,
            {feedType = a1}
        )
    end,
    reportMomentsFeedLoadMore = function(a1, a2, a3, a4)
        -- Line: 46
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a2: string, a3: string?, a4: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsFeedLoadMore]
        ;(a4 or realtimeTelemetryEmitter.emit)(
            v1,
            {status = a1, feedType = a2, failureReason = a3}
        )
    end,
    reportMomentsFeedMediaLoad = function(a1, a2, a3, a4)
        -- Line: 59
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a2: string, a3: string?, a4: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsFeedMediaLoad]
        ;(a4 or realtimeTelemetryEmitter.emit)(
            v1,
            {status = a1, feedType = a2, failureReason = a3}
        )
    end,
    reportMomentsFeedState = function(a1, a2, a3, a4)
        -- Line: 38
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a2: string, a3: string?, a4: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsFeedState]
        ;(a4 or realtimeTelemetryEmitter.emit)(
            v1,
            {status = a1, feedType = a2, failureReason = a3}
        )
    end,
    reportMomentsSurfaceLoadAbort = function(a1, a2)
        -- Line: 72
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a2: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsSurfaceLoadAbort]
        ;(a2 or realtimeTelemetryEmitter.emit)(
            v1,
            {reason = a1}
        )
    end,
    reportMomentsViewBegan = function(a1, a2)
        -- Line: 76
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsViewBegan]
        ;(a2 or realtimeTelemetryEmitter.emit)(
            v1,
            {source = a1}
        )
    end,
    reportMomentsSessionStarted = function(a1, a2)
        -- Line: 82
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsSessionStarted]
        ;(a2 or realtimeTelemetryEmitter.emit)(
            v1,
            {source = a1}
        )
    end,
    reportMomentsSessionEnded = function(a1, a2)
        -- Line: 88
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsSessionEnded]
        ;(a2 or realtimeTelemetryEmitter.emit)(
            v1,
            {source = a1}
        )
    end,
    reportMomentsSessionHeartbeat = function(a1, a2)
        -- Line: 94
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsSessionHeartbeat]
        ;(a2 or realtimeTelemetryEmitter.emit)(
            v1,
            {source = a1}
        )
    end,
    reportMomentsEngagement = function(a1, a2)
        -- Line: 100
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsEngagement]
        ;(a2 or realtimeTelemetryEmitter.emit)(
            v1,
            {action = a1}
        )
    end,
    reportMomentsCreationStep = function(a1, a2, a3, a4)
        -- Line: 106
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: string?, a3: string?, a4: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsCreationStep]
        ;(a4 or realtimeTelemetryEmitter.emit)(
            v1,
            {step = a1, status = a2, reason = a3}
        )
    end,
    reportMomentsFeedItemsReceived = function(a1, a2)
        -- Line: 114
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsFeedItemsReceived]
        ;(a2 or realtimeTelemetryEmitter.emit)(
            v1,
            {feedType = a1}
        )
    end,
    reportMomentsFeedItemFiltered = function(a1, a2, a3)
        -- Line: 120
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: string, a3: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsFeedItemFiltered]
        ;(a3 or realtimeTelemetryEmitter.emit)(
            v1,
            {reason = a1, feedType = a2}
        )
    end,
    reportMomentsPublishedWithEdit = function(a1, a2)
        -- Line: 127
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsPublishedWithEdit]
        ;(a2 or realtimeTelemetryEmitter.emit)(
            v1,
            {editType = a1}
        )
    end,
    reportMomentsPublishedEditCount = function(a1, a2)
        -- Line: 133
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: number, a2: function?
        local v1 = if not (a1 >= 3) then
            if a1 ~= 2 then if a1 ~= 1 then "0" else "1" else "2"
        else
            "3plus"
        local v2 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsPublishedEditCount]

        ;(a2 or realtimeTelemetryEmitter.emit)(
            v2,
            {bucket = v1}
        )
    end,
    reportMomentsPublishedByCaptureType = function(a1, a2)
        -- Line: 140
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsPublishedByCaptureType]
        ;(a2 or realtimeTelemetryEmitter.emit)(
            v1,
            {captureType = a1}
        )
    end,
    reportMomentsEditToolOpened = function(a1, a2)
        -- Line: 146
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsEditToolOpened]
        ;(a2 or realtimeTelemetryEmitter.emit)(
            v1,
            {tool = a1}
        )
    end,
    reportMomentsEditToolAbandoned = function(a1, a2)
        -- Line: 152
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsEditToolAbandoned]
        ;(a2 or realtimeTelemetryEmitter.emit)(
            v1,
            {tool = a1}
        )
    end,
    reportMomentsGenerateText = function(a1, a2)
        -- Line: 158
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsGenerateText]
        ;(a2 or realtimeTelemetryEmitter.emit)(
            v1,
            {status = a1}
        )
    end,
    reportMomentsPostInsightsRequest = function(a1, a2, a3)
        -- Line: 164
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: string, a3: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsPostInsightsRequest]
        ;(a3 or realtimeTelemetryEmitter.emit)(
            v1,
            {query = a1, status = a2}
        )
    end,
    reportMomentsPostInsightsRequestLatency = function(a1, a2, a3, a4)
        -- Line: 171
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: string, a3: number, a4: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsPostInsightsRequestLatency]
        ;(a4 or realtimeTelemetryEmitter.emit)(
            v1,
            {query = a1, status = a2, statValue = a3}
        )
    end,
    reportMomentsTimeLimitShown = function(a1, a2)
        -- Line: 184
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a2: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsTimeLimitShown]
        ;(a2 or realtimeTelemetryEmitter.emit)(
            v1,
            {state = a1}
        )
    end,
    reportMomentsEngagementToastShown = function(a1, a2)
        -- Line: 188
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsEngagementToastShown]
        ;(a2 or realtimeTelemetryEmitter.emit)(
            v1,
            {kind = a1}
        )
    end,
    reportMomentsSearchAction = function(a1, a2)
        -- Line: 192
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsSearchAction]
        ;(a2 or realtimeTelemetryEmitter.emit)(
            v1,
            {action = a1}
        )
    end,
    reportMomentsSearchResults = function(a1, a2)
        -- Line: 196
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsSearchResults]
        ;(a2 or realtimeTelemetryEmitter.emit)(
            v1,
            {status = a1}
        )
    end,
    reportMomentsSearchLatency = function(a1, a2, a3)
        -- Line: 200
        -- upvalues: RealtimeTelemetryActionList (val), RealtimeEventNames (val), realtimeTelemetryEmitter (val)
        -- types: a1: string, a2: number, a3: function?
        local v1 = RealtimeTelemetryActionList[RealtimeEventNames.MomentsSearchLatency]
        ;(a3 or realtimeTelemetryEmitter.emit)(
            v1,
            {status = a1, statValue = a2}
        )
    end,
}