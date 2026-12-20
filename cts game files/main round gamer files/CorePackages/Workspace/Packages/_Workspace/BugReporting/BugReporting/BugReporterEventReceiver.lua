-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BugReporting.BugReporting.BugReporterEventReceiver
-- Decompile time: 13.85 ms

local Parent = script:FindFirstAncestor("BugReporting").Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useUserExperiment = require(Parent.RoactAppExperiment).useUserExperiment
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay
local ScreenshotManager = require(Parent.TnSScreenshot).ScreenshotManager
local Signal = require(Parent.AppCommonLib).Signal

require(Parent.SystemInfoProtocol)

local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local reportDeviceLogs = require(Parent.LogReporting).reportDeviceLogs
local mutedError = require(Parent.Loggers).mutedError
local BugReporterCounterName = (require(script.Parent.BugReporterTypes)).BugReporterCounterName
local postBugReportApi = require(script.Parent.api.postBugReportApi)
local SharedConstants = require(script.Parent.SharedConstants)
local dependencies = require(script.Parent.dependencies)
local bugReporterService = dependencies.bugReporterService
local guiService = dependencies.guiService
local loggingProtocol = dependencies.loggingProtocol
local logReporterService = dependencies.logReporterService
local runService = dependencies.runService
local userInputService = dependencies.userInputService
local voiceChatService = dependencies.voiceChatService
local systemInfoProtocol = dependencies.systemInfoProtocol
local localPlayer = dependencies.localPlayer
local getPlaceId = dependencies.getPlaceId
local makeLogger = dependencies.makeLogger
local networking = dependencies.networking
local u98 = game:DefineFastFlag("InAppBugReporterIxpEnabled", false)
local u104 = game:DefineFastFlag("InAppBugReporterIxpBypass", false)

local function isVoiceEnabled(a1, a2) -- Line: 46; types: a1: userdata, a2: number
    local success, err = pcall(function() -- Line: 47; upvalues: a2 (val), a1 (val)
        if a2 then
            return a1:IsVoiceEnabledForUserIdAsync(a2)
        end

        return false
    end)
    return success and err
end

local function safeReportDeviceLogs(a1, a2, a3, a4)
    -- Line: 58
    -- upvalues: reportDeviceLogs (val), mutedError (val)
    -- types: a1: userdata, a2: number, a3: number, a4: boolean
    local success, err = pcall(function()
        -- Line: 64
        -- upvalues: reportDeviceLogs (upval), a1 (val), a2 (val), a3 (val), a4 (val)
        return reportDeviceLogs(a1, a2, a3, a4).url
    end)

    if not success then
        mutedError((("Failed to report device logs: %*"):format(err)))
    end

    return success and err or ""
end

return React.memo(function()
    -- Line: 76
    -- upvalues: useDispatch (val), getPlaceId (val), u104 (val), u98 (val), useUserExperiment (val)
    -- upvalues: AppUserLayers (val), bugReporterService (val), React (val), localPlayer (val), voiceChatService (val)
    -- upvalues: logReporterService (val), reportDeviceLogs (val), mutedError (val), BugReporterCounterName (val)
    -- upvalues: postBugReportApi (val), networking (val), Dash (val), SetCurrentToastMessage (val), makeLogger (val)
    -- upvalues: loggingProtocol (val), Signal (val), ScreenshotManager (val), SetCentralOverlay (val)
    -- upvalues: CentralOverlayType (val), guiService (val), runService (val), userInputService (val)
    -- upvalues: systemInfoProtocol (val), SharedConstants (val)
    local u1 = useDispatch()
    local u3 = getPlaceId()
    local v1 = nil

    if u104 then
        v1 = true
    elseif u98 then
        v1 = useUserExperiment(
            {AppUserLayers.ConsumerPlatformsBugReporting},
            function(a1) -- Line: 86; upvalues: AppUserLayers (upval)
                local v1 = a1[AppUserLayers.ConsumerPlatformsBugReporting] or {}
                return v1.inAppBugReportingEnabled or nil
            end
        )
    end

    local u21 = v1

    if u21 then
        u21 = bugReporterService

        if u21 then
            u21 = bugReporterService:IsAvailable()
        end
    end

    local v2 = {u1, u3}
    local u32 = React.useCallback(
        function(a1, a2)
            -- Line: 96
            -- upvalues: localPlayer (upval), voiceChatService (upval), logReporterService (upval), u3 (val)
            -- upvalues: reportDeviceLogs (upval), mutedError (upval), BugReporterCounterName (upval)
            -- upvalues: postBugReportApi (upval), networking (upval), Dash (upval), u1 (val)
            -- upvalues: SetCurrentToastMessage (upval)
            local UserId

            if not localPlayer then
                UserId = 0
            else
                UserId = localPlayer.UserId

                if not UserId then
                    UserId = 0
                end
            end

            local DisplayName = localPlayer and localPlayer.DisplayName or ""
            local u10 = voiceChatService
            local success, err = pcall(function() -- Line: 47; upvalues: UserId (val), u10 (val)
                if UserId then
                    return u10:IsVoiceEnabledForUserIdAsync(UserId)
                end

                return false
            end)
            local u18 = success and err
            local u19 = logReporterService
            local u20 = u3
            local success_2, err_2 = pcall(function()
                -- Line: 64
                -- upvalues: reportDeviceLogs (upval), u19 (val), UserId (val), u20 (val), u18 (val)
                return reportDeviceLogs(u19, UserId, u20, u18).url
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
                networking,
                Dash.join(
                    a2,
                    {
                        userId = UserId,
                        userDisplayName = DisplayName,
                        logUrl = success_2 and err_2 or "",
                    }
                )
            )):andThen(function(a1_2)
                -- Line: 115
                -- upvalues: a1 (val), BugReporterCounterName (upval), u1 (upval), SetCurrentToastMessage (upval)
                a1.reportCounter(BugReporterCounterName.ReportSucceeded)

                a1.reportMilestone(
                    BugReporterCounterName.ReportSucceeded,
                    {issueId = a1_2.issue.id}
                )

                u1(
                    SetCurrentToastMessage({toastMessage = "Feature.InAppBugReporting.Message.ToastSuccess"})
                )
            end)):catch(function(a1_2)
                -- Line: 123
                -- upvalues: a1 (val), a2 (val), u1 (upval), SetCurrentToastMessage (upval)
                a1.reportError(
                    a1_2.type,
                    {screen = a2.additionalInfo.screen, message = a1_2.message}
                )

                u1(
                    SetCurrentToastMessage({toastMessage = "Feature.InAppBugReporting.Message.ToastFailure"})
                )
            end)
        end,
        v2
    )
    local v3 = {u1, u21, u32}

    React.useEffect(
        function()
            -- Line: 137
            -- upvalues: u21 (val), bugReporterService (upval), makeLogger (upval), loggingProtocol (upval)
            -- upvalues: Signal (upval), BugReporterCounterName (upval), ScreenshotManager (upval), u1 (val)
            -- upvalues: SetCentralOverlay (upval), CentralOverlayType (upval), guiService (upval), runService (upval)
            -- upvalues: userInputService (upval), systemInfoProtocol (upval), u32 (val), SharedConstants (upval)
            local u9 = nil

            if u21 and bugReporterService then
                u9 = bugReporterService.BugReportRequested:Connect(function(a1)
                    -- Line: 141
                    -- upvalues: makeLogger (upval), loggingProtocol (upval), Signal (upval)
                    -- upvalues: BugReporterCounterName (upval), ScreenshotManager (upval), u1 (upval)
                    -- upvalues: SetCentralOverlay (upval), CentralOverlayType (upval), guiService (upval)
                    -- upvalues: runService (upval), userInputService (upval), systemInfoProtocol (upval), u32 (upval)
                    -- upvalues: SharedConstants (upval)
                    -- types: a1: string
                    local u4 = makeLogger(loggingProtocol, a1)
                    local u7 = Signal.new()

                    u4.reportCounter(BugReporterCounterName.ReportInitiated)

                    local v1 = ScreenshotManager
                    local SCREENSHOT_BUCKET = SharedConstants.SCREENSHOT_BUCKET

                    v1:TakeScreenshotWithCallback(
                        function(a1)
                            -- Line: 147
                            -- upvalues: u4 (val), BugReporterCounterName (upval), u7 (val)
                            -- types: a1: string
                            u4.reportCounter(
                                BugReporterCounterName.ScreenshotUploaded,
                                {screenshotRemoteId = a1}
                            )

                            u7:fire(a1)
                        end,
                        function(a1)
                            -- Line: 150
                            -- upvalues: u4 (val), BugReporterCounterName (upval), u1 (upval), SetCentralOverlay (upval)
                            -- upvalues: CentralOverlayType (upval), guiService (upval), runService (upval)
                            -- upvalues: userInputService (upval), systemInfoProtocol (upval), u7 (val), u32 (upval)
                            -- types: a1: string
                            u4.reportCounter(
                                BugReporterCounterName.ScreenshotCaptured,
                                {screenshotLocalId = a1}
                            )

                            u1(
                                SetCentralOverlay(
                                    CentralOverlayType.BugReporter,
                                    {
                                        guiService = guiService,
                                        runService = runService,
                                        userInputService = userInputService,
                                        systemInfoProtocol = systemInfoProtocol,
                                        screenshotLocalId = a1,
                                        onScreenshotUploaded = u7,
                                        onSubmitBugReport = u32,
                                        logger = u4,
                                    }
                                )
                            )
                        end,
                        SCREENSHOT_BUCKET
                    )
                end)
            end

            return function() -- Line: 166; upvalues: u9 (ref)
                if u9 then
                    u9:Disconnect()
                end
            end
        end,
        v3
    )
end)