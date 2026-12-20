-- Script path: game:GetService("CoreGui").RobloxGui.Modules.AbuseReportMenu.ReportAnything.Components.ScreenshotDialogLandscapeModeHeader
-- Decompile time: 9.92 ms

local CorePackages = game:GetService("CorePackages")
local UIBlox = require(CorePackages.Packages.UIBlox)
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local React = require(CorePackages.Packages.React)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local ButtonStack = UIBlox.App.Button.ButtonStack
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local HeaderBar = UIBlox.App.Bar.HeaderBar
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local Images = UIBlox.App.ImageSet.Images
local withStyle = UIBlox.Style.withStyle

local function renderWrappingCenter(a1) -- Line: 32; upvalues: withStyle (val), React (val), normalizeFontFace (val)
    return function() -- Line: 33; upvalues: withStyle (upval), React (upval), a1 (val), normalizeFontFace (upval)
        return withStyle(function(a1_2) -- Line: 34; upvalues: React (upval), a1 (upval), normalizeFontFace (upval)
            local Theme = a1_2.Theme
            return React.createElement(
                "TextLabel",
                {
                    TextSize = 20,
                    TextWrapped = true,
                    BackgroundTransparency = 1,
                    Text = a1,
                    FontFace = normalizeFontFace(a1_2.Tokens.Typography.TitleLarge.Font),
                    TextColor3 = Theme.TextEmphasis.Color,
                    TextTransparency = Theme.TextEmphasis.Transparency,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    Size = UDim2.new(1, 0, 1, 0),
                }
            )
        end)
    end
end

local function renderHeaderBarLeft(a1, a2, a3, a4, a5)
    -- Line: 53
    -- upvalues: React (val), IconButton (val), IconSize (val), Images (val)
    local u5 = a4 or a5
    return function()
        -- Line: 55
        -- upvalues: React (upval), IconButton (upval), IconSize (upval), Images (upval), a1 (val), u5 (val), a5 (val)
        -- upvalues: a2 (val), a4 (val), a3 (val)
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(0, 120, 1, 0)},
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
                BackButton = React.createElement(
                    IconButton,
                    {
                        layoutOrder = 1,
                        iconSize = IconSize.Medium,
                        icon = Images["icons/navigation/pushBack"],
                        onActivated = a1,
                    }
                ),
                UndoButton = u5
                    and React.createElement(
                        IconButton,
                        {
                            layoutOrder = 2,
                            iconSize = IconSize.Medium,
                            icon = Images["icons/actions/edit/undo"],
                            isDisabled = not a5,
                            onActivated = a2,
                        }
                    ),
                RedoButton = u5
                    and React.createElement(
                        IconButton,
                        {
                            layoutOrder = 3,
                            iconSize = IconSize.Medium,
                            icon = Images["icons/actions/edit/redo"],
                            isDisabled = not a4,
                            onActivated = a3,
                        }
                    ),
            }
        )
    end
end

local function renderHeaderBarRight(a1, a2)
    -- Line: 90
    -- upvalues: React (val), ButtonStack (val), ButtonType (val), RobloxTranslator (val)
    return function()
        -- Line: 91
        -- upvalues: React (upval), ButtonStack (upval), ButtonType (upval), a1 (val), a2 (val)
        -- upvalues: RobloxTranslator (upval)
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(0, 144, 1, 0)},
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
                Buttons = React.createElement(
                    ButtonStack,
                    {
                        buttons = {
                            {
                                buttonType = ButtonType.PrimarySystem,
                                props = {
                                    onActivated = function() -- Line: 106; upvalues: a1 (upval), a2 (upval)
                                        a1(a2)
                                    end,
                                    text = RobloxTranslator:FormatByKey("Feature.ReportAbuse.Action.Next"),
                                },
                            },
                        },
                    }
                ),
            }
        )
    end
end

return function(a1)
    -- Line: 117
    -- upvalues: React (val), HeaderBar (val), IconButton (val), IconSize (val), Images (val), ButtonStack (val)
    -- upvalues: ButtonType (val), RobloxTranslator (val), withStyle (val), normalizeFontFace (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {
        BackgroundTransparency = 0,
        LayoutOrder = 1,
        ZIndex = 2,
        BackgroundColor3 = Color3.fromHex("#4F545F"),
        Size = UDim2.new(1, 0, 0, 47),
    }
    local v2 = {}
    local createElement_2 = React.createElement
    local v3 = {backgroundTransparency = 1, barHeight = 48}
    local backAction = a1.backAction
    local undoAnnotationPoints = a1.undoAnnotationPoints
    local redoAnnotationPoints = a1.redoAnnotationPoints
    local isRedoEnabled = a1.isRedoEnabled
    local isUndoEnabled = a1.isUndoEnabled
    local u24 = isRedoEnabled or isUndoEnabled

    function v3.renderLeft()
        -- Line: 55
        -- upvalues: React (upval), IconButton (upval), IconSize (upval), Images (upval), backAction (val), u24 (val)
        -- upvalues: isUndoEnabled (val), undoAnnotationPoints (val), isRedoEnabled (val), redoAnnotationPoints (val)
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(0, 120, 1, 0)},
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
                BackButton = React.createElement(
                    IconButton,
                    {
                        layoutOrder = 1,
                        iconSize = IconSize.Medium,
                        icon = Images["icons/navigation/pushBack"],
                        onActivated = backAction,
                    }
                ),
                UndoButton = u24
                    and React.createElement(
                        IconButton,
                        {
                            layoutOrder = 2,
                            iconSize = IconSize.Medium,
                            icon = Images["icons/actions/edit/undo"],
                            isDisabled = not isUndoEnabled,
                            onActivated = undoAnnotationPoints,
                        }
                    ),
                RedoButton = u24
                    and React.createElement(
                        IconButton,
                        {
                            layoutOrder = 3,
                            iconSize = IconSize.Medium,
                            icon = Images["icons/actions/edit/redo"],
                            isDisabled = not isRedoEnabled,
                            onActivated = redoAnnotationPoints,
                        }
                    ),
            }
        )
    end

    local finishAnnotationAction = a1.finishAnnotationAction
    local annotationPoints = a1.annotationPoints

    function v3.renderRight()
        -- Line: 91
        -- upvalues: React (upval), ButtonStack (upval), ButtonType (upval), finishAnnotationAction (val)
        -- upvalues: annotationPoints (val), RobloxTranslator (upval)
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(0, 144, 1, 0)},
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                    }
                ),
                Buttons = React.createElement(
                    ButtonStack,
                    {
                        buttons = {
                            {
                                buttonType = ButtonType.PrimarySystem,
                                props = {
                                    onActivated = function()
                                        -- Line: 106
                                        -- upvalues: finishAnnotationAction (upval), annotationPoints (upval)
                                        finishAnnotationAction(annotationPoints)
                                    end,
                                    text = RobloxTranslator:FormatByKey("Feature.ReportAbuse.Action.Next"),
                                },
                            },
                        },
                    }
                ),
            }
        )
    end

    local titleText = a1.titleText

    function v3.renderCenter()
        -- Line: 33
        -- upvalues: withStyle (upval), React (upval), titleText (val), normalizeFontFace (upval)
        return withStyle(function(a1)
            -- Line: 34
            -- upvalues: React (upval), titleText (upval), normalizeFontFace (upval)
            local Theme = a1.Theme
            return React.createElement(
                "TextLabel",
                {
                    TextSize = 20,
                    TextWrapped = true,
                    BackgroundTransparency = 1,
                    Text = titleText,
                    FontFace = normalizeFontFace(a1.Tokens.Typography.TitleLarge.Font),
                    TextColor3 = Theme.TextEmphasis.Color,
                    TextTransparency = Theme.TextEmphasis.Transparency,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center,
                    Size = UDim2.new(1, 0, 1, 0),
                }
            )
        end)
    end

    v2.Bar = createElement_2(HeaderBar, v3)

    return createElement("Frame", v1, v2)
end