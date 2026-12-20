-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BugReporting.BugReporting
-- Decompile time: 1.78 ms

local BugReporterEventReceiver = require(script.BugReporterEventReceiver)
local BugReporterModalContainer = require(script.BugReporterModalContainer)

require(script.BugReporterTypes)

local FFlagInAppBugReporterReportMenuEntry = require(script.Parent.SharedFlags).FFlagInAppBugReporterReportMenuEntry

return {
    BugReporterEventReceiver = BugReporterEventReceiver,
    BugReporterInExpApp = if not FFlagInAppBugReporterReportMenuEntry then nil else require(script.BugReporterInExpApp),
    GetInExpBugReportStore = if not FFlagInAppBugReporterReportMenuEntry then
        nil
    else
        require(script.Stores.GetInExpBugReportStore),
    isInAppFeedbackAbuseReportEnabled = require(script.isInAppFeedbackAbuseReportEnabled),
    BugReporterModalContainer = BugReporterModalContainer,
    ["jest.config"] = script["jest.config"],
}