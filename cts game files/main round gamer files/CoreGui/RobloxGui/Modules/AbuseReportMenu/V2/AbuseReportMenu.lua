-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.V2.AbuseReportMenu
-- Decompile time: 9.21 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local LocalizationService = game:GetService("LocalizationService")
local RunService = game:GetService("RunService")
local RobloxGui = CoreGui.RobloxGui
local AbuseReportMenu = script:FindFirstAncestor("AbuseReportMenu")
local CoreScriptsRootProvider = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon).CoreScriptsRootProvider
local React = require(CorePackages.Packages.React)
local requestInternalWrapper = require(CorePackages.Workspace.Packages.Http).NetworkLayers.requestInternalWrapper
local RoactNetworking = require(CorePackages.Workspace.Packages.RoactServiceTags).RoactNetworking
local RoactServices = require(CorePackages.Workspace.Packages.RoactServices).RoactServices
local FocusNavigationUtils = require(CorePackages.Workspace.Packages.FocusNavigationUtils)
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusRoot = FocusNavigationUtils.FocusRoot
local useRegistryEntry = FocusNavigationUtils.FocusNavigableSurfaceRegistry.useRegistryEntry
local DynamicReportInExpContainer = require(CorePackages.Workspace.Packages.GenericAbuseReporting.DynamicReportInExpContainer)
local Localization = require(CorePackages.Workspace.Packages.InExperienceLocales).Localization
local LocalizationProvider = require(CorePackages.Workspace.Packages.Localization).LocalizationProvider
local default = require(RobloxGui.Modules.VoiceChat.VoiceChatServiceManager).default
local useCaptureScreenshotV2 = require(AbuseReportMenu.Hooks.useCaptureScreenshotV2)
local useSettingsHubCloseButton = require(script.Parent.useSettingsHubCloseButton)
local isAbuseReportMenuOpenCloseSignalEnabled = require(AbuseReportMenu.Flags.isAbuseReportMenuOpenCloseSignalEnabled)
local FFlagReportFocusNavCloseButton = require(AbuseReportMenu.Flags.FFlagReportFocusNavCloseButton)
local FIntAbuseReportTabClearCapturedScreenshotOnCloseFixDelay = require(AbuseReportMenu.Flags.FIntAbuseReportTabClearCapturedScreenshotOnCloseFixDelay)
local safetyServiceSignals = require(script.Parent.safetyServiceSignals)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagInAppBugReporterReportMenuEntry = SharedFlags.FFlagInAppBugReporterReportMenuEntry
local GetFFlagEnableInAppBugReporting = SharedFlags.GetFFlagEnableInAppBugReporting
local inExpChatMessagesLoader = require(script.Parent.inExpChatMessagesLoader)
local inExpVoiceUsersLoader = require(script.Parent.inExpVoiceUsersLoader)
local setTimeout = (require(CorePackages.Packages.LuauPolyfill)).setTimeout

local function shouldEmitMenuOpenCloseSignal() -- Line: 45; upvalues: isAbuseReportMenuOpenCloseSignalEnabled (val)
    return isAbuseReportMenuOpenCloseSignalEnabled()
end

local function AbuseReportMenuContentInner(a1)
    -- Line: 81
    -- upvalues: useRegistryEntry (val), FocusNavigableSurfaceIdentifierEnum (val), FFlagReportFocusNavCloseButton (val)
    -- upvalues: useSettingsHubCloseButton (val), React (val), FocusRoot (val), DynamicReportInExpContainer (val)
    -- upvalues: inExpChatMessagesLoader (val), inExpVoiceUsersLoader (val), default (val)
    -- types: a1: table
    local v1 = useRegistryEntry(FocusNavigableSurfaceIdentifierEnum.CentralOverlay) == nil
    local v2 = nil
    local v3 = nil

    if FFlagReportFocusNavCloseButton then
        local v4, v5 = useSettingsHubCloseButton(a1.getSettingsHubRef, a1.isReportTabVisible)
        v2 = v4
        v3 = v5
    end

    local createElement = React.createElement
    local v6 = {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 0),
        Size = UDim2.new(1, 0, 1, 0),
    }
    local v7 = {}
    local createElement_2 = React.createElement
    local v8 = {isIsolated = true}
    local v9 = {Size = UDim2.new(1, 0, 1, 0)}
    v9.SelectionBehaviorUp = if not FFlagReportFocusNavCloseButton then
        nil
    else
        if v2 == nil then nil else Enum.SelectionBehavior.Escape
    v9.NextSelectionUp = v2
    v8.frameProps = v9
    v8.isFocusable = v1
    v8.isAutoFocusRoot = if not FFlagReportFocusNavCloseButton then true else not v3
    v8.surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.RouterView
    v7.FocusNavigationCoreScriptsWrapper = createElement_2(
        FocusRoot,
        v8,
        {
            DynamicReportInExpContainer = React.createElement(
                DynamicReportInExpContainer,
                {
                    onClose = a1.onClose,
                    isReportTabVisible = a1.isReportTabVisible,
                    reportAnythingSnapshotRef = a1.reportAnythingSnapshotRef,
                    inExpChatMessagesLoader = inExpChatMessagesLoader,
                    inExpVoiceUsersLoader = inExpVoiceUsersLoader,
                    voiceChatServiceManager = default,
                    preselectedPlayer = a1.preselectedPlayer,
                    onReportFinish = a1.onReportFinish,
                    isInAppBugReportAvailable = a1.isInAppBugReportAvailable,
                    openInAppBugReport = a1.openInAppBugReport,
                }
            ),
        }
    )

    return createElement("Frame", v6, v7)
end

local function AbuseReportMenuContent(a1)
    -- Line: 134
    -- upvalues: React (val), useCaptureScreenshotV2 (val), isAbuseReportMenuOpenCloseSignalEnabled (val)
    -- upvalues: safetyServiceSignals (val), setTimeout (val)
    -- upvalues: FIntAbuseReportTabClearCapturedScreenshotOnCloseFixDelay (val)
    -- upvalues: FFlagInAppBugReporterReportMenuEntry (val), GetFFlagEnableInAppBugReporting (val), CorePackages (val)
    -- upvalues: RunService (val), AbuseReportMenuContentInner (val), FFlagReportFocusNavCloseButton (val)
    -- types: a1: table
    local u4, u5 = React.useState(false)
    local v1, u10 = React.useState(nil)
    local u12 = useCaptureScreenshotV2()
    local u16 = React.useRef(a1.hideReportTab)
    u16.current = a1.hideReportTab
    local u21 = React.useRef(a1.showReportTab)
    u21.current = a1.showReportTab
    local u26 = React.useRef(false)
    local u30 = React.useRef(false)
    local useEffect = React.useEffect
    local v2 = {
        a1.registerOnReportTabHidden,
        a1.registerSetNextPlayerToReport,
        a1.registerOnSettingsHidden,
        a1.registerOnReportTabDisplaying,
        u12.captureIfApplicable,
        u12.getIsCapturing,
        u12.reset,
    }

    useEffect(
        function()
            -- Line: 159
            -- upvalues: u26 (val), u5 (val), u12 (val), u16 (val), u21 (val), a1 (val), u30 (val), u10 (val)
            -- upvalues: isAbuseReportMenuOpenCloseSignalEnabled (upval), safetyServiceSignals (upval)
            -- upvalues: setTimeout (upval), FIntAbuseReportTabClearCapturedScreenshotOnCloseFixDelay (upval)
            a1.registerOnReportTabDisplaying(function()
                -- Line: 160
                -- upvalues: u26 (upval), u5 (upval), u12 (upval), u16 (upval), u21 (upval)
                if u26.current then
                    return
                end

                u26.current = true
                u5(true)
                u12.captureIfApplicable({hide = u16.current, show = u21.current})
            end)

            a1.registerOnReportTabHidden(function()
                -- Line: 177
                -- upvalues: u12 (upval), u26 (upval), u30 (upval), u5 (upval), u10 (upval)
                -- upvalues: isAbuseReportMenuOpenCloseSignalEnabled (upval), safetyServiceSignals (upval)
                if u12.getIsCapturing() then
                    return
                end

                u26.current = false
                u30.current = false

                u5(false)
                u10(nil)

                if isAbuseReportMenuOpenCloseSignalEnabled() then
                    safetyServiceSignals.reportMenuTabClose()
                end
            end)

            a1.registerSetNextPlayerToReport(function(a1) -- Line: 193; upvalues: u10 (upval); types: a1: userdata
                u10(a1)
            end)

            a1.registerOnSettingsHidden(function()
                -- Line: 197
                -- upvalues: setTimeout (upval), u26 (upval), u12 (upval)
                -- upvalues: FIntAbuseReportTabClearCapturedScreenshotOnCloseFixDelay (upval)
                setTimeout(
                    function() -- Line: 204; upvalues: u26 (upval), u12 (upval)
                        if not u26.current then
                            u12.reset()
                        end
                    end,
                    FIntAbuseReportTabClearCapturedScreenshotOnCloseFixDelay
                )
            end)
        end,
        v2
    )

    local useEffect_2 = React.useEffect
    v2 = {u4, u12.isScreenshotTaken, u12.isCaptureApplicable}

    useEffect_2(
        function()
            -- Line: 227
            -- upvalues: u4 (val), u30 (val), isAbuseReportMenuOpenCloseSignalEnabled (upval), u12 (val)
            -- upvalues: safetyServiceSignals (upval)
            if u4 and not u30.current then
                if not isAbuseReportMenuOpenCloseSignalEnabled() then
                    return
                end

                if not u12.isCaptureApplicable or u12.isScreenshotTaken then
                    u30.current = true
                    safetyServiceSignals.reportMenuTabOpen()
                end
            end
        end,
        v2
    )

    local v3 = FFlagInAppBugReporterReportMenuEntry
        and GetFFlagEnableInAppBugReporting()
            and require(CorePackages.Workspace.Packages.BugReporting).isInAppFeedbackAbuseReportEnabled()
    local v4 = if not FFlagInAppBugReporterReportMenuEntry or not GetFFlagEnableInAppBugReporting() then
        nil
    else
        React.useCallback(
            function() -- Line: 256; upvalues: RunService (upval), CorePackages (upval)
                RunService.Heartbeat:Once(function() -- Line: 257; upvalues: CorePackages (upval)
                    require(CorePackages.Workspace.Packages.BugReporting).GetInExpBugReportStore(false).open()
                end)
            end,
            {}
        )
    local createElement = React.createElement
    local v5 = {
        isReportTabVisible = u4,
        preselectedPlayer = v1,
        reportAnythingSnapshotRef = u12.snapshotRef,
    }
    v5.getSettingsHubRef = if not FFlagReportFocusNavCloseButton then nil else a1.getSettingsHubRef
    v5.onClose = a1.hideReportTab

    function v5.onReportFinish() -- Line: 269; upvalues: u10 (val)
        u10(nil)
    end

    v5.isInAppBugReportAvailable = v3
    v5.openInAppBugReport = if not FFlagInAppBugReporterReportMenuEntry then
        nil
    else
        if not GetFFlagEnableInAppBugReporting() then nil else v4

    return createElement(AbuseReportMenuContentInner, v5)
end

return function(a1)
    -- Line: 279
    -- upvalues: Localization (val), LocalizationService (val), React (val), CoreScriptsRootProvider (val)
    -- upvalues: LocalizationProvider (val), RoactServices (val), RoactNetworking (val), requestInternalWrapper (val)
    -- upvalues: HttpService (val), AbuseReportMenuContent (val)
    -- types: a1: table
    local v1 = Localization.new(LocalizationService.RobloxLocaleId)
    local createElement = React.createElement
    local createElement_2 = React.createElement
    local v2 = {}
    local createElement_3 = React.createElement
    local ServiceProvider = RoactServices.ServiceProvider
    local v3 = {}
    local v4 = {}
    v4[RoactNetworking] = (requestInternalWrapper(HttpService))
    v3.services = v4
    v2.ServicesProvider = createElement_3(
        ServiceProvider,
        v3,
        {AbuseReportMenuContent = React.createElement(AbuseReportMenuContent, a1)}
    )

    return createElement(
        CoreScriptsRootProvider,
        nil,
        createElement_2(
            LocalizationProvider,
            {localization = v1},
            v2
        )
    )
end