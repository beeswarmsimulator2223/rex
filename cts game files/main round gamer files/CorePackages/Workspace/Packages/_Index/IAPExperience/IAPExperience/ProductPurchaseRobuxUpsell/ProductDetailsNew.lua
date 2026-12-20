-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.ProductPurchaseRobuxUpsell.ProductDetailsNew
-- Decompile time: 8.89 ms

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
local FFlagPopularFillIconEnabled = require(Parent.Flags.FFlagPopularFillIconEnabled)
local GetFStringPopularFillIconLocation_2 = require(Parent.Flags.GetFStringPopularFillIconLocation)
local u52 = if not FFlagPopularFillIconEnabled then nil else Images[GetFStringPopularFillIconLocation_2()]
local u65 = if not FFlagPopularFillIconEnabled then
    UDim2.new(0, 0, 0, 0)
else
    UDim2.new(0, 16, 0, 16)
local v1 = Roact.Component:extend(script.Name)

function v1.init(a1) -- Line: 57; upvalues: Roact (val)
    a1.contentRef = Roact.createRef()
    a1.state = {contentSize = Vector2.new(0, 0)}

    function a1.changeContentSize(a1_2) -- Line: 62; upvalues: a1 (val)
        if a1.state.contentSize ~= a1_2.AbsoluteSize then
            a1:setState({contentSize = a1_2.AbsoluteSize})
        end
    end
end

local function getPopularityThreshold(a1, a2) -- Line: 91; types: a1: number, a2: number
    if a2 ~= 1 and a2 ~= 2 then
        return 0
    end

    if a1 <= 2 then
        return 0
    end

    if a1 <= 5 then
        return 1
    end

    if a1 <= 7 then
        if a2 == 1 then
            return 1
        end

        return 2
    end

    if a1 <= 9 then
        if a2 == 1 or a1 <= 8 then
            return 2
        end

        return 3
    end

    if a1 <= 20 then
        if a2 == 1 then
            return 2
        end

        return 4
    end

    if a1 <= 50 then
        if a2 == 1 then
            return 3
        end

        return 5
    end

    if a1 <= 100 then
        if a2 == 1 then
            return 4
        end

        return 7
    end

    if a2 == 1 then
        return 7
    end

    return 12
end

local function createItemBadge(a1, a2)
    -- Line: 115
    -- upvalues: FFlagPopularFillIconEnabled (val), Roact (val), ImageSetLabel (val), u65 (val), u52 (val)
    local v1 = nil

    if FFlagPopularFillIconEnabled and a2.isPopularItem then
        v1 = Roact.createElement(
            ImageSetLabel,
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                Size = u65,
                Image = u52,
                ImageColor3 = Color3.fromRGB(0, 0, 0),
            }
        )
    end

    local v2 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 1),
            }
        ),
        TextLabel = Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                TextSize = 12,
                LayoutOrder = 2,
                Text = a2.badgeText,
                Size = UDim2.new(0, 34, 0, 12),
                AutomaticSize = Enum.AutomaticSize.X,
                TextColor3 = Color3.fromRGB(25, 27, 29),
                Font = Enum.Font.BuilderSansBold,
                TextYAlignment = Enum.TextYAlignment.Center,
                TextXAlignment = Enum.TextXAlignment.Left,
            }
        ),
        UIPadding = Roact.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, 4),
                PaddingRight = UDim.new(0, 8),
                PaddingTop = UDim.new(0, 2),
                PaddingBottom = UDim.new(0, 2),
            }
        ),
        UICorner = Roact.createElement(
            "UICorner",
            {CornerRadius = UDim.new(1, 8)}
        ),
        UIStroke = Roact.createElement(
            "UIStroke",
            {Thickness = 1, Color = Color3.fromRGB(206, 183, 115)}
        ),
    }

    if v1 then
        v2.PopularIcon = v1
    end

    return Roact.createElement(
        "Frame",
        {
            BackgroundTransparency = 0,
            LayoutOrder = 3,
            Size = UDim2.new(0, 44, 0, 20),
            BackgroundColor3 = Color3.fromRGB(239, 215, 109),
            AutomaticSize = Enum.AutomaticSize.XY,
            AnchorPoint = Vector2.new(0, 1),
        },
        v2
    )
end

local function createItemIconComponent(a1, a2, a3, a4, a5)
    -- Line: 177
    -- upvalues: Roact (val), ImageSetLabel (val), u40 (val), FitFrameVertical (val)
    local v1 = {}
    local createElement = Roact.createElement
    local v2 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(0, a2, 0, a3),
        ScaleType = Enum.ScaleType.Stretch,
        Image = a1,
    }
    v2.ImageTransparency = not (a1 ~= u40) and a4.UIDefault.Transparency or 0
    local Color = not (a1 ~= u40) and a4.UIDefault.Color or Color3.new(1, 1, 1)
    v2.ImageColor3 = Color
    v1.ItemImage = createElement(ImageSetLabel, v2)

    return Roact.createElement(
        FitFrameVertical,
        {
            BackgroundTransparency = 1,
            LayoutOrder = 1,
            width = UDim.new(1, 0),
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Top,
        },
        v1
    )
end

local function createItemDetailsComponent(a1, a2, a3, a4)
    -- Line: 198
    -- upvalues: Roact (val), FitTextLabel (val), FitFrameVertical (val), ImageSetLabel (val), u39 (val)
    -- upvalues: getPopularityThreshold (val), createItemBadge (val)
    -- types: a1: table, a2: number
    local v1 = {
        ItemName = Roact.createElement(
            FitTextLabel,
            {
                LayoutOrder = 1,
                BackgroundTransparency = 1,
                TextWrapped = true,
                width = FitTextLabel.Width.FitToText,
                maximumWidth = a2 * 0.55,
                Font = a4.Header2.Font,
                Text = a1.itemName,
                TextSize = a4.BaseSize * a4.Header2.RelativeSize,
                TextColor3 = a3.TextEmphasis.Color,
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
                        Size = UDim2.new(0, 24, 0, 24),
                        ScaleType = Enum.ScaleType.Stretch,
                        Image = u39,
                        ImageColor3 = a3.IconEmphasis.Color,
                        ImageTransparency = a3.IconEmphasis.Transparency,
                    }
                ),
                ItemCost = Roact.createElement(
                    FitTextLabel,
                    {
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        TextWrapped = true,
                        width = FitTextLabel.Width.FitToText,
                        maximumWidth = a2,
                        Font = a4.Header2.Font,
                        Text = tostring(a1.itemRobuxCost),
                        TextSize = a4.BaseSize * a4.Header2.RelativeSize,
                        TextColor3 = a3.TextEmphasis.Color,
                    }
                ),
            }
        ),
    }

    if a1.userVariant
        and a1.catalogSize
        and a1.salesRank
        and a1.salesRank <= (getPopularityThreshold(a1.catalogSize, a1.userVariant)) then
        v1.ItemBadge = createItemBadge(a4, a1)
    end

    return Roact.createElement(
        FitFrameVertical,
        {
            LayoutOrder = 2,
            BackgroundTransparency = 1,
            width = UDim.new(0.45, 0),
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            contentPadding = UDim.new(0, 5),
        },
        v1
    )
end

function v1.render(a1)
    -- Line: 262
    -- upvalues: withStyle (val), Constants (val), IconSize (val), getEnableCondenseRobuxUpsell (val), Roact (val)
    -- upvalues: ModelViewport (val), u40 (val), createItemIconComponent (val), createItemDetailsComponent (val)
    -- upvalues: FitFrameVertical (val)
    local props = a1.props
    return withStyle(function(a1_2)
        -- Line: 265
        -- upvalues: Constants (upval), props (val), IconSize (upval), getEnableCondenseRobuxUpsell (upval)
        -- upvalues: Roact (upval), ModelViewport (upval), u40 (upval), createItemIconComponent (upval)
        -- upvalues: createItemDetailsComponent (upval), a1 (val), FitFrameVertical (upval)
        local v1
        local Theme = a1_2.Theme
        local Font = a1_2.Font
        local NORMAL_ICON_SIZE = Constants.NORMAL_ICON_SIZE

        if props.model == nil and props.itemIcon == nil then
            NORMAL_ICON_SIZE = IconSize.Large
        end

        local v2 = getEnableCondenseRobuxUpsell() and props.itemIconWidth or NORMAL_ICON_SIZE
        local v3 = getEnableCondenseRobuxUpsell() and props.itemIconHeight or NORMAL_ICON_SIZE

        if props.model == nil then
            local itemIcon = props.itemIcon or u40
            v1 = createItemIconComponent(itemIcon, v2, v3, Theme, props)
        else
            v1 = Roact.createElement(
                ModelViewport,
                {
                    model = props.model,
                    Position = UDim2.fromOffset(5, 5),
                    Size = UDim2.fromOffset(v2, v3),
                }
            )
        end

        local v4 = createItemDetailsComponent(props, a1.state.contentSize.X, Theme, Font)
        local createElement_2 = Roact.createElement
        local v5 = FitFrameVertical
        local v6 = {
            LayoutOrder = props.layoutOrder,
            BackgroundTransparency = 1,
            width = UDim.new(1, 0),
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Center,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            contentPadding = UDim.new(0, 6),
        }
        v6[Roact.Ref] = a1.contentRef
        v6[Roact.Change.AbsoluteSize] = a1.changeContentSize

        return createElement_2(
            v5,
            v6,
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
                    {ItemIcon = v1}
                ),
                ItemDetailsFrame = v4,
            }
        )
    end)
end

return v1