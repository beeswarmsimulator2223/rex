-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Reducers.reportAnythingReducer
-- Decompile time: 1.19 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
require(AbuseReportMenu.Components.Types)

local Constants = require(AbuseReportMenu.Components.Constants)
local ReportAnythingActions = Constants.ReportAnythingActions

return function(a1, a2) -- Line: 7; upvalues: ReportAnythingActions (val), Constants (val)
    local v1 = table.clone(a1)
    local type = a2.type

    if type == ReportAnythingActions.ClearAll then
        return Constants.ReportAnythingInitialState
    end

    if type == ReportAnythingActions.ClearAnnotationFlowProperties then
        v1.annotationPoints = {}
        v1.attachCompleted = false
        v1.annotationPageSeen = false
        v1.annotationOptionSeen = false

        return v1
    end

    if type == ReportAnythingActions.SetScreenshotId then
        v1.screenshotId = a2.screenshotId
        return v1
    end

    if type == ReportAnythingActions.SetScreenshotContentId then
        v1.screenshotContentId = a2.screenshotContentId
        return v1
    end

    if type == ReportAnythingActions.SetAnnotationPoints then
        v1.annotationPoints = a2.annotationPoints
        v1.annotationPageSeen = true
        v1.annotationOptionSeen = true

        return v1
    end

    if type == ReportAnythingActions.SetIdentificationResults then
        v1.identificationResults = a2.identificationResults
        return v1
    end

    if type == ReportAnythingActions.CompleteAttachment then
        v1.attachCompleted = true
        return v1
    end

    if type == ReportAnythingActions.SetAnnotationCircleRadius then
        v1.annotationCircleRadius = a2.radius
        return v1
    end

    if type == ReportAnythingActions.SetAnnotationAreaDimensions then
        v1.annotationAreaWidth = a2.width
        v1.annotationAreaHeight = a2.height

        return v1
    end

    if type == ReportAnythingActions.SetAnnotationOptionSeen then
        v1.annotationOptionSeen = true
    end

    return v1
end