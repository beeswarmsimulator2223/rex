-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchaseRobuxUpsell.ProductDetails
-- Decompile time: 4.74 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local RoactFitComponents = require(Parent_2.RoactFitComponents)
local FitFrameVertical = RoactFitComponents.FitFrameVertical
local FitTextLabel = RoactFitComponents.FitTextLabel
local UIBlox = require(Parent_2.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local IconSize = UIBlox.App.Constant.IconSize
local withStyle = UIBlox.Core.Style.withStyle
local ModelViewport = require(Parent.Generic.ModelViewport)
local Constants = require(Parent.Generic.Constants)
local getEnableCondenseRobuxUpsell = require(Parent.Flags.getEnableCondenseRobuxUpsell)
local u39 = Images["icons/common/robux"]
local u40 = Images["icons/status/imageunavailable"]
local v1 = Roact.Component:extend(script.Name)

function v1.init(a1) -- Line: 39; upvalues: Roact (val)
    a1.contentRef = Roact.createRef()
    a1.state = {contentSize = Vector2.new(0, 0)}

    function a1.changeContentSize(a1_2) -- Line: 45; upvalues: a1 (val)
        if a1.state.contentSize ~= a1_2.AbsoluteSize then
            a1:setState({contentSize = a1_2.AbsoluteSize})
        end
    end
end

function v1.render(a1)
    -- Line: 54
    -- upvalues: withStyle (val), Constants (val), IconSize (val), getEnableCondenseRobuxUpsell (val), Roact (val)
    -- upvalues: ImageSetLabel (val), u40 (val), ModelViewport (val), FitFrameVertical (val), FitTextLabel (val)
    -- upvalues: u39 (val)
    local props = a1.props
    return withStyle(function(a1_2)
        -- Line: 57
        -- upvalues: props (val), Constants (upval), IconSize (upval), getEnableCondenseRobuxUpsell (upval)
        -- upvalues: Roact (upval), ImageSetLabel (upval), u40 (upval), ModelViewport (upval), FitFrameVertical (upval)
        -- upvalues: a1 (val), FitTextLabel (upval), u39 (upval)
        local Theme = a1_2.Theme
        local Font = a1_2.Font
        local NORMAL_ICON_SIZE = not (props.itemIcon == nil) and Constants.NORMAL_ICON_SIZE
            or IconSize.Large

        if props.model ~= nil then
            NORMAL_ICON_SIZE = Constants.NORMAL_ICON_SIZE
        end

        local v1 = NORMAL_ICON_SIZE
        local v2 = NORMAL_ICON_SIZE

        if getEnableCondenseRobuxUpsell() then
            v1 = not (props.itemIconWidth ~= nil) and NORMAL_ICON_SIZE or props.itemIconWidth
            v2 = not (props.itemIconHeight ~= nil) and NORMAL_ICON_SIZE or props.itemIconHeight
        end

        local v3 = if not props.itemIcon then
            Roact.createElement(
                ImageSetLabel,
                {
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 5, 0, 5),
                    Size = UDim2.new(0, v1, 0, v2),
                    ScaleType = Enum.ScaleType.Stretch,
                    Image = u40,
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
                    Size = UDim2.new(0, v1, 0, v2),
                    ScaleType = Enum.ScaleType.Stretch,
                    Image = props.itemIcon,
                }
            )

        if props.model ~= nil then
            v3 = Roact.createElement(
                ModelViewport,
                {
                    model = props.model,
                    Position = UDim2.fromOffset(5, 5),
                    Size = UDim2.fromOffset(v1, v2),
                }
            )
        end

        local createElement_4 = Roact.createElement
        local v4 = FitFrameVertical
        local v5 = {
            LayoutOrder = props.layoutOrder,
            BackgroundTransparency = 1,
            width = UDim.new(1, 0),
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            contentPadding = UDim.new(0, 6),
        }
        v5[Roact.Ref] = a1.contentRef
        v5[Roact.Change.AbsoluteSize] = a1.changeContentSize

        return createElement_4(
            v4,
            v5,
            {
                ItemIconFrame = Roact.createElement(
                    FitFrameVertical,
                    {
                        LayoutOrder = 1,
                        BackgroundTransparency = 1,
                        width = UDim.new(0.45, 0),
                        HorizontalAlignment = Enum.HorizontalAlignment.Right,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        margin = {top = 0, bottom = 0, left = 0, right = 20},
                    },
                    {ItemIcon = v3}
                ),
                ItemDetailsFrame = Roact.createElement(
                    FitFrameVertical,
                    {
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        width = UDim.new(0.55, 0),
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        contentPadding = UDim.new(0, 5),
                    },
                    {
                        ItemName = Roact.createElement(
                            FitTextLabel,
                            {
                                LayoutOrder = 1,
                                BackgroundTransparency = 1,
                                TextWrapped = true,
                                width = FitTextLabel.Width.FitToText,
                                maximumWidth = a1.state.contentSize.X * 0.55,
                                Font = Font.Header2.Font,
                                Text = props.itemName,
                                TextSize = Font.BaseSize * Font.Header2.RelativeSize,
                                TextColor3 = Theme.TextEmphasis.Color,
                                TextXAlignment = Enum.TextXAlignment.Left,
                            }
                        ),
                        ItemCostFrame = Roact.createElement(
                            FitFrameVertical,
                            {
                                LayoutOrder = 2,
                                BackgroundTransparency = 1,
                                width = UDim.new(0.5, 0),
                                FillDirection = Enum.FillDirection.Horizontal,
                                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                VerticalAlignment = Enum.VerticalAlignment.Top,
                                contentPadding = UDim.new(0, 2),
                            },
                            {
                                RobuxIcon = Roact.createElement(
                                    ImageSetLabel,
                                    {
                                        LayoutOrder = 1,
                                        BackgroundTransparency = 1,
                                        Position = UDim2.new(0, 5, 0, 5),
                                        Size = UDim2.new(0, 24, 0, 24),
                                        ScaleType = Enum.ScaleType.Stretch,
                                        Image = u39,
                                        ImageColor3 = Theme.IconEmphasis.Color,
                                        ImageTransparency = Theme.IconEmphasis.Transparency,
                                    }
                                ),
                                ItemCost = Roact.createElement(
                                    FitTextLabel,
                                    {
                                        LayoutOrder = 2,
                                        BackgroundTransparency = 1,
                                        TextWrapped = true,
                                        width = FitTextLabel.Width.FitToText,
                                        maximumWidth = a1.state.contentSize.X,
                                        Font = Font.Header2.Font,
                                        Text = tostring(props.itemRobuxCost),
                                        TextSize = Font.BaseSize * Font.Header2.RelativeSize,
                                        TextColor3 = Theme.TextEmphasis.Color,
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
        )
    end)
end

return v1