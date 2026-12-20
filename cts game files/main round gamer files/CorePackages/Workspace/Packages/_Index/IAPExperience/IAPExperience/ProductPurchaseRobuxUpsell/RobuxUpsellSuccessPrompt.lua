-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchaseRobuxUpsell.RobuxUpsellSuccessPrompt
-- Decompile time: 6.03 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local RoactFitComponents = require(Parent_2.RoactFitComponents)
local FitFrameVertical = RoactFitComponents.FitFrameVertical
local FitTextLabel = RoactFitComponents.FitTextLabel
local UIBlox = require(Parent_2.UIBlox)
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local IconSize = UIBlox.App.Constant.IconSize
local withStyle = UIBlox.Core.Style.withStyle
local MultiTextLocalizer = require(Parent.Locale.MultiTextLocalizer)
local ModelViewport = require(Parent.Generic.ModelViewport)
local u43 = Images["icons/status/imageunavailable"]
local v1 = Roact.Component:extend(script.Name)
v1.defaultProps = {anchorPoint = Vector2.new(0.5, 0.5), position = UDim2.new(0.5, 0, 0.5, 0)}

function v1.init(a1) -- Line: 48; upvalues: Roact (val)
    a1.contentRef = Roact.createRef()
    a1.state = {contentSize = Vector2.new(0, 0)}

    function a1.changeContentSize(a1_2) -- Line: 54; upvalues: a1 (val)
        if a1.state.contentSize ~= a1_2.AbsoluteSize then
            a1:setState({contentSize = a1_2.AbsoluteSize})
        end
    end
end

function v1.render(a1) -- Line: 63; upvalues: Roact (val), MultiTextLocalizer (val)
    return Roact.createElement(
        MultiTextLocalizer,
        {
            keys = {
                PurchaseSucceededTitle = {key = "IAPExperience.PurchaseSuccess.Title.PurchaseSucceeded"},
                YouOwnText = {
                    key = "IAPExperience.PurchaseSuccess.Text.YouOwn",
                    params = {name = a1.props.itemName},
                },
                BalanceNow = {key = "IAPExperience.PurchaseSuccess.Text.BalanceNow"},
                BackToGameButtonText = {key = "IAPExperience.PurchaseSuccess.Action.BackToGame"},
                EquipText = {key = "IAPExperience.PurchaseSuccess.Action.Equip"},
                BackToShopText = {key = "IAPExperience.PurchaseSuccess.Action.BackToShop"},
            },
            render = function(a1_2) -- Line: 88; upvalues: a1 (val); types: a1_2: table
                return a1:renderAlert(a1_2)
            end,
        }
    )
end

function v1:renderAlert(a2)
    -- Line: 94
    -- upvalues: withStyle (val), ButtonType (val), Roact (val), ImageSetLabel (val), IconSize (val), u43 (val)
    -- upvalues: ModelViewport (val), InteractiveAlert (val), FitFrameVertical (val), FitTextLabel (val)
    -- types: self: table, a2: table
    local props = self.props
    return withStyle(function(a1)
        -- Line: 97
        -- upvalues: a2 (val), props (val), self (val), ButtonType (upval), Roact (upval), ImageSetLabel (upval)
        -- upvalues: IconSize (upval), u43 (upval), ModelViewport (upval), InteractiveAlert (upval)
        -- upvalues: FitFrameVertical (upval), FitTextLabel (upval)
        local v1
        local Theme = a1.Theme
        local Font = a1.Font
        local u20 = a2.YouOwnText
            .. " "
                .. a2.BalanceNow:gsub("{robux}", (utf8.char(57346)) .. (tostring(props.balance)))

        if not self.props.equipActivated then
            v1 = {
                buttons = {
                    {
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            onActivated = props.doneActivated,
                            text = a2.BackToGameButtonText,
                            inputIcon = props.confirmControllerIcon,
                        },
                    },
                },
            }
        else
            v1 = {
                buttons = {
                    {
                        props = {
                            onActivated = props.doneActivated,
                            text = a2.BackToShopText,
                            inputIcon = props.cancelControllerIcon,
                        },
                    },
                    {
                        buttonType = ButtonType.PrimarySystem,
                        props = {
                            onActivated = props.equipActivated,
                            text = a2.EquipText,
                            inputIcon = props.confirmControllerIcon,
                        },
                    },
                },
            }
        end

        local u106 = if not props.itemIcon then
            Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 5, 0, 5),
                    Size = UDim2.new(0, IconSize.Large, 0, IconSize.Large),
                    ScaleType = Enum.ScaleType.Stretch,
                    Image = u43,
                    ImageColor3 = Theme.UIDefault.Color,
                    ImageTransparency = Theme.UIDefault.Transparency,
                }
            )
        else
            Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    ImageTransparency = 0,
                    Position = UDim2.new(0, 5, 0, 5),
                    Size = UDim2.new(0, 85, 0, 85),
                    ScaleType = Enum.ScaleType.Stretch,
                    Image = props.itemIcon,
                }
            )

        if props.model then
            u106 = Roact.createElement(
                ModelViewport,
                {
                    model = props.model,
                    Position = UDim2.fromOffset(5, 5),
                    Size = UDim2.fromOffset(85, 85),
                }
            )
        end

        return (Roact.createElement(
            InteractiveAlert,
            {
                screenSize = props.screenSize,
                position = props.position,
                anchorPoint = props.anchorPoint,
                title = a2.PurchaseSucceededTitle,
                middleContent = function()
                    -- Line: 175
                    -- upvalues: Roact (upval), FitFrameVertical (upval), self (upval), u106 (ref), FitTextLabel (upval)
                    -- upvalues: Font (val), u20 (val), Theme (val)
                    local createElement = Roact.createElement
                    local v1 = FitFrameVertical
                    local v2 = {
                        BackgroundTransparency = 1,
                        width = UDim.new(1, 0),
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        contentPadding = UDim.new(0, 24),
                    }
                    v2[Roact.Ref] = self.contentRef
                    v2[Roact.Change.AbsoluteSize] = self.changeContentSize

                    return createElement(
                        v1,
                        v2,
                        {
                            ItemIconFrame = Roact.createElement(
                                FitFrameVertical,
                                {
                                    LayoutOrder = 0,
                                    BackgroundTransparency = 1,
                                    width = UDim.new(1, 0),
                                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                                    VerticalAlignment = Enum.VerticalAlignment.Center,
                                },
                                {ItemIcon = u106}
                            ),
                            YouOwnText = Roact.createElement(
                                FitTextLabel,
                                {
                                    LayoutOrder = 1,
                                    BackgroundTransparency = 1,
                                    TextWrapped = true,
                                    width = FitTextLabel.Width.FitToText,
                                    maximumWidth = self.state.contentSize.X,
                                    Font = Font.Body.Font,
                                    Text = u20,
                                    TextSize = Font.BaseSize * Font.Body.RelativeSize,
                                    TextColor3 = Theme.TextDefault.Color,
                                }
                            ),
                        }
                    )
                end,
                buttonStackInfo = v1,
            }
        ))
    end)
end

return v1