-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BugReporting.BugReporting.useBugReporterModalProps
-- Decompile time: 16.96 ms

local Parent = script:FindFirstAncestor("BugReporting").Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)

require(Parent.AppCommonLib)

local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local RobloxLocaleIdKey = require(Parent.Localization).RobloxLocaleIdKey
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useNavigation = require(Parent.Navigation).useNavigation
local getCurrentRouteState = require(Parent.Navigation).getCurrentRouteState
local useCurrentCamera = require(Parent.RobloxAppHooks).useCurrentCamera
local useProperty = require(Parent.GuiObjectUtils).useProperty
local SystemInfoProtocol = require(Parent.SystemInfoProtocol).SystemInfoProtocol
local InfoNames = SystemInfoProtocol.InfoNames
local useStyle = require(Parent.UIBlox).Core.Style.useStyle

require(script.Parent.BugReporterModal)

local BugReporterCounterName = (require(script.Parent.BugReporterTypes)).BugReporterCounterName
local SharedConstants = require(script.Parent.SharedConstants)
local FFlagInAppBugReporterReportMenuEntry = require(Parent.SharedFlags).FFlagInAppBugReporterReportMenuEntry
local FFlagBugReporterInExpShowBeforeScreenshot = require(script.Parent.Flags.FFlagBugReporterInExpShowBeforeScreenshot)
local u83 = {
    [InfoNames.APP_VERSION] = "Feature.InAppBugReporting.Message.AppVersion",
    [InfoNames.DEVICE_NAME] = "Feature.InAppBugReporting.Message.DeviceName",
    [InfoNames.SYSTEM_VERSION] = "Feature.InAppBugReporting.Message.SystemVersion",
    [SharedConstants.SCREEN_SUMMARY_KEY] = "Feature.InAppBugReporting.Message.Screen",
}

local function validateCommentText(a1, a2, a3) -- Line: 58; types: a1: table, a2: string, a3: number
    local v1 = false
    local commmentTooShortError = nil

    if type(a2) == "string" and a2 ~= "" then
        if #a2 < a3 then
            commmentTooShortError = a1.commmentTooShortError
        end

        if a3 <= #a2 then
            v1 = true
        end

        return v1, commmentTooShortError
    end

    return v1, a1.commentEmptyError
end

local function makeDeviceLocalizationKeys(a1, a2)
    -- Line: 82
    -- upvalues: Dash (val), SharedConstants (val), u83 (val)
    -- types: a1: table, a2: table
    return Dash.reduce(
        SharedConstants.DEVICE_SUMMARY_ORDERED_KEYS,
        function(a1_2, a2_2) -- Line: 83; upvalues: a1 (val), a2 (val), u83 (upval)
            local v1 = a1[a2_2] or a2[a2_2] or ("Unknown (%*)"):format(a2_2)
            a1_2[a2_2] = {u83[a2_2], value = v1}

            return a1_2
        end,
        {}
    )
end

local function formatDeviceSummaryString(a1)
    -- Line: 90
    -- upvalues: Dash (val), SharedConstants (val)
    -- types: a1: table
    return table.concat(
        Dash.map(
            SharedConstants.DEVICE_SUMMARY_ORDERED_KEYS,
            function(a1_2) -- Line: 91; upvalues: a1 (val)
                return a1[a1_2]
            end
        ),
        "\n"
    )
end

local function v1(a1) -- Line: 98; upvalues: getCurrentRouteState (val)
    local v1 = getCurrentRouteState(a1)
    return v1 and v1.routeName or "Unknown"
end

local function round(a1) -- Line: 103; types: a1: number
    return (math.floor(a1 or 0.5))
end

return function(a1)
    -- Line: 107
    -- upvalues: useNavigation (val), useDispatch (val), useStyle (val), useCurrentCamera (val)
    -- upvalues: FFlagBugReporterInExpShowBeforeScreenshot (val), useProperty (val), React (val)
    -- upvalues: FFlagInAppBugReporterReportMenuEntry (val), getCurrentRouteState (val), SystemInfoProtocol (val)
    -- upvalues: makeDeviceLocalizationKeys (val), SharedConstants (val), useLocalization (val), Dash (val)
    -- upvalues: RobloxLocaleIdKey (val), BugReporterCounterName (val)
    -- types: a1: table
    local commentEmptyError, u72, v1
    local u2 = useNavigation()
    local u4 = useDispatch()
    local Tokens = useStyle().Tokens
    local v2 = useCurrentCamera()
    local ViewportSize = if not FFlagBugReporterInExpShowBeforeScreenshot then
        v2.ViewportSize
    else
        useProperty(v2, "ViewportSize")
    local useMemo = React.useMemo
    local v3 = {ViewportSize.X, ViewportSize.Y}
    local u23 = useMemo(
        function() -- Line: 116; upvalues: ViewportSize (val)
            return Vector2.new(math.floor(ViewportSize.X or 0.5), (math.floor(ViewportSize.Y or 0.5)))
        end,
        v3
    )
    local u27, u28 = React.useState("")
    local u32, u33 = React.useState(true)
    local u37, u38 = React.useState(0)
    local u42, u43 = React.useState("")
    local u47, u48 = React.useState(nil)
    local v4 = #(u42 or "")
    local useMemo_2 = React.useMemo
    local v5 = {a1.guiService}
    local u57 = useMemo_2(
        function() -- Line: 128; upvalues: a1 (val)
            local GuiInset_2
            _, GuiInset_2 = a1.guiService:GetGuiInset()

            return GuiInset_2.Y
        end,
        v5
    )

    if not FFlagInAppBugReporterReportMenuEntry then
        v1 = {u2}
        u72 = React.useMemo(
            function() -- Line: 137; upvalues: u2 (val), getCurrentRouteState (upval)
                local v1 = getCurrentRouteState(u2)
                return v1 and v1.routeName or "Unknown"
            end,
            v1
        )
    else
        local useMemo_3 = React.useMemo
        v1 = {u2, a1.screen}
        u72 = useMemo_3(
            function() -- Line: 134; upvalues: a1 (val), u2 (val), getCurrentRouteState (upval)
                local screen = a1.screen

                if not screen then
                    local v1 = getCurrentRouteState(u2)
                    screen = v1 and v1.routeName or "Unknown"
                end

                return screen
            end,
            v1
        )
    end

    local useMemo_5 = React.useMemo
    local v6 = {a1.systemInfoProtocol}
    local u79 = useMemo_5(
        function() -- Line: 140; upvalues: a1 (val), SystemInfoProtocol (upval)
            return (a1.systemInfoProtocol:getSystemInfo(SystemInfoProtocol.ALL_INFO_NAMES))
        end,
        v6
    )
    local u83 = useProperty(a1.userInputService, "OnScreenKeyboardSize")
    local v7 = {u79, u72}
    v6 = React.useMemo(
        function()
            -- Line: 146
            -- upvalues: makeDeviceLocalizationKeys (upval), u79 (val), SharedConstants (upval), u72 (val)
            return makeDeviceLocalizationKeys(
                u79,
                {[SharedConstants.SCREEN_SUMMARY_KEY] = u72}
            )
        end,
        v7
    )
    local u105 = useLocalization(
        Dash.assign(
            {
                title = "Feature.InAppBugReporting.Message.Title",
                commentLabel = "Feature.InAppBugReporting.Message.CommentLabel",
                commentPlaceholder = "Feature.InAppBugReporting.Message.CommentPlaceholder",
                commentEmptyError = "Feature.InAppBugReporting.Message.CommentEmptyError",
                screenshotAnnotation = "Feature.InAppBugReporting.Message.ScreenshotAnnotation",
                submit = "CommonUI.Controls.Action.Submit",
                commentCharacterCount = {
                    "Feature.InAppBugReporting.Message.MinCharacterCount",
                    currentCount = v4,
                    minCount = a1.minCommentLength,
                },
                commentTooShortError = {
                    "Feature.InAppBugReporting.Message.CommentTooShortError",
                    minLength = a1.minCommentLength,
                },
            },
            v6
        )
    )
    local u116 = table.concat(
        Dash.map(
            SharedConstants.DEVICE_SUMMARY_ORDERED_KEYS,
            function(a1) -- Line: 91; upvalues: u105 (val)
                return u105[a1]
            end
        ),
        "\n"
    )
    local u118 = u105[RobloxLocaleIdKey]
    local useMemo_7 = React.useMemo
    local v8 = {u72, u118, a1.runService}
    local u126 = useMemo_7(
        function() -- Line: 173; upvalues: SharedConstants (upval), u72 (val), u118 (val), a1 (val)
            return {
                [SharedConstants.SCREEN_SUMMARY_KEY] = u72,
                ["locale"] = u118,
                ["clientChannel"] = a1.runService:GetRobloxClientChannel(),
                ["coreScriptVersion"] = a1.runService:GetCoreScriptVersion(),
            }
        end,
        v8
    )
    local useMemo_8 = React.useMemo
    local v9 = {u105.commentEmptyError, u105.commmentTooShortError}
    local u133 = useMemo_8(
        function() -- Line: 182; upvalues: u105 (val)
            return {
                commentEmptyError = u105.commentEmptyError,
                commmentTooShortError = u105.commmentTooShortError,
            }
        end,
        v9
    )
    local minCommentLength = a1.minCommentLength
    local v10 = false

    if type(u42) ~= "string" then
        commentEmptyError = u133.commentEmptyError
    elseif u42 ~= "" then
        if #u42 < minCommentLength then
            local commmentTooShortError = u133.commmentTooShortError
        end

        if minCommentLength <= #u42 then
            v10 = true
        end
    else
        commentEmptyError = u133.commentEmptyError
    end

    local u149 = v10

    if FFlagBugReporterInExpShowBeforeScreenshot
        and FFlagInAppBugReporterReportMenuEntry
        and u32
        and u27 == "" then
        u149 = false
    end

    local useCallback = React.useCallback
    local v11 = {a1.logger, u72}
    local u183 = useCallback(
        function() -- Line: 200; upvalues: a1 (val), BugReporterCounterName (upval), u72 (val)
            a1.logger.reportCounter(BugReporterCounterName.ReportOpened)

            a1.logger.reportMilestone(
                BugReporterCounterName.ReportOpened,
                {screen = u72}
            )
        end,
        v11
    )
    local useCallback_2 = React.useCallback
    local v12 = {
        u4,
        u133,
        u27,
        u32,
        u42,
        u79,
        u126,
        a1.minCommentLength,
        a1.closeCentralOverlayThunk,
        a1.onDismiss,
        a1.onSubmitBugReport,
        a1.logger,
    }
    local u233 = useCallback_2(
        function()
            -- Line: 206
            -- upvalues: u133 (val), u42 (val), a1 (val), FFlagInAppBugReporterReportMenuEntry (upval), u32 (val)
            -- upvalues: u27 (val), u79 (val), u126 (val), u48 (val), u4 (val)
            local v1, v2
            local v3 = u133
            local v4 = u42
            local minCommentLength = a1.minCommentLength
            local v5 = false
            local commmentTooShortError = nil

            if type(v4) ~= "string" then
                v1 = v5
                v2 = v3.commentEmptyError
            elseif v4 ~= "" then
                if #v4 < minCommentLength then
                    commmentTooShortError = v3.commmentTooShortError
                end

                if minCommentLength <= #v4 then
                    v5 = true
                end

                v1 = v5
                v2 = commmentTooShortError
            else
                v1 = v5
                v2 = v3.commentEmptyError
            end

            if not v1 then
                u48(v2)
                return
            end

            a1.onSubmitBugReport(
                a1.logger,
                {
                    screenshotId = if not FFlagInAppBugReporterReportMenuEntry then u27 else if u32 then u27 else "",
                    description = u42,
                    systemInfo = u79,
                    additionalInfo = u126,
                }
            )

            u48(nil)

            if FFlagInAppBugReporterReportMenuEntry and a1.onDismiss then
                a1.onDismiss()
                return
            end

            if not a1.closeCentralOverlayThunk then
                return
            end

            u4(a1.closeCentralOverlayThunk())
        end,
        v12
    )
    local useCallback_3 = React.useCallback
    local v13 = {u4, a1.closeCentralOverlayThunk, a1.onDismiss, a1.logger, u72}
    local u243 = useCallback_3(
        function()
            -- Line: 244
            -- upvalues: a1 (val), BugReporterCounterName (upval), u72 (val)
            -- upvalues: FFlagInAppBugReporterReportMenuEntry (upval), u4 (val)
            a1.logger.reportCounter(BugReporterCounterName.ReportAbandoned)

            a1.logger.reportMilestone(
                BugReporterCounterName.ReportAbandoned,
                {screen = u72}
            )

            if FFlagInAppBugReporterReportMenuEntry and a1.onDismiss then
                a1.onDismiss()
                return
            end

            if a1.closeCentralOverlayThunk then
                u4(a1.closeCentralOverlayThunk())
            end
        end,
        v13
    )
    local u254 = React.useCallback(
        function(a1) -- Line: 254; upvalues: u43 (val); types: a1: userdata
            u43(a1.Text)
        end,
        {}
    )
    local u265 = React.useCallback(
        function(a1) -- Line: 258; upvalues: u38 (val); types: a1: userdata
            u38(a1.AbsoluteContentSize.Y)
        end,
        {}
    )
    local useEffect = React.useEffect
    local v14 = {a1.onScreenshotUploaded}

    useEffect(
        function() -- Line: 262; upvalues: a1 (val), u28 (val)
            local u5 = a1.onScreenshotUploaded:connect(function(a1) -- Line: 263; upvalues: u28 (upval)
                u28(a1)
            end)
            return function() -- Line: 267; upvalues: u5 (val)
                u5:disconnect()
            end
        end,
        v14
    )

    return (Dash.assign(
        React.useMemo(
            function()
                -- Line: 273
                -- upvalues: u23 (val), u57 (val), u79 (val), u116 (val), a1 (val), u32 (val), u33 (val), u83 (val)
                -- upvalues: u37 (val), u265 (val), u42 (val), u47 (val), u254 (val), u149 (ref), u233 (val), u183 (val)
                -- upvalues: u243 (val)
                return {
                    screenSize = u23,
                    bottomInset = u57,
                    systemInfo = u79,
                    localizedDeviceSummary = u116,
                    screenshotContentId = a1.screenshotLocalId,
                    isScreenshotIncluded = u32,
                    onScreenshotIncludedChange = u33,
                    onScreenKeyboardSize = u83,
                    scrollContentHeight = u37,
                    onListLayoutSizeChange = u265,
                    commentText = u42,
                    commentErrorMessage = u47,
                    onCommentTextChange = u254,
                    canSubmit = u149,
                    onSubmit = u233,
                    onLoad = u183,
                    onClose = u243,
                }
            end,
            {
                u23,
                u57,
                u79,
                u116,
                a1.screenshotLocalId,
                u32,
                u83,
                u37,
                u265,
                u42,
                u47,
                u254,
                u149,
                u233,
                u183,
                u243,
            }
        ),
        {designTokens = Tokens, localizedStrings = u105}
    ))
end