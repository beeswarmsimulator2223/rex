-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchaseRobuxUpsell.InsufficientRobuxProductPrompt
-- Decompile time: 4.10 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local FitFrameVertical = (require(Parent_2.RoactFitComponents)).FitFrameVertical
local UIBlox = require(Parent_2.UIBlox)
local normalizeFontFace = require(Parent_2.Foundation).Utility.normalizeFontFace
local InteractiveAlert = UIBlox.App.Dialog.Alert.InteractiveAlert
local ButtonType = UIBlox.App.Button.Enum.ButtonType
local withStyle = UIBlox.Core.Style.withStyle
local MultiTextLocalizer = require(Parent.Locale.MultiTextLocalizer)
local ProductDetails = require(Parent_3.ProductDetails)
local v1 = Roact.Component:extend(script.Name)
v1.defaultProps = {anchorPoint = Vector2.new(0.5, 0.5), position = UDim2.new(0.5, 0, 0.5, 0)}

function v1.init(a1) -- Line: 46; upvalues: Roact (val)
    a1.contentRef = Roact.createRef()
    a1.state = {contentSize = Vector2.new(0, 0), footerSize = Vector2.new(0, 0)}

    function a1.changeContentSize(a1_2) -- Line: 53; upvalues: a1 (val)
        if a1.state.contentSize ~= a1_2.AbsoluteSize then
            a1:setState({contentSize = a1_2.AbsoluteSize})
        end
    end
end

function v1.render(a1) -- Line: 62; upvalues: Roact (val), MultiTextLocalizer (val)
    return Roact.createElement(
        MultiTextLocalizer,
        {
            keys = {
                InsufficientRobuxTitle = {key = "IAPExperience.InsufficientRobux.Title.InsufficientRobux"},
                YouNeed = {key = "IAPExperience.InsufficientRobux.Text.YouNeed"},
                RobuxStore = {key = "IAPExperience.InsufficientRobux.Action.RobuxStore"},
                ButtonCancel = {key = "IAPExperience.InsufficientRobux.Action.Cancel"},
            },
            render = function(a1_2) -- Line: 78; upvalues: a1 (val); types: a1_2: table
                return a1:renderAlert(a1_2)
            end,
        }
    )
end

function v1:renderAlert(a2)
    -- Line: 84
    -- upvalues: withStyle (val), Roact (val), InteractiveAlert (val), FitFrameVertical (val), ProductDetails (val)
    -- upvalues: normalizeFontFace (val), ButtonType (val)
    -- types: self: table, a2: table
    local props = self.props
    return withStyle(function(a1)
        -- Line: 87
        -- upvalues: props (val), a2 (val), Roact (upval), InteractiveAlert (upval), FitFrameVertical (upval)
        -- upvalues: self (val), ProductDetails (upval), normalizeFontFace (upval), ButtonType (upval)
        local Theme = a1.Theme
        local Font = a1.Font
        local v1 = Color3.new(math.round(Theme.TextEmphasis.Color.R * 255), math.round(Theme.TextEmphasis.Color.G * 255), (math.round(Theme.TextEmphasis.Color.B * 255)))
        local v2 = props.itemRobuxCost - props.balanceAmount
        local u46 = a2.YouNeed:gsub("{robux}", (string.format("<font color=\"rgb(%s)\">%s%s</font>", tostring(v1), utf8.char(57346), (tostring(v2)))))

        return Roact.createElement(
            InteractiveAlert,
            {
                screenSize = props.screenSize,
                position = props.position,
                anchorPoint = props.anchorPoint,
                title = a2.InsufficientRobuxTitle,
                middleContent = function()
                    -- Line: 111
                    -- upvalues: Roact (upval), FitFrameVertical (upval), self (upval), ProductDetails (upval)
                    -- upvalues: props (upval), Theme (val), normalizeFontFace (upval), a1 (val), u46 (val), Font (val)
                    local createElement = Roact.createElement
                    local v1 = FitFrameVertical
                    local v2 = {
                        BackgroundTransparency = 1,
                        width = UDim.new(1, 0),
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Center,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        contentPadding = UDim.new(0, 15),
                    }
                    v2[Roact.Ref] = self.contentRef
                    v2[Roact.Change.AbsoluteSize] = self.changeContentSize

                    return createElement(
                        v1,
                        v2,
                        {
                            ProductDetails = Roact.createElement(
                                ProductDetails,
                                {
                                    layoutOrder = 1,
                                    model = props.model,
                                    itemIcon = props.itemIcon,
                                    itemName = props.itemName,
                                    itemRobuxCost = props.itemRobuxCost,
                                }
                            ),
                            Underline = Roact.createElement(
                                "Frame",
                                {
                                    LayoutOrder = 2,
                                    BorderSizePixel = 0,
                                    BackgroundColor3 = Theme.Divider.Color,
                                    BackgroundTransparency = Theme.Divider.Transparency,
                                    Size = UDim2.new(1, 0, 0, 1),
                                }
                            ),
                            AdditionalBuyText = Roact.createElement(
                                "TextLabel",
                                {
                                    LayoutOrder = 3,
                                    BackgroundTransparency = 1,
                                    RichText = true,
                                    TextWrapped = true,
                                    Size = UDim2.new(0, self.state.contentSize.X, 0, 0),
                                    AutomaticSize = Enum.AutomaticSize.Y,
                                    FontFace = normalizeFontFace(a1.Tokens.Typography.BodyLarge.Font),
                                    Text = u46,
                                    TextSize = Font.BaseSize * Font.Body.RelativeSize,
                                    TextColor3 = Theme.TextDefault.Color,
                                    TextTransparency = Theme.TextDefault.Transparency,
                                }
                            ),
                        }
                    )
                end,
                buttonStackInfo = {
                    buttons = {
                        {
                            props = {
                                onActivated = props.cancelPurchaseActivated,
                                text = a2.ButtonCancel,
                                inputIcon = props.cancelControllerIcon,
                            },
                        },
                        {
                            buttonType = ButtonType.PrimarySystem,
                            props = {
                                onActivated = props.robuxStoreActivated,
                                text = a2.RobuxStore,
                                inputIcon = props.acceptControllerIcon,
                            },
                        },
                    },
                },
            }
        )
    end)
end

return v1