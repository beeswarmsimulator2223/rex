-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InGameAssetReporting.InGameAssetReporting.InGameAssetReportUI.Components.InGameAssetReportPortraitHeaderFooter
-- Decompile time: 8.62 ms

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

local function renderHeaderBarLeft(a1, a2, a3)
    -- Line: 32
    -- upvalues: React (val), IconButton (val), IconSize (val), Images (val)
    return function()
        -- Line: 33
        -- upvalues: React (upval), IconButton (upval), IconSize (upval), Images (upval), a1 (val)
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(0, 30, 1, 0)},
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
            }
        )
    end
end

local function renderHeaderBarCenter(a1) -- Line: 54; upvalues: withStyle (val), React (val), normalizeFontFace (val)
    return function() -- Line: 55; upvalues: withStyle (upval), React (upval), a1 (val), normalizeFontFace (upval)
        return withStyle(function(a1_2) -- Line: 56; upvalues: React (upval), a1 (upval), normalizeFontFace (upval)
            local CurrentCamera = game.Workspace.CurrentCamera
            local v1 = 300

            if CurrentCamera ~= nil then
                v1 = CurrentCamera.ViewportSize.X - 150
            end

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
                    Size = UDim2.new(0, v1, 1, 0),
                }
            )
        end)
    end
end

local function renderHeaderBarRight(a1, a2, a3, a4, a5)
    -- Line: 82
    -- upvalues: React (val), IconButton (val), IconSize (val), Images (val)
    return function()
        -- Line: 89
        -- upvalues: React (upval), IconButton (upval), IconSize (upval), Images (upval), a4 (val), a2 (val), a5 (val)
        -- upvalues: a3 (val)
        return React.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = UDim2.new(0, 60, 1, 0)},
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
                UndoButton = React.createElement(
                    IconButton,
                    {
                        layoutOrder = 1,
                        iconSize = IconSize.Medium,
                        icon = Images["icons/actions/edit/undo"],
                        isDisabled = not a4,
                        onActivated = a2,
                    }
                ),
                RedoButton = React.createElement(
                    IconButton,
                    {
                        layoutOrder = 2,
                        iconSize = IconSize.Medium,
                        icon = Images["icons/actions/edit/redo"],
                        isDisabled = not a5,
                        onActivated = a3,
                    }
                ),
            }
        )
    end
end

return {
    PortraitModeHeader = function(a1)
        -- Line: 118
        -- upvalues: React (val), HeaderBar (val), IconButton (val), IconSize (val), Images (val), withStyle (val)
        -- upvalues: normalizeFontFace (val)
        -- types: a1: table
        local v1
        local isRedoEnabled_2 = a1.isRedoEnabled or a1.isUndoEnabled
        local createElement = React.createElement
        local v2 = {
            BorderSizePixel = 0,
            BackgroundTransparency = 0.1,
            LayoutOrder = 1,
            ZIndex = 2,
            BackgroundColor3 = Color3.fromHex("#000000"),
            Size = UDim2.new(1, 0, 0, 72),
        }
        local v3 = {}
        local createElement_2 = React.createElement
        local v4 = {backgroundTransparency = 1, barHeight = 72, margin = 12, isSecondary = true}
        local backAction = a1.backAction
        local isRedoEnabled_3 = a1.isRedoEnabled
        local isUndoEnabled_2 = a1.isUndoEnabled

        function v4.renderLeft()
            -- Line: 33
            -- upvalues: React (upval), IconButton (upval), IconSize (upval), Images (upval), backAction (val)
            return React.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(0, 30, 1, 0)},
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
                }
            )
        end

        if not isRedoEnabled_2 then
            function v1() -- Line: 142
            end
        else
            local annotationPoints = a1.annotationPoints
            local undoAnnotationPoints = a1.undoAnnotationPoints
            local redoAnnotationPoints = a1.redoAnnotationPoints
            local isUndoEnabled = a1.isUndoEnabled
            local isRedoEnabled = a1.isRedoEnabled

            function v1()
                -- Line: 89
                -- upvalues: React (upval), IconButton (upval), IconSize (upval), Images (upval), isUndoEnabled (val)
                -- upvalues: undoAnnotationPoints (val), isRedoEnabled (val), redoAnnotationPoints (val)
                return React.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, Size = UDim2.new(0, 60, 1, 0)},
                    {
                        Layout = React.createElement(
                            "UIListLayout",
                            {
                                FillDirection = Enum.FillDirection.Horizontal,
                                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                VerticalAlignment = Enum.VerticalAlignment.Center,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                            }
                        ),
                        UndoButton = React.createElement(
                            IconButton,
                            {
                                layoutOrder = 1,
                                iconSize = IconSize.Medium,
                                icon = Images["icons/actions/edit/undo"],
                                isDisabled = not isUndoEnabled,
                                onActivated = undoAnnotationPoints,
                            }
                        ),
                        RedoButton = React.createElement(
                            IconButton,
                            {
                                layoutOrder = 2,
                                iconSize = IconSize.Medium,
                                icon = Images["icons/actions/edit/redo"],
                                isDisabled = not isRedoEnabled,
                                onActivated = redoAnnotationPoints,
                            }
                        ),
                    }
                )
            end
        end

        v4.renderRight = v1
        local titleText = a1.titleText

        function v4.renderCenter()
            -- Line: 55
            -- upvalues: withStyle (upval), React (upval), titleText (val), normalizeFontFace (upval)
            return withStyle(function(a1)
                -- Line: 56
                -- upvalues: React (upval), titleText (upval), normalizeFontFace (upval)
                local CurrentCamera = game.Workspace.CurrentCamera
                local v1 = 300

                if CurrentCamera ~= nil then
                    v1 = CurrentCamera.ViewportSize.X - 150
                end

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
                        Size = UDim2.new(0, v1, 1, 0),
                    }
                )
            end)
        end

        v3.Bar = createElement_2(HeaderBar, v4)

        return createElement("Frame", v2, v3)
    end,
    PortraitModeFooter = function(a1) -- Line: 149; upvalues: React (val), ButtonStack (val), ButtonType (val); types: a1: table
        return React.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                BackgroundTransparency = 0.1,
                LayoutOrder = 4,
                Size = UDim2.new(1, 0, 0, 60),
                BackgroundColor3 = Color3.fromHex("#000000"),
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.fromScale(0, 1),
            },
            {
                Layout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    }
                ),
                Container = React.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, Size = UDim2.new(0, 400, 1, 0)},
                    {
                        Padding = React.createElement(
                            "UIPadding",
                            {
                                PaddingTop = UDim.new(0, 12),
                                PaddingBottom = UDim.new(0, 12),
                                PaddingLeft = UDim.new(0, 32),
                                PaddingRight = UDim.new(0, 32),
                            }
                        ),
                        ActionButtons = React.createElement(
                            ButtonStack,
                            {
                                marginBetween = 8,
                                buttons = {
                                    {
                                        buttonType = ButtonType.PrimarySystem,
                                        props = {onActivated = a1.nextAction, text = a1.nextText},
                                    },
                                },
                            }
                        ),
                    }
                ),
            }
        )
    end,
}