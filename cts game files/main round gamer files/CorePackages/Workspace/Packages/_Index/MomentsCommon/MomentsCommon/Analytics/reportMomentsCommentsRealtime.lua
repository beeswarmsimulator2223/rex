-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MomentsCommon.MomentsCommon.Analytics.reportMomentsCommentsRealtime
-- Decompile time: 2.11 ms

local EventNames = require(script.Parent.EventNames)
local RealtimeEventNames = require(script.Parent.RealtimeEventNames)
local RealtimeTelemetryActionList = require(script.Parent.RealtimeTelemetryActionList)
local realtimeTelemetryEmitter = require(script.Parent.realtimeTelemetryEmitter)
local u20 = {}
u20[EventNames.MomentCommentsListLoadAttempted] = {status = "attempted", counter = RealtimeEventNames.MomentsCommentsListLoad}
u20[EventNames.MomentCommentsListLoadSucceeded] = {status = "succeeded", counter = RealtimeEventNames.MomentsCommentsListLoad}
u20[EventNames.MomentCommentsListLoadFailed] = {status = "failed", counter = RealtimeEventNames.MomentsCommentsListLoad}
u20[EventNames.MomentCommentPostAttempted] = {status = "attempted", counter = RealtimeEventNames.MomentsCommentPost}
u20[EventNames.MomentCommentPostResult] = {statusField = "outcome", counter = RealtimeEventNames.MomentsCommentPost}
u20[EventNames.MomentCommentTranslationToggled] = {
    statusField = "isTranslationShown",
    counter = RealtimeEventNames.MomentsCommentTranslationToggle,
    statusLabels = {["true"] = "translated", ["false"] = "original"},
}
local u42 = {
    [RealtimeEventNames.MomentsCommentReaction] = true,
    [RealtimeEventNames.MomentsCommentDelete] = true,
    [RealtimeEventNames.MomentsCommentReport] = true,
    [RealtimeEventNames.MomentsCommentAuthorBlock] = true,
}

local function emit(a1, a2, a3)
    -- Line: 61
    -- upvalues: realtimeTelemetryEmitter (val), RealtimeTelemetryActionList (val)
    -- types: a2: table, a3: function?
    (a3 or realtimeTelemetryEmitter.emit)(RealtimeTelemetryActionList[a1], a2)
end

return {
    reportMomentsComments = function(a1, a2, a3)
        -- Line: 68
        -- upvalues: u20 (val), realtimeTelemetryEmitter (val), RealtimeTelemetryActionList (val)
        -- types: a1: string, a2: table, a3: function?
        local v1 = u20[a1]

        if v1 == nil then
            return
        end

        local status = v1.status

        if status == nil and v1.statusField ~= nil then
            status = a2[v1.statusField]
            local statusLabels = v1.statusLabels

            if statusLabels ~= nil and status ~= nil then
                status = statusLabels[status]
            end
        end

        local counter = v1.counter
        local v2 = {
            status = status or "",
            loadType = a2.loadType,
            surface = a2.surface or "",
            failureReason = a2.failureReason,
        }

        ;(a3 or realtimeTelemetryEmitter.emit)(RealtimeTelemetryActionList[counter], v2)
    end,
    reportMomentsCommentAction = function(a1, a2, a3)
        -- Line: 89
        -- upvalues: u42 (val), realtimeTelemetryEmitter (val), RealtimeTelemetryActionList (val)
        -- types: a1: string, a2: table, a3: function?
        if not u42[a1] then
            return
        end

        local v1 = {
            status = a2.status or "",
            action = a2.action,
            surface = a2.surface or "",
            failureReason = a2.failureReason,
        }
        ;(a3 or realtimeTelemetryEmitter.emit)(RealtimeTelemetryActionList[a1], v1)
    end,
}