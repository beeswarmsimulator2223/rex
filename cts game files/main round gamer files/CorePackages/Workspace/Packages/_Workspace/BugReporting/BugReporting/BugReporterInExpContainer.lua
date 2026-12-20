-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BugReporting.BugReporting.BugReporterInExpContainer
-- Decompile time: 15.86 ms

local Parent = script:FindFirstAncestor("BugReporting").Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local ScreenshotManager = require(Parent.TnSScreenshot).ScreenshotManager
local AppCommonLib = require(Parent.AppCommonLib)
local reportDeviceLogs = require(Parent.LogReporting).reportDeviceLogs
local mutedError = require(Parent.Loggers).mutedError
local BugReporterInExpBackdrop = require(script.Parent.BugReporterInExpBackdrop)
local BugReporterModalContainer = require(script.Parent.BugReporterModalContainer)
local BugReporterCounterName = (require(script.Parent.BugReporterTypes)).BugReporterCounterName
local postBugReportApi = require(script.Parent.api.postBugReportApi)
local SharedConstants = require(script.Parent.SharedConstants)
local FFlagBugReporterInExpShowBeforeScreenshot = require(script.Parent.Flags.FFlagBugReporterInExpShowBeforeScreenshot)
local dependencies = require(script.Parent.dependencies)
local u70 = game:DefineFastFlag("BugReportOmitDeviceLogUserId", false)
local guiService = dependencies.guiService
local runService = dependencies.runService
local userInputService = dependencies.userInputService

local function isVoiceEnabled(a1, a2) -- Line: 52; types: a1: userdata, a2: number
    local success, err = pcall(function() -- Line: 53; upvalues: a2 (val), a1 (val)
        if a2 then
            return a1:IsVoiceEnabledForUserIdAsync(a2)
        end

        return false
    end)
    return success and err
end

local function safeReportDeviceLogs(a1, a2, a3, a4)
    -- Line: 64
    -- upvalues: u70 (val), reportDeviceLogs (val), mutedError (val)
    -- types: a1: userdata, a2: number, a3: number, a4: boolean
    local success, err = pcall(function()
        -- Line: 70
        -- upvalues: u70 (upval), reportDeviceLogs (upval), a1 (val), a2 (val), a3 (val), a4 (val)
        local v1 = if not u70 then
            reportDeviceLogs(a1, a2, a3, a4)
        else
            reportDeviceLogs(
                a1,
                a2,
                a3,
                a4,
                {omitUserId = true}
            )
        return v1.url
    end)

    if not success then
        mutedError((("Failed to report device logs: %*"):format(err)))
    end

    return success and err or ""
end

return function(a1)
    -- Line: 96
    -- upvalues: React (val), dependencies (val), AppCommonLib (val), BugReporterCounterName (val)
    -- upvalues: ScreenshotManager (val), SharedConstants (val), FFlagBugReporterInExpShowBeforeScreenshot (val)
    -- upvalues: runService (val), u70 (val), reportDeviceLogs (val), mutedError (val), postBugReportApi (val)
    -- upvalues: Dash (val), BugReporterInExpBackdrop (val), BugReporterModalContainer (val), guiService (val)
    -- upvalues: userInputService (val)
    -- types: a1: table
    local v1, u5 = React.useState(nil)
    local onClose = a1.onClose

    React.useEffect(
        function()
            -- Line: 102
            -- upvalues: dependencies (upval), AppCommonLib (upval), BugReporterCounterName (upval)
            -- upvalues: ScreenshotManager (upval), u5 (val), SharedConstants (upval), onClose (val)
            -- upvalues: FFlagBugReporterInExpShowBeforeScreenshot (upval), runService (upval)
            local u5_2 = dependencies.makeLogger(dependencies.loggingProtocol, "reportMenu")
            local u9 = AppCommonLib.Signal.new()
            local u10 = true

            u5_2.reportCounter(BugReporterCounterName.ReportInitiated)

            local v1 = ScreenshotManager
            local SCREENSHOT_BUCKET = SharedConstants.SCREENSHOT_BUCKET
            v1 = v1:TakeScreenshotWithCallback(
                function(a1)
                    -- Line: 109
                    -- upvalues: u5_2 (val), BugReporterCounterName (upval), u9 (val)
                    -- types: a1: string
                    u5_2.reportCounter(
                        BugReporterCounterName.ScreenshotUploaded,
                        {screenshotRemoteId = a1}
                    )

                    u9:fire(a1)
                end,
                function(a1)
                    -- Line: 112
                    -- upvalues: u5_2 (val), BugReporterCounterName (upval), u10 (ref), u5 (upval), u9 (val)
                    -- types: a1: string
                    u5_2.reportCounter(
                        BugReporterCounterName.ScreenshotCaptured,
                        {screenshotLocalId = a1}
                    )

                    if u10 then
                        u5({logger = u5_2, screenshotLocalId = a1, onScreenshotUploaded = u9})
                    end
                end,
                SCREENSHOT_BUCKET
            )

            if not v1 then
                onClose()
            end

            local u38 = nil

            if FFlagBugReporterInExpShowBeforeScreenshot and v1 then
                local u28 = 2
                u38 = runService.Heartbeat:Connect(function()
                    -- Line: 131
                    -- upvalues: u28 (ref), u38 (ref), u10 (ref), u5 (upval), u5_2 (val), u9 (val)
                    u28 = u28 - 1

                    if u28 > 0 then
                        return
                    end

                    if u38 then
                        u38:Disconnect()

                        u38 = nil
                    end

                    if u10 then
                        u5(function(a1) -- Line: 142; upvalues: u5_2 (upval), u9 (upval); types: a1: table?
                            return a1 or {screenshotLocalId = "", logger = u5_2, onScreenshotUploaded = u9}
                        end)
                    end
                end)
            end

            return function() -- Line: 154; upvalues: u10 (ref), u38 (ref)
                u10 = false

                if u38 then
                    u38:Disconnect()
                end
            end
        end,
        {}
    )

    local onReportComplete = a1.onReportComplete
    local v2 = {onReportComplete}
    local v3 = React.useCallback(
        function(a1, a2)
            -- Line: 164
            -- upvalues: dependencies (upval), u70 (upval), reportDeviceLogs (upval), mutedError (upval)
            -- upvalues: BugReporterCounterName (upval), postBugReportApi (upval), Dash (upval), onReportComplete (val)
            local UserId
            local localPlayer = dependencies.localPlayer

            if not localPlayer then
                UserId = 0
            else
                UserId = localPlayer.UserId

                if not UserId then
                    UserId = 0
                end
            end

            local DisplayName = localPlayer and localPlayer.DisplayName or ""
            local logReporterService = dependencies.logReporterService
            local u14 = dependencies.getPlaceId()
            local voiceChatService = dependencies.voiceChatService
            local success, err = pcall(function() -- Line: 53; upvalues: UserId (val), voiceChatService (val)
                if UserId then
                    return voiceChatService:IsVoiceEnabledForUserIdAsync(UserId)
                end

                return false
            end)
            local u24 = success and err
            local success_2, err_2 = pcall(function()
                -- Line: 70
                -- upvalues: u70 (upval), reportDeviceLogs (upval), logReporterService (val), UserId (val), u14 (val)
                -- upvalues: u24 (val)
                local v1 = if not u70 then
                    reportDeviceLogs(logReporterService, UserId, u14, u24)
                else
                    reportDeviceLogs(
                        logReporterService,
                        UserId,
                        u14,
                        u24,
                        {omitUserId = true}
                    )
                return v1.url
            end)

            if not success_2 then
                mutedError((("Failed to report device logs: %*"):format(err_2)))
            end

            a1.reportCounter(BugReporterCounterName.ReportSubmitted)

            a1.reportMilestone(
                BugReporterCounterName.ReportSubmitted,
                {screen = a2.additionalInfo.screen}
            )

            ;((postBugReportApi(
                dependencies.networking,
                Dash.join(
                    a2,
                    {
                        userId = UserId,
                        userDisplayName = DisplayName,
                        logUrl = success_2 and err_2 or "",
                    }
                )
            )):andThen(function(a1_2)
                -- Line: 188
                -- upvalues: a1 (val), BugReporterCounterName (upval), onReportComplete (upval)
                a1.reportCounter(BugReporterCounterName.ReportSucceeded)

                a1.reportMilestone(
                    BugReporterCounterName.ReportSucceeded,
                    {issueId = a1_2.issue.id}
                )

                onReportComplete(true)
            end)):catch(function(a1_2) -- Line: 193; upvalues: a1 (val), a2 (val), onReportComplete (upval)
                a1.reportError(
                    a1_2.type,
                    {screen = a2.additionalInfo.screen, message = a1_2.message}
                )

                onReportComplete(false)
            end)
        end,
        v2
    )

    if v1 == nil then
        return nil
    end

    return React.createElement(
        BugReporterInExpBackdrop,
        nil,
        {
            Modal = React.createElement(
                BugReporterModalContainer,
                {
                    screen = "InExperienceReportMenu",
                    guiService = guiService,
                    runService = runService,
                    userInputService = userInputService,
                    systemInfoProtocol = dependencies.systemInfoProtocol,
                    screenshotLocalId = v1.screenshotLocalId,
                    onScreenshotUploaded = v1.onScreenshotUploaded,
                    onSubmitBugReport = v3,
                    logger = v1.logger,
                    onDismiss = onClose,
                }
            ),
        }
    )
end