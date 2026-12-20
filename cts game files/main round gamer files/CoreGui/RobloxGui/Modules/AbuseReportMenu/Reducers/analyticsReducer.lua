-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Reducers.analyticsReducer
-- Decompile time: 2.95 ms

local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CorePackages = game:GetService("CorePackages")

require(AbuseReportMenu.Components.Types)

local Constants = require(AbuseReportMenu.Components.Constants)
local Cryo = require(CorePackages.Packages.Cryo)
local AnalyticsActions = Constants.AnalyticsActions
local u23 = {typeofabuseSelection = Cryo.None, reasonSelection = Cryo.None}

return function(a1, a2) -- Line: 15; upvalues: AnalyticsActions (val), Constants (val), Cryo (val), u23 (val)
    local v1 = table.clone(a1)
    local type = a2.type

    if type == AnalyticsActions.Reset then
        local menuEverShown = v1.menuEverShown
        local AnalyticsInitialState = Constants.AnalyticsInitialState
        AnalyticsInitialState.menuEverShown = menuEverShown

        return AnalyticsInitialState
    end

    if type == AnalyticsActions.SetMenuOpenedTimestamp then
        v1.menuEverShown = true
        v1.menuOpenedUnixTimestampMilliseconds = a2.timestamp

        return v1
    end

    if type == AnalyticsActions.IncrementExperiencePersonChanged then
        v1.experiencePersonChangeCount = v1.experiencePersonChangeCount + 1
        return v1
    end

    if type == AnalyticsActions.IncrementTypeofabuseChanged then
        v1.typeofabuseChangeCount = v1.typeofabuseChangeCount + 1
        return v1
    end

    if type == AnalyticsActions.IncrementPersonChanged then
        v1.personChangeCount = v1.personChangeCount + 1
        return v1
    end

    if type == AnalyticsActions.IncrementReasonChanged then
        v1.reasonChangeCount = v1.reasonChangeCount + 1
        return v1
    end

    if type == AnalyticsActions.IncrementCaptureScene then
        v1.captureSceneCount = v1.captureSceneCount + 1
        return v1
    end

    if type == AnalyticsActions.SetViewportInformation then
        v1.viewportSizeX = a2.viewportSizeX
        v1.viewportSizeY = a2.viewportSizeY
        v1.isPortraitMode = a2.viewportSizeX < a2.viewportSizeY

        return v1
    end

    if type == AnalyticsActions.SetMemoryRequirementMet then
        v1.memoryRequirementMet = a2.memoryRequirementMet
        return v1
    end

    if type == AnalyticsActions.SetSubmissionCompleted then
        v1.isSubmissionCompleted = true
        return v1
    end

    if type == AnalyticsActions.SetTypeOfAbuseSelection then
        v1.typeofabuseSelection = a2.selection
        return v1
    end

    if type == AnalyticsActions.SetPreselectedAbuseSelection then
        v1.preselectedAbuseSelection = a2.selection
        return v1
    end

    if type == AnalyticsActions.SetReasonSelection then
        v1.reasonSelection = a2.selection
        return v1
    end

    if type == AnalyticsActions.SetCommentAdded then
        v1.commentAdded = a2.commentAdded
        return v1
    end

    if type == AnalyticsActions.SwitchToExperienceInitialSelections then
        return (Cryo.Dictionary.join(v1, u23, Constants.AnalyticsExpeirenceInitialSelections))
    end

    if type == AnalyticsActions.SwitchToPersonInitialSelections then
        v1 = Cryo.Dictionary.join(v1, u23, Constants.AnalyticsPersonInitialSelections)
    end

    return v1
end