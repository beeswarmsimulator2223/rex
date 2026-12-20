-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Components.QRCodeView.QRCodeFailedView
-- Decompile time: 3.55 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local useStyle = UIBlox.Core.Style.useStyle
local TextKeys = require(ProfileQRCode.Common.TextKeys)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Button = UIBlox.App.Button.Button
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Images = UIBlox.App.ImageSet.Images
local StandardButtonSize = UIBlox.App.Button.Enum.StandardButtonSize
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local IconSize = UIBlox.App.Constant.IconSize
local u51 = Color3.new(1, 1, 1)
local u52 = Images["icons/common/refresh"]
local u53 = Images["icons/graphic/error_xlarge"]

return function(a1)
    -- Line: 30
    -- upvalues: useStyle (val), useLocalization (val), TextKeys (val), React (val), u51 (val), IconSize (val)
    -- upvalues: ImageSetLabel (val), u53 (val), StyledTextLabel (val), Button (val), ButtonType (val)
    -- upvalues: StandardButtonSize (val), u52 (val)
    -- types: a1: table
    local v1 = useStyle()
    return React.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Vertical,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                }
            ),
            Wrapper = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, 0, 0, 0),
                },
                {
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                    ImageWrapper = React.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            BackgroundColor3 = u51,
                            Size = UDim2.fromOffset(IconSize.XLarge, IconSize.XLarge),
                        },
                        {
                            FailedImage = React.createElement(
                                ImageSetLabel,
                                {
                                    BackgroundTransparency = 1,
                                    LayoutOrder = 1,
                                    AnchorPoint = Vector2.new(0.5, 0.5),
                                    Image = u53,
                                    Size = UDim2.fromOffset(IconSize.XLarge, IconSize.XLarge),
                                    Position = UDim2.fromScale(0.5, 0.5),
                                }
                            ),
                        }
                    ),
                    Spacer1 = React.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            BackgroundTransparency = 1,
                            LayoutOrder = 2,
                            Size = UDim2.new(0, 0, 0, 12),
                        }
                    ),
                    FailedMessage = React.createElement(
                        StyledTextLabel,
                        {
                            layoutOrder = 3,
                            fluidSizing = false,
                            richText = false,
                            size = UDim2.new(1, 0, 0, 0),
                            text = (useLocalization({failedToLoadMessage = TextKeys.FailedToLoad})).failedToLoadMessage,
                            fontStyle = v1.Font.CaptionBody,
                            colorStyle = v1.Theme.TextMuted,
                            automaticSize = Enum.AutomaticSize.Y,
                            textTruncate = Enum.TextTruncate.AtEnd,
                            textXAlignment = Enum.TextXAlignment.Center,
                            textYAlignment = Enum.TextYAlignment.Center,
                        }
                    ),
                    Spacer2 = React.createElement(
                        "Frame",
                        {
                            BorderSizePixel = 0,
                            BackgroundTransparency = 1,
                            LayoutOrder = 4,
                            Size = UDim2.new(0, 0, 0, 20),
                        }
                    ),
                    RetryButton = React.createElement(
                        Button,
                        {
                            layoutOrder = 5,
                            buttonType = ButtonType.Secondary,
                            standardSize = StandardButtonSize.Regular,
                            icon = u52,
                            onActivated = a1.onActivated,
                        }
                    ),
                }
            ),
        }
    )
end