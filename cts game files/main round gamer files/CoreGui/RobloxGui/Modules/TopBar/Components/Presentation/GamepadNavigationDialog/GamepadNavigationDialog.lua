-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.GamepadNavigationDialog.GamepadNavigationDialog
-- Decompile time: 9.69 ms

local CorePackages = game:GetService("CorePackages")
local UserInputService = game:GetService("UserInputService")

game:GetService("LocalizationService")

local ContextActionService = game:GetService("ContextActionService")
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local normalizeFontFace = require(CorePackages.Packages.Foundation).Utility.normalizeFontFace
local useDesignTokens = require(CorePackages.Workspace.Packages.Style).useDesignTokens
local useLocalization = require(CorePackages.Workspace.Packages.Localization).Hooks.useLocalization
local TopBar = script:FindFirstAncestor("TopBar")
local default = require(TopBar.Analytics).default

require(TopBar.TokenMappers.MenuNavigationPromptTokenMapper)

local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local u67 = {
    ButtonSelect = "CoreScripts.InGameMenu.Label.ViewButton",
    ButtonTouchpad = "CoreScripts.InGameMenu.Label.TouchpadButton",
    ButtonShare = "CoreScripts.InGameMenu.Label.ShareButton",
}

local function HeaderArea()
    -- Line: 44
    -- upvalues: useDesignTokens (val), useLocalization (val), React (val), normalizeFontFace (val)
    local MenuNavigationPrompt = useDesignTokens().LuaApps.MenuNavigationPrompt
    local Typography = MenuNavigationPrompt.Typography
    local Color = MenuNavigationPrompt.Color
    local Space = MenuNavigationPrompt.Space

    return React.createElement(
        "Frame",
        {LayoutOrder = 0, BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY},
        {
            Header = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    Text = (useLocalization({HeaderText = "CoreScripts.InGameMenu.EducationalPopup.UINavigation.Title"})).HeaderText,
                    FontFace = normalizeFontFace(Typography.header.Font),
                    TextSize = Typography.header.FontSize,
                    TextColor3 = Color.textColor.Color3,
                    Size = UDim2.fromOffset(0, 0),
                    AutomaticSize = Enum.AutomaticSize.XY,
                    TextXAlignment = Enum.TextXAlignment.Center,
                    TextYAlignment = Enum.TextYAlignment.Center,
                }
            ),
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, Space.titlePadding),
                    PaddingBottom = UDim.new(0, Space.titlePadding),
                    PaddingLeft = UDim.new(0, Space.bodyPadding),
                    PaddingRight = UDim.new(0, Space.bodyPadding),
                }
            ),
        }
    )
end

local function GamepadImageArea()
    -- Line: 80
    -- upvalues: useDesignTokens (val), UserInputService (val), u67 (val), useLocalization (val), React (val)
    -- upvalues: normalizeFontFace (val)
    local MenuNavigationPrompt = useDesignTokens().LuaApps.MenuNavigationPrompt
    local Typography = MenuNavigationPrompt.Typography
    local Color = MenuNavigationPrompt.Color
    local Size = MenuNavigationPrompt.Size
    local Space = MenuNavigationPrompt.Space

    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 0, AutomaticSize = Enum.AutomaticSize.XY},
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, Space.iconPadding),
                }
            ),
            ButtonLabelGroup = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 0,
                    AutomaticSize = Enum.AutomaticSize.XY,
                },
                {
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            Padding = UDim.new(0, Space.iconPadding),
                        }
                    ),
                    Icon = React.createElement(
                        "ImageLabel",
                        {
                            LayoutOrder = 0,
                            BackgroundTransparency = 1,
                            Image = UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonSelect),
                            Size = UDim2.fromOffset(Size.iconSize, Size.iconSize),
                        }
                    ),
                    ControllerButtonLabel = React.createElement(
                        "TextLabel",
                        {
                            LayoutOrder = 100,
                            BackgroundTransparency = 1,
                            Text = (useLocalization({
                                ButtonLabelText = u67[UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonSelect)]
                                    or "CoreScripts.InGameMenu.Label.ViewButton",
                            })).ButtonLabelText,
                            FontFace = normalizeFontFace(Typography.label.Font),
                            TextSize = Typography.label.FontSize,
                            TextColor3 = Color.textColor.Color3,
                            Size = UDim2.fromOffset(0, 0),
                            AutomaticSize = Enum.AutomaticSize.XY,
                            TextXAlignment = Enum.TextXAlignment.Center,
                            TextYAlignment = Enum.TextYAlignment.Center,
                        }
                    ),
                }
            ),
            ControllerImage = React.createElement(
                "ImageLabel",
                {
                    Image = "rbxasset://textures/ui/Gamepad/ControllerSelect.png",
                    LayoutOrder = 100,
                    BackgroundTransparency = 1,
                    Size = UDim2.fromScale(1, 1),
                },
                {
                    UIAspectRatioConstraint = React.createElement(
                        "UIAspectRatioConstraint",
                        {AspectRatio = Size.imageWidth / Size.imageHeight}
                    ),
                    UISizeConstraint = React.createElement(
                        "UISizeConstraint",
                        {
                            MaxSize = Vector2.new(Size.imageWidth, Size.imageHeight),
                            MinSize = Vector2.new(Size.imageWidth * 0.5, Size.imageHeight * 0.5),
                        }
                    ),
                }
            ),
        }
    )
end

local function Body(a1)
    -- Line: 156
    -- upvalues: useDesignTokens (val), UserInputService (val), u67 (val), useLocalization (val), React (val)
    -- upvalues: GamepadImageArea (val), normalizeFontFace (val), Button (val), ButtonType (val)
    -- types: a1: table
    local MenuNavigationPrompt = useDesignTokens().LuaApps.MenuNavigationPrompt
    local Typography = MenuNavigationPrompt.Typography
    local Color = MenuNavigationPrompt.Color
    local Size = MenuNavigationPrompt.Size
    local Space = MenuNavigationPrompt.Space
    local v1 = u67[(UserInputService:GetStringForKeyCode(Enum.KeyCode.ButtonSelect))]
    v1 = useLocalization({
        OkText = "CoreScripts.InGameMenu.Ok",
        Description = "CoreScripts.InGameMenu.EducationalPopup.UINavigation.Description",
    })

    return React.createElement(
        "Frame",
        {
            LayoutOrder = 200,
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.XY,
        },
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, Space.bodyPadding),
                }
            ),
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, Space.bodyPadding),
                    PaddingRight = UDim.new(0, Space.bodyPadding),
                    PaddingTop = UDim.new(0, Space.bodyPadding),
                    PaddingBottom = UDim.new(0, Space.bodyPadding),
                }
            ),
            GamepadImageArea = React.createElement(GamepadImageArea),
            ImageDescription = React.createElement(
                "TextLabel",
                {
                    LayoutOrder = 100,
                    BackgroundTransparency = 1,
                    TextWrapped = true,
                    Text = v1.Description,
                    FontFace = normalizeFontFace(Typography.caption.Font),
                    TextSize = Typography.caption.FontSize,
                    TextColor3 = Color.textColor.Color3,
                    LineHeight = Typography.caption.LineHeight,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Center,
                }
            ),
            ConfirmationButton = React.createElement(
                Button,
                {
                    layoutOrder = 200,
                    buttonType = ButtonType.PrimarySystem,
                    size = UDim2.new(1, 0, 0, Size.buttonHeight),
                    text = v1.OkText,
                    onActivated = a1.onDismissed,
                    icon = if not a1.selectButtonDismissesGamepadNavigationDialog then
                        nil
                    else
                        UserInputService:GetImageForKeyCode(Enum.KeyCode.ButtonSelect),
                }
            ),
        }
    )
end

return function(a1)
    -- Line: 218
    -- upvalues: useDesignTokens (val), React (val), default (val), ContextActionService (val), HeaderArea (val)
    -- upvalues: Body (val)
    -- types: a1: table
    local MenuNavigationPrompt = useDesignTokens().LuaApps.MenuNavigationPrompt
    local Color = MenuNavigationPrompt.Color
    local Size = MenuNavigationPrompt.Size
    local Space = MenuNavigationPrompt.Space
    local Radius = MenuNavigationPrompt.Radius

    React.useEffect(function() -- Line: 226; upvalues: default (upval), ContextActionService (upval), a1 (val)
        default:onShowGamepadNavigationDialog()

        local v1 = ContextActionService
        local ButtonSelect = if not a1.selectButtonDismissesGamepadNavigationDialog then
            Enum.KeyCode.ButtonA
        else
            Enum.KeyCode.ButtonSelect

        v1:BindCoreAction(
            "ConfirmBindComponentMapperTokenModule",
            function(a1_2, a2, a3) -- Line: 230; upvalues: a1 (upval)
                if a2 == Enum.UserInputState.End then
                    a1.onDismissed()
                end
            end,
            false,
            ButtonSelect
        )

        return function() -- Line: 241; upvalues: default (upval), ContextActionService (upval)
            default:onDismissGamepadNavigationDialog()
            ContextActionService:UnbindCoreAction("ConfirmBindComponentMapperTokenModule")
        end
    end)

    return React.createElement(
        "Frame",
        {
            BackgroundColor3 = Color.backgroundUiColor.Color3,
            BackgroundTransparency = Color.backgroundUiColor.Transparency,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.fromScale(Size.promptWidth / Size.displayWidth, 0),
            Position = UDim2.fromScale(0.5, 0.5),
            AnchorPoint = Vector2.new(0.5, 0.5),
        },
        {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, Radius.cornerRadius)}
            ),
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                }
            ),
            HeaderArea = React.createElement(HeaderArea),
            Separator = React.createElement(
                "Frame",
                {
                    LayoutOrder = 100,
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, -2 * Space.bodyPadding, 0, 1),
                    BackgroundColor3 = Color.separatorColor.Color3,
                    BackgroundTransparency = Color.separatorColor.Transparency,
                }
            ),
            Body = React.createElement(Body, a1),
            UISizeConstraint = React.createElement(
                "UISizeConstraint",
                {
                    MaxSize = Vector2.new((1 / 0), (1 / 0)),
                    MinSize = Vector2.new(Size.imageWidth + 2 * Space.bodyPadding, 1),
                }
            ),
        }
    )
end