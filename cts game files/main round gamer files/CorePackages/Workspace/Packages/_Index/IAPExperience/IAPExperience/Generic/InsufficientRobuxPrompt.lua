-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.InsufficientRobuxPrompt
-- Decompile time: 4.25 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local RoactFitComponents = require(Parent_2.RoactFitComponents)
local FitFrameVertical = RoactFitComponents.FitFrameVertical
local FitFrameHorizontal = RoactFitComponents.FitFrameHorizontal
local FitTextLabel = RoactFitComponents.FitTextLabel
local UIBlox = require(Parent_2.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local withStyle = UIBlox.Core.Style.withStyle
local MultiTextLocalizer = require(Parent.Locale.MultiTextLocalizer)
local u37 = Images["icons/common/robux"]
local v1 = Roact.Component:extend(script.Name)
v1.defaultProps = {anchorPoint = Vector2.new(0.5, 0.5), position = UDim2.new(0.5, 0, 0.5, 0)}

function v1.render(a1) -- Line: 45; upvalues: Roact (val), MultiTextLocalizer (val)
    return Roact.createElement(
        MultiTextLocalizer,
        {
            keys = {
                title = {key = "IAPExperience.InsufficientRobux.Title.InsufficientRobux"},
                dontHaveEnough = {key = "IAPExperience.InsufficientRobux.Text.DontHaveEnough"},
                currentBalance = {key = "IAPExperience.InsufficientRobux.Text.CurrentBalance"},
                cancel = {key = "IAPExperience.InsufficientRobux.Action.Cancel"},
                buyRobux = {key = "IAPExperience.InsufficientRobux.Action.BuyRobux"},
            },
            render = function(a1_2) -- Line: 64; upvalues: a1 (val); types: a1_2: table
                return a1:renderAlert(a1_2)
            end,
        }
    )
end

function v1.renderAlert(a1, a2)
    -- Line: 70
    -- upvalues: withStyle (val), Roact (val), InteractiveAlert (val), ButtonType (val), FitFrameVertical (val)
    -- upvalues: RoactFitComponents (val), FitTextLabel (val), FitFrameHorizontal (val), ImageSetLabel (val), u37 (val)
    -- types: a1: table, a2: table
    return withStyle(function(a1_2)
        -- Line: 71
        -- upvalues: Roact (upval), InteractiveAlert (upval), a1 (val), a2 (val), ButtonType (upval)
        -- upvalues: FitFrameVertical (upval), RoactFitComponents (upval), FitTextLabel (upval)
        -- upvalues: FitFrameHorizontal (upval), ImageSetLabel (upval), u37 (upval)
        local Font = a1_2.Font
        local Theme = a1_2.Theme
        local u6 = Font.BaseSize * Font.Body.RelativeSize

        return Roact.createElement(
            InteractiveAlert,
            {
                screenSize = a1.props.screenSize,
                title = a2.title,
                bodyText = a2.dontHaveEnough,
                buttonStackInfo = {
                    buttons = {
                        {
                            isDefaultChild = true,
                            props = {onActivated = a1.props.closePrompt, text = a2.cancel},
                        },
                        {
                            buttonType = ButtonType.PrimarySystem,
                            props = {onActivated = a1.props.buyRobux, text = a2.buyRobux},
                        },
                    },
                },
                middleContent = function()
                    -- Line: 99
                    -- upvalues: Roact (upval), FitFrameVertical (upval), RoactFitComponents (upval)
                    -- upvalues: FitTextLabel (upval), Font (val), a2 (upval), Theme (val), u6 (val)
                    -- upvalues: FitFrameHorizontal (upval), ImageSetLabel (upval), u37 (upval), a1 (upval)
                    return Roact.createElement(
                        FitFrameVertical,
                        {
                            BackgroundTransparency = 1,
                            margin = RoactFitComponents.Rect.quad(10, 0, 10, 0),
                            contentPadding = UDim.new(0, 30),
                            width = UDim.new(1, 0),
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                        },
                        {
                            CurrentBalanceLabel = Roact.createElement(
                                FitTextLabel,
                                {
                                    BackgroundTransparency = 1,
                                    LayoutOrder = 0,
                                    width = FitTextLabel.Width.FitToText,
                                    Font = Font.Body.Font,
                                    Text = a2.currentBalance,
                                    TextColor3 = Theme.TextDefault.Color,
                                    TextTransparency = Theme.TextDefault.Transparency,
                                    TextSize = u6,
                                }
                            ),
                            RobuxAmount = Roact.createElement(
                                FitFrameHorizontal,
                                {
                                    BackgroundTransparency = 1,
                                    LayoutOrder = 1,
                                    height = UDim.new(1, 0),
                                    contentPadding = UDim.new(0, 10),
                                    FillDirection = Enum.FillDirection.Horizontal,
                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                },
                                {
                                    Icon = Roact.createElement(
                                        ImageSetLabel,
                                        {
                                            LayoutOrder = 1,
                                            BackgroundTransparency = 1,
                                            Size = UDim2.fromOffset(u6, u6),
                                            Image = u37,
                                            ImageColor3 = Theme.TextDefault.Color,
                                            ImageTransparency = Theme.TextDefault.Transparency,
                                        }
                                    ),
                                    Text = Roact.createElement(
                                        FitTextLabel,
                                        {
                                            LayoutOrder = 2,
                                            BackgroundTransparency = 1,
                                            width = FitTextLabel.Width.FitToText,
                                            Text = a1.props.robuxBalance,
                                            Font = Font.Body.Font,
                                            TextColor3 = Theme.TextDefault.Color,
                                            TextTransparency = Theme.TextDefault.Transparency,
                                            TextSize = u6,
                                        }
                                    ),
                                }
                            ),
                        }
                    )
                end,
            }
        )
    end)
end

return v1