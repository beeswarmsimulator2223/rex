-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting.InGameAssetReportUI.Components.PreciseSelection.InGameAssetReportModePreciseSelection
-- Decompile time: 37.15 ms

local InGameAssetReporting = script:FindFirstAncestor("InGameAssetReporting")
local Parent = InGameAssetReporting.Parent
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ExperienceStateCaptureService = game:GetService("ExperienceStateCaptureService")
local HttpService = game:GetService("HttpService")
local ContentProvider = game:GetService("ContentProvider")
local React = require(Parent.React)
local withLocalization = require(Parent.Localization).withLocalization
local ScreenshotManager = require(Parent.Screenshot).ScreenshotManager
local LuauPolyfill = require(Parent.LuauPolyfill)
local clearTimeout = LuauPolyfill.clearTimeout
local setTimeout = LuauPolyfill.setTimeout
local Constants = require(InGameAssetReporting.InGameAssetReportUI.Resources.Constants)
local AnalyticsReducer = require(InGameAssetReporting.InGameAssetReportUI.Resources.AnalyticsReducer)
local SceneAnalysis = require(InGameAssetReporting.Analysis.SceneAnalysis)
local InGameAssetReportSubmitDialog = require(InGameAssetReporting.InGameAssetReportUI.Components.InGameAssetReportSubmitDialog)
local InGameAssetReportCompleteModal = require(InGameAssetReporting.InGameAssetReportUI.Components.InGameAssetReportCompleteModal)
local InGameAssetIPInfringementErrorModal = require(InGameAssetReporting.InGameAssetReportUI.Components.InGameAssetIPInfringementErrorModal)
local InGameAssetReportIPInfringementModal = require(InGameAssetReporting.InGameAssetReportUI.Components.InGameAssetReportIPInfringementModal)
local ReportPreciseSelectionLandscapeHeader = require(InGameAssetReporting.InGameAssetReportUI.Components.PreciseSelection.ReportPreciseSelectionLandscapeHeader)
local ReportPreciseSelectionPortraitHeaderFooter = require(InGameAssetReporting.InGameAssetReportUI.Components.PreciseSelection.ReportPreciseSelectionPortraitHeaderFooter)
local buildReport = require(InGameAssetReporting.Utility.buildReport)
local InGameAssetReportAnalytics = require(InGameAssetReporting.InGameAssetReportUI.Resources.InGameAssetReportAnalytics)
local getHighlightModeVariant = require(InGameAssetReporting.Utility.getHighlightModeVariant)
local u111 = game:DefineFastFlag("PreciseSelectionBugfixesEnabled", false)
local FFlagPrefillPreciseSelectionChoices = require(Parent.SharedFlags).FFlagPrefillPreciseSelectionChoices
local u135 = string.gsub(string.gsub(string.gsub(ContentProvider.BaseUrl:lower(), "/m.", "/www."), "http:", "https:"), "https://www", "https://apis")
    .. "rights-management-api/rights/v1/snapshots"

return function(a1)
    -- Line: 55
    -- upvalues: React (val), AnalyticsReducer (val), Constants (val), setTimeout (val), clearTimeout (val), u111 (val)
    -- upvalues: ScreenshotManager (val), SceneAnalysis (val), InGameAssetReportAnalytics (val)
    -- upvalues: ExperienceStateCaptureService (val), UserInputService (val), HttpService (val), u135 (val)
    -- upvalues: getHighlightModeVariant (val), buildReport (val), Players (val), withLocalization (val)
    -- upvalues: ReportPreciseSelectionPortraitHeaderFooter (val), ReportPreciseSelectionLandscapeHeader (val)
    -- upvalues: InGameAssetReportSubmitDialog (val), FFlagPrefillPreciseSelectionChoices (val)
    -- upvalues: InGameAssetReportCompleteModal (val), InGameAssetReportIPInfringementModal (val)
    -- upvalues: InGameAssetIPInfringementErrorModal (val)
    -- types: a1: table
    local u4, u5 = React.useState(false)
    local u9, u10 = React.useState(false)
    local u14, u15 = React.useState(false)
    local u19, u20 = React.useState("")
    local u24, u25 = React.useState(nil)
    local u29, u30 = React.useState(true)
    local u36, u37 = React.useReducer(AnalyticsReducer, Constants.AnalyticsInitialState)
    local u41, u42 = React.useState(nil)
    local u46, u47 = React.useState(nil)
    local u51, u52 = React.useState(nil)
    local u56, u57 = React.useState(false)
    local u61, u62 = React.useState(nil)
    local u66, u67 = React.useState("")
    local u71, u72 = React.useState(nil)
    local u76, u77 = React.useState(false)
    local ViewportSize = game.Workspace.CurrentCamera.ViewportSize
    local u84 = a1.getIsSmallPortraitMode(ViewportSize)
    local v1 = {u57, u62}

    React.useEffect(
        function() -- Line: 77; upvalues: u37 (val), Constants (upval), u62 (val), setTimeout (upval), u57 (val)
            u37({
                type = Constants.AnalyticsActions.AccumulateForTimeSpent,
                accumulated_time_ms = workspace:GetServerTimeNow() * 1000,
            })

            u37({type = Constants.AnalyticsActions.SetPlaceId, place_id = game.PlaceId})

            u62(
                setTimeout(
                    function() -- Line: 86; upvalues: u57 (upval)
                        u57(true)
                    end,
                    10000
                )
            )
        end,
        v1
    )

    v1 = {u57, u61}
    local u98 = React.useCallback(
        function() -- Line: 91; upvalues: u57 (val), u61 (val), clearTimeout (upval)
            u57(false)

            if u61 then
                clearTimeout(u61)
            end
        end,
        v1
    )
    local v2 = {u5, u20, u19, ViewportSize, u84, u37, u98}
    local u110 = React.useCallback(
        function()
            -- Line: 99
            -- upvalues: u111 (upval), u19 (val), ScreenshotManager (upval), u20 (val), u98 (val), u5 (val), u37 (val)
            -- upvalues: Constants (upval), ViewportSize (val), u84 (val)
            if not u111 then
                if not u19 then
                    ScreenshotManager:TakeScreenshotWithCallback(u20, nil)
                end
            elseif u19 == "" then
                ScreenshotManager:TakeScreenshotWithCallback(u20, nil)
            end

            u98()
            u5(true)

            u37({
                type = Constants.AnalyticsActions.SetViewportInformation,
                viewport_size_x = ViewportSize.X,
                viewport_size_y = ViewportSize.Y,
                is_portrait_mode = u84,
            })

            u37({type = Constants.AnalyticsActions.IncrementNextCount})
        end,
        v2
    )
    local v3 = {u110, u25, u51}
    local u118 = React.useCallback(
        function() -- Line: 139; upvalues: u25 (val), SceneAnalysis (upval), u51 (val), u110 (val)
            u25(SceneAnalysis.interpretAndExtractItemsFromInstanceForPreciseSelection(u51))
            u110()
        end,
        v3
    )
    local useCallback_4 = React.useCallback
    local v4 = {a1.backAction, u36}
    local u125 = useCallback_4(
        function() -- Line: 145; upvalues: InGameAssetReportAnalytics (upval), u36 (val), a1 (val)
            InGameAssetReportAnalytics(u36, 2)
            a1.backAction()
        end,
        v4
    )
    local v5 = {u52, u47, u110, u25, u37, u98}

    React.useEffect(
        function()
            -- Line: 153
            -- upvalues: u46 (val), ExperienceStateCaptureService (upval), u52 (val), u37 (val), Constants (upval)
            -- upvalues: u111 (upval), u98 (val), UserInputService (upval), u25 (val), SceneAnalysis (upval), u110 (val)
            -- upvalues: u47 (val)
            if u46 then
                u46:Disconnect()
            end

            u47(
                (ExperienceStateCaptureService.ItemSelectedInCaptureMode:Connect(function(a1)
                    -- Line: 157
                    -- upvalues: u52 (upval), u37 (upval), Constants (upval), u111 (upval), u98 (upval)
                    -- upvalues: UserInputService (upval), u25 (upval), SceneAnalysis (upval), u110 (upval)
                    u52(a1)

                    if a1 then
                        u37({type = Constants.AnalyticsActions.IncremementAnnotationCount})

                        if u111 then
                            u98()
                        end
                    end

                    if UserInputService.PreferredInput ~= Enum.PreferredInput.Touch then
                        u25(SceneAnalysis.interpretAndExtractItemsFromInstanceForPreciseSelection(a1))
                        u110()
                    end
                end))
            )
        end,
        v5
    )

    v5 = {u24, u5, u10, u19, u72, u15, u67, u37}
    local u149 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 190
            -- upvalues: u24 (val), u72 (val), Constants (upval), u19 (val), HttpService (upval), u135 (upval)
            -- upvalues: u67 (val), u15 (val), u5 (val), u10 (val), u37 (val), getHighlightModeVariant (upval)
            -- upvalues: buildReport (upval), Players (upval)
            -- types: a1: string, a2: string
            local v1, v2

            if a1 ~= "ip infringement" then
                u5(false)
                u10(true)

                u37({
                    final_annotation_count = 0,
                    type = Constants.AnalyticsActions.SetExtractionResults,
                    results = u24,
                })

                u37({
                    type = Constants.AnalyticsActions.SetReasonSelection,
                    reason_selection = a1,
                })

                u37({
                    type = Constants.AnalyticsActions.SetSurfaceSelection,
                    surface_selection = a2,
                })

                u37({
                    type = Constants.AnalyticsActions.SetCommentAdded,
                    comment_added = #a3 > 0,
                })

                v1 = getHighlightModeVariant()
                u37({type = Constants.AnalyticsActions.SetVariant, variant = v1})

                v2 = buildReport(
                    Players.LocalPlayer.UserId,
                    u19,
                    u24,
                    a1,
                    a2,
                    a3,
                    {},
                    nil,
                    v1
                )

                if v2 then
                    Players:ReportAbuseV3(Players.LocalPlayer, v2)
                end

                return
            end

            if u24 and u24.extractedAssets then
                local id, v3
                v1 = {}

                for k, v in pairs(u24.extractedAssets) do
                    for i, i2 in ipairs(v) do
                        id = if k ~= "Package" then i2 else i2.id

                        if id then
                            v3 = string.match(id, "%d+")

                            if v3 and v3 ~= "" then
                                table.insert(
                                    v1,
                                    {content_type = "Asset", content_id = v3}
                                )
                            end
                        end
                    end
                end

                if not (#v1 > 0) then
                    u72(Constants.IpErrorCodes.ClientNoAssetsExtracted)
                    return
                end

                v2 = {screenshot_id = u19, universe_id = game.GameId, contents = v1}
                local v4 = HttpService:JSONEncode(v2)

                ;(HttpService:RequestInternal({
                    Method = "POST",
                    Url = u135,
                    Headers = {["Content-Type"] = "application/json", Accept = "application/json"},
                    Body = v4,
                })):Start(function(a1, a2)
                    -- Line: 233
                    -- upvalues: HttpService (upval), u67 (upval), u15 (upval), u72 (upval), Constants (upval)
                    if a2.StatusCode == 200 then
                        local success, err = pcall(HttpService.JSONDecode, HttpService, a2.Body)

                        if success and err and err.code then
                            u67(err.code)
                            u15(true)

                            return
                        end

                        u72(Constants.IpErrorCodes.Unknown)

                        return
                    end

                    local Unknown = Constants.IpErrorCodes.Unknown
                    local success_2, err_2 = pcall(HttpService.JSONDecode, HttpService, a2.Body)

                    if success_2
                        and err_2
                        and err_2.app_error_code
                        and err_2.app_error_code ~= "" then
                        Unknown = err_2.app_error_code
                    end

                    u72(Unknown)
                end)

                return
            end

            u72(Constants.IpErrorCodes.ClientNoAssetsExtracted)
        end,
        v5
    )
    local v6 = {u5, u25}
    local u156 = React.useCallback(
        function() -- Line: 319; upvalues: u25 (val), u5 (val), ExperienceStateCaptureService (upval)
            u25(nil)
            u5(false)
            ExperienceStateCaptureService:ResetHighlight()
        end,
        v6
    )
    local useCallback_7 = React.useCallback
    local v7 = {a1.onReportComplete, u10, u36}
    local u164 = useCallback_7(
        function() -- Line: 326; upvalues: u10 (val), InGameAssetReportAnalytics (upval), u36 (val), a1 (val)
            u10(false)
            InGameAssetReportAnalytics(u36, 1)
            a1.onReportComplete()
        end,
        v7
    )
    local v8 = {u29, u4, u37, u30}
    local u173 = React.useCallback(
        function() -- Line: 332; upvalues: u29 (val), u30 (val), u37 (val), Constants (upval)
            if u29 then
                u30(false)
                return
            end

            u37({did_user_resize = true, type = Constants.AnalyticsActions.SetDidUserResize})
        end,
        v8
    )
    local v9 = {u125, u42}

    React.useEffect(
        function() -- Line: 345; upvalues: u41 (val), UserInputService (upval), u125 (val), u42 (val)
            if u41 then
                u41:Disconnect()
            end

            u42(
                (UserInputService.InputEnded:Connect(function(a1) -- Line: 350; upvalues: u125 (upval)
                    if a1.KeyCode == Enum.KeyCode.Escape then
                        u125()
                    end
                end))
            )
        end,
        v9
    )

    local u185 = React.useCallback(
        function() -- Line: 359; upvalues: u72 (val)
            u72(nil)
        end,
        {}
    )
    local v10 = {u19, u67, u72, u15, u77}
    local u195 = React.useCallback(
        function()
            -- Line: 366
            -- upvalues: u77 (val), HttpService (upval), u19 (val), u135 (upval), u67 (val), u72 (val), u15 (val)
            -- upvalues: Constants (upval)
            u77(true)

            local v1 = HttpService:JSONEncode({screenshot_id = u19, universe_id = game.GameId, contents = {}})
            ;(HttpService:RequestInternal({
                Method = "POST",
                Url = u135,
                Headers = {["Content-Type"] = "application/json", Accept = "application/json"},
                Body = v1,
            })):Start(function(a1, a2)
                -- Line: 385
                -- upvalues: u77 (upval), HttpService (upval), u67 (upval), u72 (upval), u15 (upval), Constants (upval)
                u77(false)

                if a2.StatusCode == 200 then
                    local success, err = pcall(HttpService.JSONDecode, HttpService, a2.Body)

                    if success and err and err.code then
                        u67(err.code)
                        u72(nil)
                        u15(true)

                        return
                    end
                end

                u72(Constants.IpErrorCodes.Unknown)
            end)
        end,
        v10
    )

    return withLocalization({
        mainTitle = "Feature.ReportAbuse.Label.HighlightProblemPrecise",
        next = "CommonUI.Controls.Action.Continue",
        coachmarkTitle = "Feature.ReportAbuse.Label.CantSelectTitle",
        coachmarkText = "Feature.ReportAbuse.Label.CantSelectSubtitle",
    })(function(a1)
        -- Line: 413
        -- upvalues: React (upval), u173 (val), u84 (val), ReportPreciseSelectionPortraitHeaderFooter (upval)
        -- upvalues: u125 (val), ReportPreciseSelectionLandscapeHeader (upval), u118 (val), u56 (val), u98 (val)
        -- upvalues: u4 (val), InGameAssetReportSubmitDialog (upval), ViewportSize (val), u149 (val), u156 (val)
        -- upvalues: u37 (val), FFlagPrefillPreciseSelectionChoices (upval), u24 (val), u9 (val)
        -- upvalues: InGameAssetReportCompleteModal (upval), u164 (val), u14 (val)
        -- upvalues: InGameAssetReportIPInfringementModal (upval), u66 (val), u71 (val)
        -- upvalues: InGameAssetIPInfringementErrorModal (upval), u185 (val), u195 (val), u76 (val)
        local createElement = React.createElement
        local v1 = {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            [React.Change.AbsoluteSize] = u173,
        }
        local v2 = {}
        local createElement_2 = React.createElement
        local v3 = {
            BackgroundTransparency = 1,
            ZIndex = 2,
            AutoButtonColor = false,
            Size = UDim2.new(1, 0, 0, 72),
        }
        local v4 = {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
        }
        local v5 = if not u84 then
            React.createElement(
                ReportPreciseSelectionLandscapeHeader,
                {
                    titleText = a1.mainTitle,
                    nextText = a1.next,
                    nextAction = u118,
                    backAction = u125,
                    coachmarkTitle = a1.coachmarkTitle,
                    coachmarkText = a1.coachmarkText,
                    isCoachmarkOpen = u56,
                    onCoachmarkClose = u98,
                }
            )
        else
            React.createElement(
                ReportPreciseSelectionPortraitHeaderFooter.PortraitModeHeader,
                {titleText = a1.mainTitle, nextText = a1.next, backAction = u125}
            )
        v4.InGameAssetReportModeHeader = v5
        v2.Header = createElement_2("TextButton", v3, v4)
        v2.Footer = if not u84 then
            nil
        else
            React.createElement(
                "TextButton",
                {
                    ZIndex = 2,
                    BackgroundTransparency = 1,
                    AutoButtonColor = false,
                    Size = UDim2.new(1, 0, 0, 60),
                    Position = UDim2.new(0, 0, 1, -60),
                },
                {
                    InGameAssetReportModeFooter = React.createElement(
                        ReportPreciseSelectionPortraitHeaderFooter.PortraitModeFooter,
                        {
                            nextAction = u118,
                            nextText = a1.next,
                            isCoachmarkOpen = u56,
                            onCoachmarkClose = u98,
                            coachmarkTitle = a1.coachmarkTitle,
                            coachmarkText = a1.coachmarkText,
                        }
                    ),
                }
            )
        v2.SubmitDialog = if not u4 then
            nil
        else
            React.createElement(
                InGameAssetReportSubmitDialog,
                {
                    screenSize = ViewportSize,
                    onSubmit = u149,
                    onBack = u156,
                    analyticsDispatch = u37,
                    extractionResult = if not FFlagPrefillPreciseSelectionChoices then nil else u24,
                }
            )
        v2.ReportCompleteModal = if not u9 then
            nil
        else
            React.createElement(
                InGameAssetReportCompleteModal,
                {screenSize = ViewportSize, onClose = u164}
            )
        v2.IPInfringementModal = if not u14 then
            nil
        else
            React.createElement(
                InGameAssetReportIPInfringementModal,
                {screenSize = ViewportSize, reportCode = u66, onClose = u164}
            )
        v2.ErrorModal = if u71 == nil then
            nil
        else
            React.createElement(
                InGameAssetIPInfringementErrorModal,
                {
                    screenSize = ViewportSize,
                    onBack = u185,
                    errorCode = u71,
                    onReportExperience = u195,
                    isReportExperienceLoading = u76,
                }
            )

        return createElement("Frame", v1, v2)
    end)
end