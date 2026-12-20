-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting.InGameAssetReportUI.Components.InGameAssetReportLandscapeHeader
-- Decompile time: 8.59 ms

local Parent = script:FindFirstAncestor("InGameAssetReporting").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local ButtonStack = UIBlox.App.Button.ButtonStack
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local HeaderBar = UIBlox.App.Bar.HeaderBar
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local Images = UIBlox.App.ImageSet.Images
local withStyle = UIBlox.Style.withStyle

local function renderHeaderBarCenter(a1) -- Line: 32; upvalues: withStyle (val), React (val), normalizeFontFace (val)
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

local function renderHeaderBarRight(a1, a2, a3)
    -- Line: 90
    -- upvalues: React (val), ButtonStack (val), ButtonType (val)
    return function()
        -- Line: 91
        -- upvalues: React (upval), ButtonStack (upval), ButtonType (upval), a1 (val), a3 (val)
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
                                props = {onActivated = a1, text = a3},
                            },
                        },
                    }
                ),
            }
        )
    end
end

return function(a1)
    -- Line: 116
    -- upvalues: React (val), HeaderBar (val), IconButton (val), IconSize (val), Images (val), ButtonStack (val)
    -- upvalues: ButtonType (val), withStyle (val), normalizeFontFace (val)
    -- types: a1: table
    local createElement = React.createElement
    local v1 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 0.1,
        LayoutOrder = 1,
        ZIndex = 2,
        BackgroundColor3 = Color3.fromHex("#000000"),
        Size = UDim2.new(1, 0, 0, 71),
    }
    local v2 = {}
    local createElement_2 = React.createElement
    local v3 = {backgroundTransparency = 1, barHeight = 72}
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

    local nextAction = a1.nextAction
    local annotationPoints = a1.annotationPoints
    local nextText = a1.nextText

    function v3.renderRight()
        -- Line: 91
        -- upvalues: React (upval), ButtonStack (upval), ButtonType (upval), nextAction (val), nextText (val)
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
                                props = {onActivated = nextAction, text = nextText},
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