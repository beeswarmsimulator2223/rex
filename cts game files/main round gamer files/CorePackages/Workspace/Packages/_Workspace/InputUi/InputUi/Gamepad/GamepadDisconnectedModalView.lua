-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InputUi.InputUi.Gamepad.GamepadDisconnectedModalView
-- Decompile time: 15.28 ms

local MemStorageService = game:GetService("MemStorageService")
local UserInputService = game:GetService("UserInputService")
local Parent = script:FindFirstAncestor("InputUi").Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local useDesignTokens = require(Parent.Style).useDesignTokens

require(script.Parent.GamepadDisconnectTokenMapper)

local EngineFeature = game:GetEngineFeature("GamepadMessageKeyEngineFeature")

return function(a1)
    -- Line: 25
    -- upvalues: useDesignTokens (val), EngineFeature (val), MemStorageService (val), useLocalization (val)
    -- upvalues: UserInputService (val), React (val), ImageSetLabel (val), Images (val), normalizeFontFace (val)
    local v1
    local v2 = useDesignTokens()
    local Color3 = v2.Color.Content.Emphasis.Color3
    local Transparency = v2.Color.Content.Emphasis.Transparency
    local GamepadDisconnect = v2.LuaApps.GamepadDisconnect
    local designWidth = GamepadDisconnect.designWidth
    local imageWidth = GamepadDisconnect.imageWidth
    local imageHeight = GamepadDisconnect.imageHeight
    local textContainerWidth = GamepadDisconnect.textContainerWidth
    local horizontalInnerPadding = GamepadDisconnect.horizontalInnerPadding
    local verticalPadding = GamepadDisconnect.verticalPadding

    if not EngineFeature then
        v1 = "Feature.GamepadDisconnect.Label.Message"
    else
        v1 = MemStorageService:GetItem("GamepadDisconnectMessageKey")

        if v1 == "" then
            v1 = "Feature.GamepadDisconnect.Label.MessageGeneric"
        end
    end

    local v3 = useLocalization({title = "Feature.GamepadDisconnect.Label.Title", message = v1})

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Active = true,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.new(1, 0, 1, 0),
        },
        {
            Modal = React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    Size = UDim2.new(1, 0, 1, -verticalPadding * 2),
                    BackgroundTransparency = v2.Color.OverMedia.OverMedia_0.Transparency,
                    BackgroundColor3 = v2.Color.OverMedia.OverMedia_0.Color3,
                },
                {
                    Content = React.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.fromScale(0.5, 0.5),
                            Size = UDim2.new(1, 0, 0, imageHeight),
                        },
                        {
                            UIListLayout = React.createElement(
                                "UIListLayout",
                                {
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                    Padding = UDim.new(horizontalInnerPadding / designWidth, 0),
                                }
                            ),
                            ControllerImage = React.createElement(
                                "ImageLabel",
                                {
                                    Image = "rbxasset://textures/ui/Gamepad/Controller.png",
                                    BackgroundTransparency = 1,
                                    LayoutOrder = 1,
                                    Size = UDim2.new(imageWidth / designWidth, 0, 0, imageHeight),
                                    ScaleType = Enum.ScaleType.Fit,
                                },
                                {
                                    UIAspectRatioConstraint = React.createElement(
                                        "UIAspectRatioConstraint",
                                        {AspectRatio = imageWidth / imageHeight}
                                    ),
                                    UISizeConstraint = React.createElement(
                                        "UISizeConstraint",
                                        {
                                            MaxSize = Vector2.new(imageWidth, imageHeight),
                                            MinSize = Vector2.new(imageWidth * 0.5, imageHeight * 0.5),
                                        }
                                    ),
                                }
                            ),
                            TextContainer = React.createElement(
                                "Frame",
                                {
                                    BackgroundTransparency = 1,
                                    LayoutOrder = 2,
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                    Size = UDim2.new(textContainerWidth / designWidth, 0, 0, imageHeight),
                                },
                                {
                                    UIListLayout = React.createElement(
                                        "UIListLayout",
                                        {
                                            FillDirection = Enum.FillDirection.Vertical,
                                            SortOrder = Enum.SortOrder.LayoutOrder,
                                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                            VerticalAlignment = Enum.VerticalAlignment.Center,
                                            Padding = UDim.new(0, v2.Size.Size_800),
                                        }
                                    ),
                                    TitleRow = React.createElement(
                                        "Frame",
                                        {
                                            BackgroundTransparency = 1,
                                            LayoutOrder = 1,
                                            AutomaticSize = Enum.AutomaticSize.Y,
                                            Size = UDim2.fromScale(1, 0),
                                        },
                                        {
                                            UIListLayout = React.createElement(
                                                "UIListLayout",
                                                {
                                                    FillDirection = Enum.FillDirection.Horizontal,
                                                    SortOrder = Enum.SortOrder.LayoutOrder,
                                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                                    Padding = UDim.new(24 / textContainerWidth, 0),
                                                }
                                            ),
                                            Icon = React.createElement(
                                                ImageSetLabel,
                                                {BackgroundTransparency = 1, LayoutOrder = 1, Image = Images["icons/menu/about_large"], Size = UDim2.fromOffset(v2.Size.Size_1200, v2.Size.Size_1200)}
                                            ),
                                            Title = React.createElement(
                                                "TextLabel",
                                                {
                                                    BackgroundTransparency = 1,
                                                    LayoutOrder = 2,
                                                    Text = v3.title,
                                                    TextColor3 = Color3,
                                                    TextTransparency = Transparency,
                                                    TextSize = v2.Typography.HeadingLarge.FontSize,
                                                    FontFace = normalizeFontFace(v2.Typography.HeadingLarge.Font),
                                                    TextXAlignment = Enum.TextXAlignment.Left,
                                                }
                                            ),
                                        }
                                    ),
                                    Message = React.createElement(
                                        "TextLabel",
                                        {
                                            BackgroundTransparency = 1,
                                            LayoutOrder = 2,
                                            TextWrapped = true,
                                            Text = string.format(v3.message, a1.username, UserInputService:GetStringForKeyCode(Enum.KeyCode.A)),
                                            AutomaticSize = Enum.AutomaticSize.XY,
                                            Size = UDim2.fromOffset(0, 0),
                                            TextColor3 = Color3,
                                            TextTransparency = Transparency,
                                            TextSize = v2.Typography.TitleLarge.FontSize,
                                            FontFace = normalizeFontFace(v2.Typography.TitleLarge.Font),
                                            TextXAlignment = Enum.TextXAlignment.Left,
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
end