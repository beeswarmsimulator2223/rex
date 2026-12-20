-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Components.QRCodeView.QRCodeSucceededView
-- Decompile time: 5.87 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local QRCodeDisplay = require(Parent.QRCodeDisplay)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local UserLib = require(Parent.UserLib)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local LightTheme = UIBlox.App.Style.Themes.LightTheme
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local OpenTypeSupport = UIBlox.Utility.OpenTypeSupport
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local useLocalUserInfo = require(ProfileQRCode.Utils.useLocalUserInfo)
local useStyle = UIBlox.Core.Style.useStyle
local DisplayQRCode = QRCodeDisplay.DisplayQRCode
local getStandardSizeAvatarHeadShotRbxthumb = UserLib.Utils.getStandardSizeAvatarHeadShotRbxthumb
local GetFFlagLuaAppEnableOpenTypeSupport = (require(Parent.SharedFlags)).GetFFlagLuaAppEnableOpenTypeSupport
local u51 = Images["component_assets/dropshadow_56_8"]

return function(a1)
    -- Line: 38
    -- upvalues: useLocalUserId (val), useLocalUserInfo (val), useStyle (val)
    -- upvalues: getStandardSizeAvatarHeadShotRbxthumb (val), React (val), LightTheme (val), DisplayQRCode (val)
    -- upvalues: QRCodeDisplay (val), ImageSetLabel (val), u51 (val), StyledTextLabel (val)
    -- upvalues: GetFFlagLuaAppEnableOpenTypeSupport (val), OpenTypeSupport (val)
    -- types: a1: table
    local v1 = useLocalUserId()
    local v2 = useLocalUserInfo(v1)
    local v3 = useStyle()
    local v4 = nil

    if v1 then
        v4 = getStandardSizeAvatarHeadShotRbxthumb(v1)
    end

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundTransparency = LightTheme.BackgroundUIDefault.Transparency,
            BackgroundColor3 = LightTheme.BackgroundUIDefault.Color,
            Size = UDim2.new(1, 0, 1, 0),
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
            Padding = React.createElement(
                "UIPadding",
                {
                    PaddingTop = UDim.new(0, if not a1.isSmallScreen then a1.padding else a1.padding / 2),
                    PaddingRight = UDim.new(0, a1.padding),
                    PaddingBottom = UDim.new(0, if not a1.isSmallScreen then a1.padding else a1.padding / 2),
                    PaddingLeft = UDim.new(0, a1.padding),
                }
            ),
            QRCodeWrapper = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 1,
                    Size = UDim2.new(0, a1.qrCodeLength, 0, a1.qrCodeLength),
                },
                {
                    QRCode = React.createElement(
                        DisplayQRCode,
                        {
                            qrCodeRotation = 15,
                            toEncode = a1.url,
                            ecLevel = QRCodeDisplay.ECLevels.EC_LEVEL_4,
                            sideLength = a1.qrCodeLength,
                            pixelColor = LightTheme.UIEmphasis.Color,
                        }
                    ),
                    PlayerAvatar = React.createElement(
                        "Frame",
                        {
                            Rotation = 15,
                            ZIndex = 3,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            BackgroundColor3 = LightTheme.BackgroundUIDefault.Color,
                            BackgroundTransparency = LightTheme.BackgroundUIDefault.Transparency,
                            Position = UDim2.fromScale(0.5, 0.5),
                            Size = UDim2.fromOffset(44, 44),
                        },
                        {
                            Canvas = React.createElement(
                                "CanvasGroup",
                                {
                                    BorderSizePixel = 0,
                                    ClipsDescendants = true,
                                    BackgroundColor3 = LightTheme.BackgroundUIDefault.Color,
                                    BackgroundTransparency = LightTheme.BackgroundUIDefault.Transparency,
                                    Size = UDim2.fromScale(1, 1),
                                },
                                {
                                    Avatar = React.createElement(
                                        "ImageLabel",
                                        {
                                            BorderSizePixel = 0,
                                            Rotation = -15,
                                            ZIndex = 2,
                                            AnchorPoint = Vector2.new(0.5, 0.5),
                                            BackgroundColor3 = LightTheme.BackgroundUIDefault.Color,
                                            BackgroundTransparency = LightTheme.BackgroundUIDefault.Transparency,
                                            Image = v4,
                                            Position = UDim2.fromScale(0.5, 0.5),
                                            Size = UDim2.fromOffset(60, 60),
                                        }
                                    ),
                                }
                            ),
                            UIStroke = React.createElement(
                                "UIStroke",
                                {
                                    Thickness = 2,
                                    Color = LightTheme.BackgroundUIDefault.Color,
                                }
                            ),
                        }
                    ),
                    BigShadow = React.createElement(
                        ImageSetLabel,
                        {
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            ZIndex = 2,
                            AnchorPoint = Vector2.new(0.5, 0.5),
                            Position = UDim2.new(0.5, 0, 0.5, 0),
                            Size = UDim2.new(0, 70, 0, 70),
                            Image = u51,
                            ScaleType = Enum.ScaleType.Slice,
                            SliceCenter = Rect.new(28, 28, 29, 29),
                            ImageColor3 = v3.Theme.DropShadow.Color,
                            ImageTransparency = v3.Theme.DropShadow.Transparency,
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
                    Size = UDim2.new(0, 0, 0, 10),
                }
            ),
            DisplayName = React.createElement(
                StyledTextLabel,
                {
                    layoutOrder = 3,
                    lineHeight = 1,
                    fluidSizing = false,
                    richText = false,
                    text = v2.displayName,
                    fontStyle = v3.Font.SubHeader1,
                    colorStyle = LightTheme.TextEmphasis,
                    automaticSize = Enum.AutomaticSize.Y,
                    textTruncate = Enum.TextTruncate.AtEnd,
                    textXAlignment = Enum.TextXAlignment.Center,
                    textYAlignment = Enum.TextYAlignment.Center,
                    size = UDim2.new(1, 0, 0, 0),
                }
            ),
            Username = React.createElement(
                StyledTextLabel,
                {
                    layoutOrder = 4,
                    lineHeight = 1,
                    fluidSizing = false,
                    richText = false,
                    size = UDim2.new(1, 0, 0, 0),
                    text = "@" .. v2.username or "",
                    fontStyle = v3.Font.CaptionBody,
                    automaticSize = Enum.AutomaticSize.Y,
                    colorStyle = LightTheme.TextEmphasis,
                    textTruncate = Enum.TextTruncate.AtEnd,
                    textXAlignment = Enum.TextXAlignment.Center,
                    textYAlignment = Enum.TextYAlignment.Center,
                    openTypeFeatures = if not GetFFlagLuaAppEnableOpenTypeSupport() then
                        nil
                    else
                        OpenTypeSupport:getUserNameStylisticAlternative(),
                }
            ),
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0.05, 0)}
            ),
        }
    )
end