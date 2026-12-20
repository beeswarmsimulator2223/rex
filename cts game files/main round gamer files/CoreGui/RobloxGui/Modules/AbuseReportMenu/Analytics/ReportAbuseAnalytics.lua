-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.Analytics.ReportAbuseAnalytics
-- Decompile time: 5.33 ms

local SessionService = game:GetService("SessionService")
local CorePackages = game:GetService("CorePackages")
local Cryo = require(CorePackages.Packages.Cryo)
local u14 = {}
u14.__index = u14
u14.MenuContexts = {
    LegacyMenu = game:DefineFastString("ReportAnalyticsLegacyMenuContext", "ReportAbuseLegacyMenu"),
    LegacySentPage = game:DefineFastString("ReportAnalyticsLegacySentPageContext", "ReportAbuseLegacySentPage"),
    NewMenu = game:DefineFastString("ReportAnalyticsNewMenuContext", "ReportAbuseNewMenu"),
}
u14.DiagCounters = {
    SuccessfulSubmissionTime = game:DefineFastString("ReportAnalyticsSuccessfulSubmissionTimeStat", "SuccessfulSubmissionTime"),
    AbandonedSubmissionTime = game:DefineFastString("ReportAnalyticsAbandonedSubmissionTimeStat", "AbandonedSubmissionTime"),
    SubmittedMethodOfAbuse = game:DefineFastString("ReportAnalyticsSubmittedMethodOfAbuseStat", "SubmittedMethodOfAbuse"),
}
u14.ActionNames = {
    FieldChanged = game:DefineFastString("ReportAnalyticsFieldChanged", "FieldChanged"),
    FormSubmitted = game:DefineFastString("ReportAnalyticsFormSubmitted", "FormSubmitted"),
    FormAbandoned = game:DefineFastString("ReportAnalyticsFormAbandoned", "FormAbandoned"),
    ButtonActivated = game:DefineFastString("ReportAnalyticsButtonActivated", "ButtonActivated"),
    InGameAbuseReport = game:DefineFastString("ReportAnalyticsInGameAbuseReport", "InGameAbuseReport"),
}
u14.SessionConstants = {
    StructuralIdentifier = {Level1 = "level1", AbuseReport = "AbuseReport"},
    Metadata = {EntryPoint = "entryPoint", DeleteOnGameLeave = "_deleteOnGameLeave"},
}

function u14.new(a1, a2, a3) -- Line: 57; upvalues: u14 (val)
    assert(a3, "Base context needs to be provided to ReportAbuseAnalytics")

    local v1 = {_eventStreamImpl = a1, _diagImpl = a2, _context = a3}
    setmetatable(v1, u14)

    return v1
end

function u14.reportFormSubmitted(a1, a2, a3, a4) -- Line: 70; upvalues: u14 (val), Cryo (val)
    local v1 = a1._context .. "_" .. u14.DiagCounters.SuccessfulSubmissionTime
    local v2 = a1._context .. "_" .. u14.DiagCounters.SubmittedMethodOfAbuse .. "_" .. a3
    local v3 = Cryo.Dictionary.join(
        a4 or {},
        {timeToComplete = a2, methodOfAbuse = a3}
    )

    a1._diagImpl:reportStats(v1, a2)
    a1._diagImpl:reportCounter(v2, 1)
    a1._eventStreamImpl:sendEventDeferred(a1._context, u14.ActionNames.FormSubmitted, v3)
end

function u14.reportFormAbandoned(a1, a2, a3) -- Line: 93; upvalues: u14 (val), Cryo (val)
    local v1 = a1._context .. "_" .. u14.DiagCounters.AbandonedSubmissionTime
    local v2 = Cryo.Dictionary.join(
        a3 or {},
        {timeToExit = a2}
    )

    a1._diagImpl:reportStats(v1, a2)
    a1._eventStreamImpl:sendEventDeferred(a1._context, u14.ActionNames.FormAbandoned, v2)
end

function u14.reportAnalyticsFieldChanged(a1, a2) -- Line: 108; upvalues: u14 (val)
    a1._eventStreamImpl:sendEventDeferred(
        a1._context,
        u14.ActionNames.FieldChanged,
        a2 or {}
    )
end

function u14.reportButtonClick(a1, a2) -- Line: 116; upvalues: u14 (val)
    a1._eventStreamImpl:sendEventDeferred(
        a1._context,
        u14.ActionNames.ButtonActivated,
        a2 or {}
    )
end

function u14.reportInGameAbuseReportInteraction(a1, a2)
    -- Line: 129
    -- upvalues: u14 (val)
    -- types: a1: table, a2: table
    local v1 = a2.interactionType == 1
    local AbandonedSubmissionTime = u14.DiagCounters.AbandonedSubmissionTime

    if v1 then
        AbandonedSubmissionTime = u14.DiagCounters.SuccessfulSubmissionTime
        a1._diagImpl:reportCounter(a1._context .. "_" .. u14.DiagCounters.SubmittedMethodOfAbuse .. "_" .. a2.inferredTypeofabuseSelection, 1)
    end

    a1._diagImpl:reportStats(a1._context .. "_" .. AbandonedSubmissionTime, a2.timeSpentMs)
    a1._eventStreamImpl:sendEventDeferred(a1._context, u14.ActionNames.InGameAbuseReport, a2)
end

function u14.reportEventAndIncrement(a1, a2, a3) -- Line: 150
    a1._diagImpl:reportCounter(a1._context .. "_" .. a2, 1)

    a1._eventStreamImpl:sendEventDeferred(
        a1._context,
        a2,
        a3 or {}
    )
end

function u14.startAbuseReportSession(a1, a2) -- Line: 156; upvalues: SessionService (val), u14 (val)
    if not SessionService:SessionExists(u14.SessionConstants.StructuralIdentifier.AbuseReport) then
        SessionService:SetSession(u14.SessionConstants.StructuralIdentifier.Level1, u14.SessionConstants.StructuralIdentifier.AbuseReport, u14.SessionConstants.StructuralIdentifier.AbuseReport)
    end

    if not SessionService:GetMetadata(u14.SessionConstants.StructuralIdentifier.AbuseReport, u14.SessionConstants.Metadata.EntryPoint) then
        SessionService:SetMetadata(u14.SessionConstants.StructuralIdentifier.AbuseReport, u14.SessionConstants.Metadata.EntryPoint, a2)
    end

    SessionService:SetMetadata(u14.SessionConstants.StructuralIdentifier.AbuseReport, u14.SessionConstants.Metadata.DeleteOnGameLeave, "True")
end

function u14.getAbuseReportSessionEntryPoint(a1) -- Line: 188; upvalues: SessionService (val), u14 (val)
    if SessionService:SessionExists(u14.SessionConstants.StructuralIdentifier.AbuseReport) then
        return (SessionService:GetMetadata(u14.SessionConstants.StructuralIdentifier.AbuseReport, u14.SessionConstants.Metadata.EntryPoint))
    end

    return ""
end

function u14.endAbuseReportSession(a1) -- Line: 202; upvalues: SessionService (val), u14 (val)
    if SessionService:SessionExists(u14.SessionConstants.StructuralIdentifier.AbuseReport) then
        SessionService:RemoveSession(u14.SessionConstants.StructuralIdentifier.AbuseReport)
    end
end

return u14