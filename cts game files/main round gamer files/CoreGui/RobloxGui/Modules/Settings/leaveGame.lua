-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.leaveGame
-- Decompile time: 9.64 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local Players = game:GetService("Players")
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableGameLeftMessage = SharedFlags.FFlagEnableGameLeftMessage
local FFlagSurvBloxEventTypeEnabled = SharedFlags.FFlagSurvBloxEventTypeEnabled
local EngineFeature = game:GetEngineFeature("RbxAnalyticsServiceExposePlaySessionId")
local isExitModalRemoved = require(RobloxGui.Modules.Settings.Flags.isExitModalRemoved)
local FFlagErrorPromptUseLeaveGameHelper = SharedFlags.FFlagErrorPromptUseLeaveGameHelper
local isPioneerLaunch = (require(CorePackages.Workspace.Packages.PioneerUtils)).isPioneerLaunch
local u61 = FFlagErrorPromptUseLeaveGameHelper

if not u61 then
    u61 = isPioneerLaunch()
end

local u70 = require(CorePackages.Workspace.Packages.VoiceChatCore).Flags.GetFFlagVoiceVolumeControlsEnableVoiceVolumeImpressionsTelemetry()
local FFlagLeaveGameButtonKeepsFocusWhileLeaving = require(RobloxGui.Modules.Settings.Flags.FFlagLeaveGameButtonKeepsFocusWhileLeaving)
local PerfUtils = require(RobloxGui.Modules.Common.PerfUtils)
local Cryo = require(CorePackages.Packages.Cryo)
local MessageBus = require(CorePackages.Workspace.Packages.MessageBus).MessageBus
local ExperienceService = require(CorePackages.Workspace.Packages.ExperienceService).ExperienceService
local SurveyEventPublisher = require(CorePackages.Workspace.Packages.OnPlatformSurveys.SurveyEventPublisher)
local WebViewEventType = require(CorePackages.Workspace.Packages.OnPlatformSurveys.WebViewEventType)
local u121 = require(script:FindFirstAncestor("Settings").Analytics.CoreGuiFinalStateAnalytics).new()

;(RobloxGui:WaitForChild("Modules")):WaitForChild("TenFootInterface")

local GetFFlagEnableInGameMenuDurationLogger = require(RobloxGui.Modules.Common.Flags.GetFFlagEnableInGameMenuDurationLogger)
local FFlagLeaveActionChromeShortcutTelemetry = require(RobloxGui.Modules.Chrome.Flags.FFlagLeaveActionChromeShortcutTelemetry)
local GetDefaultQualityLevel = require(CorePackages.Workspace.Packages.AppCommonLib).GetDefaultQualityLevel
local Constants = require(((RobloxGui.Modules:WaitForChild("InGameMenu")):WaitForChild("Resources")):WaitForChild("Constants"))
local ReactSchedulingTracker = require(RobloxGui.Modules.Common.ReactSchedulingTracker)
local default = if not u70 then
    nil
else
    if u61 then
        nil
    else
        require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default

return function(a1, a2)
    -- Line: 65
    -- upvalues: u61 (val), FFlagEnableGameLeftMessage (val), MessageBus (val), Constants (val)
    -- upvalues: GetFFlagEnableInGameMenuDurationLogger (val), PerfUtils (val), ReactSchedulingTracker (val)
    -- upvalues: CorePackages (val), FFlagLeaveGameButtonKeepsFocusWhileLeaving (val), GuiService (val)
    -- upvalues: EngineFeature (val), RbxAnalyticsService (val), FFlagLeaveActionChromeShortcutTelemetry (val)
    -- upvalues: Cryo (val), FFlagSurvBloxEventTypeEnabled (val), SurveyEventPublisher (val), WebViewEventType (val)
    -- upvalues: Players (val), u121 (val), u70 (val), default (ref), RobloxGui (val), RunService (val)
    -- upvalues: ExperienceService (val), GetDefaultQualityLevel (val), isExitModalRemoved (val)
    -- types: a1: boolean, a2: table?
    local v1 = u61

    if v1 then
        v1 = false

        if a2 ~= nil then
            v1 = a2.skipSessionTelemetry == true
        end
    end

    if FFlagEnableGameLeftMessage then
        if not a2 or not a2.inhibitAppRating then
            MessageBus.publish(
                Constants.OnAppRatingPromptEventDescriptor,
                {gameTime = game:getGameTime()}
            )
        end
    end

    if GetFFlagEnableInGameMenuDurationLogger() and not v1 then
        PerfUtils.leavingGame()
    end

    ReactSchedulingTracker:reportSession()

    local v2 = require(CorePackages.Workspace.Packages.Memory).MemoryTracker()

    if v2 then
        v2:destroy()
    end

    if not FFlagLeaveGameButtonKeepsFocusWhileLeaving or not a2 or not a2.keepSelection then
        GuiService.SelectedCoreObject = nil
    end

    local v3 = ""

    if EngineFeature then
        v3 = RbxAnalyticsService:GetPlaySessionId()
    end

    local v4 = {confirmed = Constants.AnalyticsConfirmedName}
    v4.universeid = tostring(game.GameId)
    v4.source = Constants.AnalyticsLeaveGameSource
    v4.playsessionid = v3

    if FFlagLeaveActionChromeShortcutTelemetry and a2 and a2.telemetryFields then
        v4 = Cryo.Dictionary.join(v4, a2.telemetryFields)
    end

    RbxAnalyticsService:SetRBXEventStream(Constants.AnalyticsTargetName, if not a2 then Constants.AnalyticsInGameMenuName else if not a2.telemetryContext then Constants.AnalyticsInGameMenuName else a2.telemetryContext, Constants.AnalyticsLeaveGameName, v4)

    if a1 then
        if not FFlagSurvBloxEventTypeEnabled then
            local v5 = {chromeSeenCount = tostring(0)}
            MessageBus.publish(
                Constants.OnSurveyEventDescriptor,
                {
                    eventType = Constants.SurveyEventType,
                    userId = tostring(Players.LocalPlayer.UserId),
                    customProps = v5,
                }
            )
        else
            SurveyEventPublisher.publishSurveyEvent(WebViewEventType.LeaveButtonClick)
        end
    end

    u121:sendCoreGuiFinalAnalytic()

    if u70 and not v1 then
        if u61 then
            default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
        end

        default:ReportVoiceVolumeImpressionsIfNeeded()
    end

    RunService.RenderStepped:wait()
    RunService.RenderStepped:wait()

    if a2 and a2.leaveReason then
        ExperienceService:LeaveExperienceWithReason(a2.leaveReason)

        settings().Rendering.QualityLevel = GetDefaultQualityLevel()

        return
    end

    if not isExitModalRemoved or not a2 or not a2.shouldNativeExit then
        game:Shutdown()
    end

    settings().Rendering.QualityLevel = GetDefaultQualityLevel()

    if isExitModalRemoved and a2 and a2.shouldNativeExit then
        GuiService:BroadcastNotification("", (GuiService:GetNotificationTypeList()).NATIVE_EXIT)
    end
end