-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AmpUpsell.AmpUpsell.Components.Upsells.IdentityVerification.IDVErrorScreen
-- Decompile time: 3.60 ms

local Parent = script:FindFirstAncestor("AmpUpsell").Parent
local UIBlox = require(Parent.UIBlox)
local React = require(Parent.React)
local IconSize = UIBlox.App.Constant.IconSize
local Images = UIBlox.App.ImageSet.Images
local useStyle = UIBlox.Core.Style.useStyle
local StyledTextLabel = UIBlox.App.Text.StyledTextLabel
local PartialPageModal = UIBlox.App.Dialog.Modal.PartialPageModal
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local useSelector = (require(Parent.RoactUtils)).Hooks.RoactRodux.useSelector

return function(a1)
    -- Line: 26
    -- upvalues: useStyle (val), useSelector (val), React (val), PartialPageModal (val), ButtonType (val)
    -- upvalues: ImageSetLabel (val), IconSize (val), Images (val), StyledTextLabel (val)
    -- types: a1: table
    local errorTitle = a1.errorTitle
    local errorDescription = a1.errorDescription
    local onClose = a1.onClose
    local buttonText = a1.buttonText
    local v1 = useStyle()

    return React.createElement(
        PartialPageModal,
        {
            bottomPadding = 20,
            title = errorTitle,
            screenSize = useSelector(function(a1) -- Line: 32
                return a1.ScreenSize
            end),
            onCloseClicked = function() -- Line: 39; upvalues: onClose (val)
                onClose()
            end,
            buttonStackProps = {
                buttonHeight = 48,
                forcedFillDirection = Enum.FillDirection.Horizontal,
                buttons = {
                    {
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            isDisabled = false,
                            onActivated = function() -- Line: 51; upvalues: onClose (val)
                                onClose()
                            end,
                            text = buttonText,
                        },
                    },
                },
            },
        },
        {
            ViewFrame = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.XY},
                {
                    UIPadding = React.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0, 24),
                            PaddingBottom = UDim.new(0, 24),
                        }
                    ),
                    UIListLayout = React.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            FillDirection = Enum.FillDirection.Vertical,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            Padding = UDim.new(0, 20),
                        }
                    ),
                    ImageIcon = React.createElement(
                        ImageSetLabel,
                        {
                            LayoutOrder = 1,
                            BackgroundTransparency = 1,
                            Size = UDim2.new(0, IconSize.XXLarge, 0, IconSize.XXLarge),
                            ScaleType = Enum.ScaleType.Fit,
                            Image = Images["icons/graphic/error_xlarge"],
                            ImageTransparency = v1.Theme.SystemPrimaryDefault.Transparency,
                        }
                    ),
                    ErrorText = React.createElement(
                        StyledTextLabel,
                        {
                            lineHeight = 1,
                            layoutOrder = 2,
                            text = errorDescription,
                            fontStyle = v1.Font.CaptionBody,
                            colorStyle = v1.Theme.TextEmphasis,
                            size = UDim2.new(1, 0, 0, 0),
                            textTruncate = Enum.TextTruncate.AtEnd,
                            textXAlignment = Enum.TextXAlignment.Center,
                            textYAlignment = Enum.TextYAlignment.Center,
                            automaticSize = Enum.AutomaticSize.XY,
                        }
                    ),
                }
            ),
        }
    )
end