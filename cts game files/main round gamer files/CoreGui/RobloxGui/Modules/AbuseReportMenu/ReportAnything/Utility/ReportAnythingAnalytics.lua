-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.ReportAnything.Utility.ReportAnythingAnalytics
-- Decompile time: 3.70 ms

local EventIngestService = game:GetService("EventIngestService")
local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)

require(CorePackages.Workspace.Packages.TnSAvatarIdentification)

local EventIngest = require(CorePackages.Workspace.Packages.Analytics).AnalyticsReporters.EventIngest
local u26 = {
    EventType = {AvatarsIdentified = "ReportAnythingAvatarsIdentified"},
    Context = {LegacyMenu = "ReportAbuseLegacyMenu"},
}

local function v1() -- Line: 33
    return {
        previewBackCount = 0,
        previewAttachCount = 0,
        retakeCount = 0,
        retakeAbandon = false,
        highlightSceneCount = 0,
        annotationBackCount = 0,
        annotationPlaceCount = 0,
        annotationUndoCount = 0,
        annotationRedoCount = 0,
        annotationNext = false,
    }
end

local u30 = {
    previewBackCount = 0,
    previewAttachCount = 0,
    retakeCount = 0,
    retakeAbandon = false,
    highlightSceneCount = 0,
    annotationBackCount = 0,
    annotationPlaceCount = 0,
    annotationUndoCount = 0,
    annotationRedoCount = 0,
    annotationNext = false,
}
local u31 = nil

local function v2() -- Line: 51; upvalues: u31 (ref), EventIngest (val), EventIngestService (val)
    if not u31 then
        u31 = EventIngest.new(EventIngestService)
    end

    return u31
end

return {
    incrementPreviewBack = function() -- Line: 59; upvalues: u30 (ref)
        local v1 = u30
        v1.previewBackCount = v1.previewBackCount + 1
    end,
    incrementPreviewAttach = function() -- Line: 62; upvalues: u30 (ref)
        local v1 = u30
        v1.previewAttachCount = v1.previewAttachCount + 1
    end,
    incrementRetake = function() -- Line: 65; upvalues: u30 (ref)
        local v1 = u30
        v1.retakeCount = v1.retakeCount + 1
    end,
    setRetakeAbandon = function() -- Line: 68; upvalues: u30 (ref)
        u30.retakeAbandon = true
    end,
    incrementHighlightScene = function() -- Line: 71; upvalues: u30 (ref)
        local v1 = u30
        v1.highlightSceneCount = v1.highlightSceneCount + 1
    end,
    incrementAnnotationBack = function() -- Line: 74; upvalues: u30 (ref)
        local v1 = u30
        v1.annotationBackCount = v1.annotationBackCount + 1
    end,
    incrementAnnotationPlace = function() -- Line: 77; upvalues: u30 (ref)
        local v1 = u30
        v1.annotationPlaceCount = v1.annotationPlaceCount + 1
    end,
    incrementAnnotationUndo = function() -- Line: 80; upvalues: u30 (ref)
        local v1 = u30
        v1.annotationUndoCount = v1.annotationUndoCount + 1
    end,
    incrementAnnotationRedo = function() -- Line: 83; upvalues: u30 (ref)
        local v1 = u30
        v1.annotationRedoCount = v1.annotationRedoCount + 1
    end,
    setAnnotationNext = function() -- Line: 86; upvalues: u30 (ref)
        u30.annotationNext = true
    end,
    getAccumulatedParameters = function() -- Line: 90; upvalues: u30 (ref)
        return u30
    end,
    emitAvatarsIdentifiedStats = function(a1) -- Line: 93; upvalues: Cryo (val), u31 (ref), EventIngest (val), EventIngestService (val), u26 (val)
        local v1 = Cryo.Dictionary.join(
            a1,
            {duration = a1.duration * 1000000}
        )

        if not u31 then
            u31 = EventIngest.new(EventIngestService)
        end

        u31:sendEventDeferred(u26.Context.LegacyMenu, u26.EventType.AvatarsIdentified, v1)
    end,
    clear = function() -- Line: 103; upvalues: u30 (ref)
        u30 = {
            previewBackCount = 0,
            previewAttachCount = 0,
            retakeCount = 0,
            retakeAbandon = false,
            highlightSceneCount = 0,
            annotationBackCount = 0,
            annotationPlaceCount = 0,
            annotationUndoCount = 0,
            annotationRedoCount = 0,
            annotationNext = false,
        }
    end,
}