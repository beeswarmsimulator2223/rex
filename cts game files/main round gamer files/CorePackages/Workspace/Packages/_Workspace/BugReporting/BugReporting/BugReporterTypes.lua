-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BugReporting.BugReporting.BugReporterTypes
-- Decompile time: 0.89 ms

local Parent = (script:FindFirstAncestor("BugReporting")).Parent
require(Parent.SystemInfoProtocol)

return {
    BugReporterErrorType = {
        FailedToCaptureScreenshot = "FailedToCaptureScreenshot",
        FailedToUploadScreenshot = "FailedToUploadScreenshot",
        FailedToUploadDeviceLogs = "FailedToUploadDeviceLogs",
        InvalidBugReportMetadata = "InvalidBugReportMetadata",
        FailedToUploadBugReport = "FailedToUploadBugReport",
        UnexpectedResponseBody = "UnexpectedResponseBody",
        UnexpectedResponseCode = "UnexpectedResponseCode",
    },
    BugReporterCounterName = {
        ReportInitiated = "ReportInitiated",
        ReportOpened = "ReportOpened",
        ReportSubmitted = "ReportSubmitted",
        ReportSucceeded = "ReportSucceeded",
        ReportAbandoned = "ReportAbandoned",
        ScreenshotCaptured = "ScreenshotCaptured",
        ScreenshotUploaded = "ScreenshotUploaded",
    },
}