-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting.InGameAssetReportUI.Components.InGameAssetReportMode
-- Decompile time: 22.74 ms

local InGameAssetReporting = script:FindFirstAncestor("InGameAssetReporting")
local Parent = InGameAssetReporting.Parent
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ExperienceStateCaptureService = game:GetService("ExperienceStateCaptureService")
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local withLocalization = require(Parent.Localization).withLocalization
local ScreenshotManager = require(Parent.Screenshot).ScreenshotManager
local Constants = require(InGameAssetReporting.InGameAssetReportUI.Resources.Constants)
local AnalyticsReducer = require(InGameAssetReporting.InGameAssetReportUI.Resources.AnalyticsReducer)
local SceneAnalysis = require(InGameAssetReporting.Analysis.SceneAnalysis)
local InGameAssetReportSubmitDialog = require(InGameAssetReporting.InGameAssetReportUI.Components.InGameAssetReportSubmitDialog)
local InGameAssetReportErrorModal = require(InGameAssetReporting.InGameAssetReportUI.Components.InGameAssetReportErrorModal)
local InGameAssetReportCompleteModal = require(InGameAssetReporting.InGameAssetReportUI.Components.InGameAssetReportCompleteModal)
local InGameAssetReportLandscapeHeader = require(InGameAssetReporting.InGameAssetReportUI.Components.InGameAssetReportLandscapeHeader)
local InGameAssetReportPortraitHeaderFooter = require(InGameAssetReporting.InGameAssetReportUI.Components.InGameAssetReportPortraitHeaderFooter)
local ScreenshotHighlighter = require(InGameAssetReporting.InGameAssetReportUI.Components.ScreenshotHighlighter)
local buildReport = require(InGameAssetReporting.Utility.buildReport)
local InGameAssetReportAnalytics = require(InGameAssetReporting.InGameAssetReportUI.Resources.InGameAssetReportAnalytics)

local function u88(a1) -- Line: 43
    return a1.point
end

local function u89(a1) -- Line: 47
    return a1.interpretationResult
end

return function(a1)
    -- Line: 51
    -- upvalues: React (val), AnalyticsReducer (val), Constants (val), SceneAnalysis (val)
    -- upvalues: ExperienceStateCaptureService (val), ScreenshotManager (val), Cryo (val), u89 (val)
    -- upvalues: InGameAssetReportAnalytics (val), u88 (val), buildReport (val), Players (val), UserInputService (val)
    -- upvalues: withLocalization (val), InGameAssetReportPortraitHeaderFooter (val)
    -- upvalues: InGameAssetReportLandscapeHeader (val), ScreenshotHighlighter (val), InGameAssetReportErrorModal (val)
    -- upvalues: InGameAssetReportSubmitDialog (val), InGameAssetReportCompleteModal (val)
    -- types: a1: table
    local u4, u5 = React.useState({})
    local u9, u10 = React.useState({})
    local u14, u15 = React.useState(false)
    local u19, u20 = React.useState(false)
    local u24, u25 = React.useState(false)
    local u29, u30 = React.useState("")
    local u34, u35 = React.useState(nil)
    local u39, u40 = React.useState(nil)
    local u44, u45 = React.useState(true)
    local u51, u52 = React.useReducer(AnalyticsReducer, Constants.AnalyticsInitialState)
    local u56, u57 = React.useState(nil)
    local ViewportSize = game.Workspace.CurrentCamera.ViewportSize
    local u64 = a1.getIsSmallPortraitMode(ViewportSize)

    React.useEffect(
        function() -- Line: 70; upvalues: u52 (val), Constants (upval)
            u52({
                type = Constants.AnalyticsActions.AccumulateForTimeSpent,
                accumulated_time_ms = workspace:GetServerTimeNow() * 1000,
            })

            u52({type = Constants.AnalyticsActions.SetPlaceId, place_id = game.PlaceId})
        end,
        {}
    )

    local v1 = {u4, u5, u10, u29}
    local u78 = React.useCallback(
        function(a1, a2)
            -- Line: 82
            -- upvalues: SceneAnalysis (upval), ViewportSize (val), ExperienceStateCaptureService (upval), u4 (val)
            -- upvalues: u29 (val), ScreenshotManager (upval), u30 (val), u5 (val), u10 (val), u52 (val)
            -- upvalues: Constants (upval)
            -- types: a1: userdata, a2: number
            local u2 = {point = a1}
            u2.interpretationResult = SceneAnalysis.interpretAnnotation(
                a1 * ViewportSize,
                a2 * math.max(ViewportSize.X, ViewportSize.Y),
                function() -- Line: 88
                end
            )
            u2.signalConnection = ExperienceStateCaptureService.ItemSelectedInCaptureMode:Once(function(a1)
                -- Line: 92
                -- upvalues: u2 (val)
                u2.engineSignalItem = a1
            end)

            for i, v in ipairs(u4) do
                v.signalConnection:Disconnect()
            end

            if #u4 == 0 and u29 == "" then
                ScreenshotManager:TakeScreenshotWithCallback(u30, nil)
            end

            local v1 = table.clone(u4)
            table.insert(v1, u2)
            u5(v1)
            u10({})
            u52({type = Constants.AnalyticsActions.IncremementAnnotationCount})
            task.defer(u2.interpretationResult.raycastComputation)
        end,
        v1
    )
    local v2 = {u5, u4, u10, u9}
    local u87 = React.useCallback(
        function() -- Line: 119; upvalues: u4 (val), u9 (val), u10 (val), u5 (val), u52 (val), Constants (upval)
            local v1 = #u4

            if v1 > 0 then
                v1 = table.clone(u4)
                local v2 = table.clone(u9)

                table.insert(v2, (table.remove(v1)))
                u10(v2)
                u5(v1)
                u52({type = Constants.AnalyticsActions.IncremementAnnotationUndoCount})
            end
        end,
        v2
    )
    local v3 = {u4, u9}
    local u94 = React.useCallback(
        function() -- Line: 136; upvalues: u9 (val), u4 (val), u10 (val), u5 (val), u52 (val), Constants (upval)
            local v1 = #u9

            if v1 > 0 then
                v1 = table.clone(u4)
                local v2 = table.clone(u9)

                table.insert(v1, (table.remove(v2)))
                u10(v2)
                u5(v1)
                u52({type = Constants.AnalyticsActions.IncremementAnnotationRedoCount})
            end
        end,
        v3
    )
    local v4 = {u4, u15, u35, u29, ViewportSize, u64}
    local u105 = React.useCallback(
        function()
            -- Line: 155
            -- upvalues: u4 (val), u29 (val), ScreenshotManager (upval), u30 (val), Cryo (upval), SceneAnalysis (upval)
            -- upvalues: u40 (val), u89 (upval), u35 (val), u15 (val), u52 (val), Constants (upval), ViewportSize (val)
            -- upvalues: u64 (val)
            if #u4 == 0 and u29 == "" then
                ScreenshotManager:TakeScreenshotWithCallback(u30, nil)
            end

            local v1 = Cryo.List.map(
                u4,
                function(a1) -- Line: 161
                    return a1.engineSignalItem
                end
            )
            local v2 = SceneAnalysis.interpretInstanceListForGUIObjects(v1)
            local v3 = SceneAnalysis.extractItemsFromInterpretations(
                {v2},
                function() -- Line: 167
                end
            )

            u40(v3)
            task.defer(v3.computation)

            local v4 = Cryo.List.map(u4, u89)
            local v5 = SceneAnalysis.extractItemsFromInterpretations(
                v4,
                function() -- Line: 173
                end
            )

            u35(v5)
            u15(true)

            u52({
                type = Constants.AnalyticsActions.SetViewportInformation,
                viewport_size_x = ViewportSize.X,
                viewport_size_y = ViewportSize.Y,
                is_portrait_mode = u64,
            })

            u52({type = Constants.AnalyticsActions.IncrementNextCount})
            task.defer(v5.computation)
        end,
        v4
    )
    local useCallback_5 = React.useCallback
    local v5 = {a1.backAction, u51}
    local u112 = useCallback_5(
        function() -- Line: 191; upvalues: InGameAssetReportAnalytics (upval), u51 (val), a1 (val)
            InGameAssetReportAnalytics(u51, 2)
            a1.backAction()
        end,
        v5
    )
    local u118 = Cryo.List.map(u4, u88)
    local v6 = {u34, u39, u15, u20, u29, u4, u118}
    local u130 = React.useCallback(
        function(a1, a2, a3)
            -- Line: 203
            -- upvalues: u15 (val), u20 (val), u52 (val), Constants (upval), u34 (val), u4 (val), buildReport (upval)
            -- upvalues: Players (upval), u29 (val), u118 (val), u39 (val)
            -- types: a1: string, a2: string
            u15(false)
            u20(true)

            u52({
                type = Constants.AnalyticsActions.SetExtractionResults,
                results = u34,
                final_annotation_count = #u4,
            })

            u52({type = Constants.AnalyticsActions.SetReasonSelection, reason_selection = a1})

            u52({
                type = Constants.AnalyticsActions.SetSurfaceSelection,
                surface_selection = a2,
            })

            u52({
                type = Constants.AnalyticsActions.SetCommentAdded,
                comment_added = #a3 > 0,
            })

            local v1 = buildReport(Players.LocalPlayer.UserId, u29, u34, a1, a2, a3, u118, u39)

            if v1 then
                Players:ReportAbuseV3(Players.LocalPlayer, v1)
            end
        end,
        v6
    )
    local v7 = {u15, u35}
    local u137 = React.useCallback(
        function() -- Line: 255; upvalues: u35 (val), u15 (val)
            u35(nil)
            u15(false)
        end,
        v7
    )
    local useCallback_8 = React.useCallback
    local v8 = {a1.onReportComplete, u4, u20, u51}
    local u146 = useCallback_8(
        function() -- Line: 261; upvalues: u20 (val), InGameAssetReportAnalytics (upval), u51 (val), a1 (val)
            u20(false)
            InGameAssetReportAnalytics(u51, 1)
            a1.onReportComplete()
        end,
        v8
    )
    local v9 = {u25, u4}
    local u153 = React.useCallback(
        function() -- Line: 268; upvalues: u4 (val), u25 (val)
            for i, v in ipairs(u4) do
                v.signalConnection:Disconnect()
            end

            u25(true)
        end,
        v9
    )
    local u158 = React.useCallback(
        function() -- Line: 279; upvalues: u25 (val)
            u25(false)
        end,
        {}
    )
    local v10 = {u44, u14}
    local u165 = React.useCallback(
        function()
            -- Line: 283
            -- upvalues: u44 (val), u45 (val), u52 (val), Constants (upval), u14 (val), u5 (val), u10 (val)
            if not u44 then
                u52({
                    did_user_resize = true,
                    type = Constants.AnalyticsActions.SetDidUserResize,
                })
            else
                u45(false)
            end

            if not u14 then
                u5({})
                u10({})
            end
        end,
        v10
    )
    local u169 = #u4 > 0
    local u174 = #u9 > 0
    local v11 = {u112}

    React.useEffect(
        function() -- Line: 305; upvalues: u56 (val), UserInputService (upval), u112 (val), u57 (val)
            if u56 then
                u56:Disconnect()
            end

            u57(
                (UserInputService.InputEnded:Connect(function(a1) -- Line: 310; upvalues: u112 (upval)
                    if a1.KeyCode == Enum.KeyCode.Escape then
                        u112()
                    end
                end))
            )
        end,
        v11
    )

    return withLocalization({
        mainTitle = "Feature.ReportAbuse.Label.HighlightProblem",
        next = "CommonUI.Controls.Action.Continue",
    })(function(a1)
        -- Line: 322
        -- upvalues: React (upval), u165 (val), u64 (val), InGameAssetReportPortraitHeaderFooter (upval), u112 (val)
        -- upvalues: u87 (val), u94 (val), u174 (val), u169 (val), u4 (val), InGameAssetReportLandscapeHeader (upval)
        -- upvalues: u105 (val), ScreenshotHighlighter (upval), u118 (val), u78 (val), u153 (val), u24 (val)
        -- upvalues: InGameAssetReportErrorModal (upval), ViewportSize (val), u158 (val), u14 (val)
        -- upvalues: InGameAssetReportSubmitDialog (upval), u130 (val), u137 (val), u52 (val), u19 (val)
        -- upvalues: InGameAssetReportCompleteModal (upval), u146 (val)
        local createElement = React.createElement
        local v1 = {
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            [React.Change.AbsoluteSize] = u165,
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
        local v5 = if not u64 then
            React.createElement(
                InGameAssetReportLandscapeHeader,
                {
                    titleText = a1.mainTitle,
                    nextText = a1.next,
                    nextAction = u105,
                    backAction = u112,
                    undoAnnotationPoints = u87,
                    redoAnnotationPoints = u94,
                    isRedoEnabled = u174,
                    isUndoEnabled = u169,
                    annotationPoints = u4,
                }
            )
        else
            React.createElement(
                InGameAssetReportPortraitHeaderFooter.PortraitModeHeader,
                {
                    titleText = a1.mainTitle,
                    nextText = a1.next,
                    backAction = u112,
                    undoAnnotationPoints = u87,
                    redoAnnotationPoints = u94,
                    isRedoEnabled = u174,
                    isUndoEnabled = u169,
                    annotationPoints = u4,
                }
            )
        v4.InGameAssetReportModeHeader = v5
        v2.Header = createElement_2("TextButton", v3, v4)
        v2.Footer = if not u64 then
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
                        InGameAssetReportPortraitHeaderFooter.PortraitModeFooter,
                        {nextAction = u105, annotationPoints = u4, nextText = a1.next}
                    ),
                }
            )
        v2.ScreenshotAnnotation = React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                ZIndex = 1,
                Size = UDim2.new(1, 0, 1, 0),
            },
            {
                Highlighter = React.createElement(
                    ScreenshotHighlighter,
                    {
                        ZIndex = 2,
                        annotationPoints = u118,
                        handleNewAnnotationPoint = u78,
                        onExceedMaxAnnotationLimit = u153,
                    },
                    {}
                ),
            }
        )
        v2.ErrorStateModal = if not u24 then
            nil
        else
            React.createElement(
                InGameAssetReportErrorModal,
                {screenSize = ViewportSize, onBack = u158}
            )
        v2.SubmitDialog = if not u14 then
            nil
        else
            React.createElement(
                InGameAssetReportSubmitDialog,
                {
                    screenSize = ViewportSize,
                    onSubmit = u130,
                    onBack = u137,
                    analyticsDispatch = u52,
                }
            )
        v2.ReportCompleteModal = if not u19 then
            nil
        else
            React.createElement(
                InGameAssetReportCompleteModal,
                {screenSize = ViewportSize, onClose = u146}
            )

        return createElement("Frame", v1, v2)
    end)
end