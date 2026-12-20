-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BugReporting.BugReporting.api.postBugReportApi
-- Decompile time: 8.47 ms

local Parent = script:FindFirstAncestor("BugReporting").Parent
local mutedError = require(Parent.Loggers).mutedError
local Promise = require(Parent.Promise)
local t = require(Parent.t)
local tutils = require(Parent.tutils)
local Http = require(Parent.Http)
local Url = Http.Url
local StatusCodes = Http.StatusCodes
local UrlBuilder_3 = (require(Parent.UrlBuilder)).UrlBuilder
local isInAppFeedbackAbuseReportEnabled = require(script.Parent.Parent.isInAppFeedbackAbuseReportEnabled)
local formatBugReportContent = require(script.Parent.formatBugReportContent)
local SharedConstants = require(script.Parent.Parent.SharedConstants)
local BugReporterErrorType = (require(script.Parent.Parent.BugReporterTypes)).BugReporterErrorType
local u57 = game:DefineFastInt("InAppBugReporterMaxTitleLength", 100)
local FFlagInAppBugReporterReportMenuEntry = require(Parent.SharedFlags).FFlagInAppBugReporterReportMenuEntry
local u85 = t.strictInterface({
    userId = t.number,
    userDisplayName = t.string,
    screenshotId = t.string,
    description = t.string,
    logUrl = t.string,
    systemInfo = t.interface({
        manufacturer = t.string,
        deviceName = t.string,
        baseOs = t.string,
        systemVersion = t.string,
        appVersion = t.string,
        networkType = t.string,
    }),
    additionalInfo = t.strictInterface({
        screen = t.string,
        locale = t.string,
        clientChannel = t.string,
        coreScriptVersion = t.string,
    }),
})
local u96 = t.interface({
    responseBody = t.strictInterface({issue = t.interface({id = t.string})}),
    responseCode = t.number,
})
local u100 = UrlBuilder_3.new({path = "feedback/v1/issues", base = Url.APIS_URL})

return function(a1, a2)
    -- Line: 65
    -- upvalues: u85 (val), u57 (val), mutedError (val), formatBugReportContent (val)
    -- upvalues: FFlagInAppBugReporterReportMenuEntry (val), isInAppFeedbackAbuseReportEnabled (val)
    -- upvalues: SharedConstants (val), u100 (val), StatusCodes (val), Promise (val), BugReporterErrorType (val)
    -- upvalues: u96 (val), tutils (val)
    local v1, v2 = u85(a2)

    if not _G.__TEST_SUITE_PACKAGE__ and not _G.__TESTEZ_RUNNING_TEST__ and not v1 then
        mutedError(v2)
    end

    local v3 = formatBugReportContent(a2, u57)
    local v4 = {}
    local WASM_ISSUE_CHANNEL = if not FFlagInAppBugReporterReportMenuEntry then
        SharedConstants.ISSUE_CHANNEL
    else
        if not isInAppFeedbackAbuseReportEnabled() then
            SharedConstants.ISSUE_CHANNEL
        else
            SharedConstants.WASM_ISSUE_CHANNEL
    v4.channel = WASM_ISSUE_CHANNEL
    v4.title = v3.title
    v4.description = v3.description
    v4.attachmentUniformResourceNames = if not FFlagInAppBugReporterReportMenuEntry
        or a2.screenshotId ~= "" then
        {(("%*:%*"):format(SharedConstants.SCREENSHOT_URN_PREFIX, a2.screenshotId))}
    else
        {}

    return (a1(
        u100(),
        "POST",
        {postBody = v4}
    )):andThen(
        function(a1)
            -- Line: 92
            -- upvalues: StatusCodes (upval), Promise (upval), BugReporterErrorType (upval), u96 (upval), tutils (upval)
            if a1.responseCode ~= StatusCodes.OK then
                return Promise.reject({
                    type = BugReporterErrorType.UnexpectedResponseCode,
                    message = ("Unexpected response code: %*"):format(a1.responseCode),
                })
            end

            local v1, v2 = u96(a1)

            if not v1 then
                return Promise.reject({
                    type = BugReporterErrorType.UnexpectedResponseBody,
                    message = ("Unexpected response body: %* \n%*"):format(v2, (tutils.toString(a1.responseBody))),
                })
            end

            return Promise.resolve(a1.responseBody)
        end,
        function(a1) -- Line: 109; upvalues: Promise (upval), BugReporterErrorType (upval)
            return Promise.reject({
                type = BugReporterErrorType.FailedToUploadBugReport,
                message = ("Request failure %* %*"):format(a1.StatusCode, a1.StatusMessage),
            })
        end
    )
end