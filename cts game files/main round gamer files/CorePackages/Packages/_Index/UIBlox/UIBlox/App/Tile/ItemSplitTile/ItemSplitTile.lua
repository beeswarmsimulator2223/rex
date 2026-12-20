-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Tile.ItemSplitTile.ItemSplitTile
-- Decompile time: 12.26 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Core = Parent_2.Core
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local normalizeFontFace = require(Parent_3.Foundation).Utility.normalizeFontFace
local withStyle = require(Core.Style.withStyle)
local Interactable = require(Core.Control.Interactable)
local ControlState = require(Core.Control.Enum.ControlState)
local LoadableImage = require(Parent_2.App.Loading.LoadableImage)
local Images = require(Parent.ImageSet.Images)
local ImageSetComponent = require(Core.ImageSet.ImageSetComponent)
local ItemSplitTileFooter = require(Parent_2.App.Tile.ItemSplitTile.ItemSplitTileFooter)
local u53 = UDim.new(0, 8)
local u57 = UDim.new(0, 8)
local u61 = UDim.new(0, 12)
local v1 = Roact.PureComponent:extend("ItemSplitTile")
v1.validateProps = t.strictInterface({
    itemName = t.optional(t.string),
    priceText = t.optional(t.string),
    isOwned = t.optional(t.boolean),
    hasBackground = t.optional(t.boolean),
    isHovered = t.optional(t.boolean),
    onActivated = t.optional(t.callback),
    thumbnail = t.optional(t.string),
})
v1.defaultProps = {itemName = "--", priceText = "--", hasBackground = true, isHovered = false}

function v1.init(a1) -- Line: 70; upvalues: ControlState (val)
    a1:setState({controlState = ControlState.Initialize})

    function a1.onStateChanged(a1_2, a2) -- Line: 75; upvalues: a1 (val)
        a1:setState({controlState = a2})
    end
end

function v1.renderImageFrame(a1, a2, a3, a4, a5)
    -- Line: 82
    -- upvalues: Roact (val), ImageSetComponent (val), u53 (val), LoadableImage (val)
    local v1
    local Theme = a5.Theme
    local v2 = a4 or not a3
    local v3 = typeof(a2) == "table"
    local createElement = Roact.createElement
    local v4 = {
        ClipsDescendants = true,
        BackgroundTransparency = 1,
        Position = UDim2.fromScale(0, if not a3 then 0 else 0.5),
    }
    v4.Size = UDim2.fromScale(1, if not a4 then 0.5 else 1)
    local v5 = {}

    if not v3 then
        v1 = Roact.createElement(
            LoadableImage,
            {
                BackgroundTransparency = 1,
                showFailedStateWhenLoadingFailed = true,
                useShimmerAnimationWhileLoading = true,
                BackgroundColor3 = Theme.PlaceHolder.Color,
                Image = a2,
                Position = UDim2.fromScale(0.5, if not a3 then 1 else 0),
                Size = UDim2.fromScale(1, if not a4 then 2 else 1),
                AnchorPoint = Vector2.new(0.5, if not a4 then 0.5 else 1),
                cornerRadius = if not v2 then nil else u53,
            }
        )
    else
        v1 = Roact.createElement(
            ImageSetComponent.Label,
            {
                BackgroundTransparency = 1,
                BackgroundColor3 = Theme.PlaceHolder.Color,
                Image = a2,
                Position = UDim2.fromScale(0, if not a3 then 0 else -1),
                Size = UDim2.fromScale(1, if not a4 then 2 else 1),
            },
            {
                UICorner = if not v2 then nil else Roact.createElement(
                    "UICorner",
                    {CornerRadius = u53}
                ),
            }
        )
    end

    v5.Image = v1

    return createElement("Frame", v4, v5)
end

function v1:renderTopContent(a2) -- Line: 121; upvalues: Images (val), Roact (val), ImageSetComponent (val)
    local hasBackground = self.props.hasBackground
    local isHovered = self.props.isHovered
    local v1 = not hasBackground
    local Theme = a2.Theme
    local v2 = Images[Theme.ItemBackgroundDefault.Image]
    local createElement = Roact.createElement
    local v3 = {
        BackgroundTransparency = 1,
        ZIndex = 2,
        Size = UDim2.new(1, 0, 1, 0),
        SizeConstraint = Enum.SizeConstraint.RelativeXX,
    }
    local v4 = {
        BackgroundImage = if not self.props.thumbnail then
            nil
        else
            Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                {
                    TopImageFrame = self:renderImageFrame(v2, false, v1, a2),
                    BottomImageFrame = if v1 then nil else self:renderImageFrame(v2, true, false, a2),
                }
            ),
    }
    v4.ItemImage = Roact.createElement(
        "Frame",
        {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
        {
            TopImageFrame = self:renderImageFrame(self.props.thumbnail, false, v1, a2),
            BottomImageFrame = if v1 then nil else self:renderImageFrame(self.props.thumbnail, true, false, a2),
        }
    )
    v4.HoverShadow = if not isHovered or hasBackground then
        nil
    else
        Roact.createElement(
            ImageSetComponent.Label,
            {
                ZIndex = 0,
                BackgroundTransparency = 1,
                Position = UDim2.new(0.5, 0, 0.5, 2),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Size = UDim2.new(1, 0, 1, 12),
                Image = Images["component_assets/dropshadow_24_6"],
                ImageColor3 = Theme.DropShadow.Color,
                ImageTransparency = Theme.DropShadow.Transparency,
                ScaleType = Enum.ScaleType.Slice,
                SliceCenter = Rect.new(18, 18, 18, 18),
            }
        )

    return createElement("Frame", v3, v4)
end

function v1:renderBottomContent(a2)
    -- Line: 171
    -- upvalues: ControlState (val), u61 (val), u57 (val), Roact (val), normalizeFontFace (val)
    -- upvalues: ItemSplitTileFooter (val)
    local itemName = self.props.itemName
    local hasBackground = self.props.hasBackground
    local Font = a2.Font
    local v1 = math.ceil(a2.Font.BaseSize * a2.Font.Header2.RelativeSize)
    local Theme = a2.Theme
    local controlState = self.state.controlState
    local v2 = if self.props.isHovered then
        if not hasBackground then u57 else u61
    else
        if controlState ~= ControlState.Pressed then
            u57
        else
            if not hasBackground then u57 else u61
    local v3 = v1 * 3 + u57.Offset + v2.Offset * 2
    local TextEmphasis = Theme.TextEmphasis
    local createElement = Roact.createElement
    local v4 = {BackgroundTransparency = 1, LayoutOrder = 2, Size = UDim2.new(1, 0, 0, v3)}
    local v5 = {
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = u57,
            }
        ),
    }
    v5.Padding = Roact.createElement(
        "UIPadding",
        {
            PaddingLeft = if not hasBackground then nil else v2,
            PaddingRight = if not hasBackground then nil else v2,
            PaddingTop = if not hasBackground then u57 else v2,
            PaddingBottom = if not hasBackground then u57 else v2,
        }
    )
    v5.TitleArea = if not itemName or not (0 < (string.len(itemName))) then
        nil
    else
        Roact.createElement(
            "TextLabel",
            {
                BackgroundTransparency = 1,
                TextWrapped = true,
                LayoutOrder = 1,
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Text = itemName,
                FontFace = normalizeFontFace(Font.Header2.Font),
                TextSize = v1,
                TextTransparency = TextEmphasis.Transparency,
                TextColor3 = TextEmphasis.Color,
                TextTruncate = Enum.TextTruncate.AtEnd,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top,
            },
            {
                UISizeConstraint = Roact.createElement(
                    "UISizeConstraint",
                    {MaxSize = Vector2.new((1 / 0), v1 * 2)}
                ),
            }
        )
    v5.Footer = Roact.createElement(
        ItemSplitTileFooter,
        {
            layoutOrder = 2,
            priceText = self.props.priceText,
            isOwned = self.props.isOwned,
        }
    )

    return createElement("Frame", v4, v5)
end

function v1:renderTileContent(a2) -- Line: 239; upvalues: Roact (val), u53 (val), Interactable (val)
    local hasBackground = self.props.hasBackground
    local onActivated = self.props.onActivated
    local Theme = a2.Theme

    return Roact.createElement(
        "Frame",
        {
            ClipsDescendants = true,
            ZIndex = 1,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = if not hasBackground then nil else Theme.BackgroundUIDefault.Color,
            BackgroundTransparency = if not hasBackground then 1 else Theme.BackgroundUIDefault.Transparency,
        },
        {
            UICorner = Roact.createElement(
                "UICorner",
                {CornerRadius = u53}
            ),
            Panel = Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                {
                    UIListLayout = Roact.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Vertical,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                        }
                    ),
                    TopContentPlaceholder = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            LayoutOrder = 1,
                            Size = UDim2.new(1, 0, 1, 0),
                            SizeConstraint = Enum.SizeConstraint.RelativeXX,
                        }
                    ),
                    BottomContent = self:renderBottomContent(a2),
                }
            ),
            TopContent = self:renderTopContent(a2),
            TileOverlay = Roact.createElement(
                Interactable,
                {
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundTransparency = 1,
                    onStateChanged = self.onStateChanged,
                    [Roact.Event.Activated] = onActivated,
                    ["ZIndex"] = 3,
                },
                {
                    UICorner = Roact.createElement(
                        "UICorner",
                        {CornerRadius = u53}
                    ),
                    BorderFrame = Roact.createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            Size = UDim2.new(1, -2, 1, -2),
                            Position = UDim2.fromOffset(1, 1),
                            SizeConstraint = if hasBackground then nil else Enum.SizeConstraint.RelativeXX,
                        },
                        {
                            UIStroke = Roact.createElement(
                                "UIStroke",
                                {
                                    Thickness = 1,
                                    Color = Theme.Divider.Color,
                                    Transparency = Theme.Divider.Transparency,
                                }
                            ),
                            UICorner = Roact.createElement(
                                "UICorner",
                                {CornerRadius = u53}
                            ),
                        }
                    ),
                }
            ),
        }
    )
end

function v1.render(a1) -- Line: 302; upvalues: withStyle (val), Roact (val), ImageSetComponent (val), Images (val)
    local hasBackground = a1.props.hasBackground
    local isHovered = a1.props.isHovered

    return withStyle(function(a1_2)
        -- Line: 306
        -- upvalues: Roact (upval), a1 (val), isHovered (val), hasBackground (val), ImageSetComponent (upval)
        -- upvalues: Images (upval)
        local Theme = a1_2.Theme
        local createElement = Roact.createElement
        local v1 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
        local v2 = {
            UISizeConstraint = Roact.createElement(
                "UISizeConstraint",
                {MinSize = Vector2.new(146, 233)}
            ),
            TileContent = a1:renderTileContent(a1_2),
        }
        v2.HoverShadow = if not isHovered or not hasBackground then
            nil
        else
            Roact.createElement(
                ImageSetComponent.Label,
                {
                    ZIndex = 0,
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0.5, 0, 0.5, 2),
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Size = UDim2.new(1, 10, 1, 12),
                    Image = Images["component_assets/dropshadow_24_6"],
                    ImageColor3 = Theme.DropShadow.Color,
                    ImageTransparency = Theme.DropShadow.Transparency,
                    ScaleType = Enum.ScaleType.Slice,
                    SliceCenter = Rect.new(18, 18, 18, 18),
                }
            )

        return createElement("Frame", v1, v2)
    end)
end

return v1