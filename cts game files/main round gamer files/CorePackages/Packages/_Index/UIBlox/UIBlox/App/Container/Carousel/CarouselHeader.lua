-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Container.Carousel.CarouselHeader
-- Decompile time: 5.30 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local withStyle = require(Parent_2.Core.Style.withStyle)
local GetTextSize = require(Parent_2.Core.Text.GetTextSize)
local GetFontFromFontStyle = require(Parent_2.Core.Text.GetFontFromFontStyle)
local IconSize = require(Parent.ImageSet.Enum.IconSize)
local getIconSize = require(Parent.ImageSet.getIconSize)
local Images = require(Parent.ImageSet.Images)
local Core = Parent_2.Core
local Interactable = require(Core.Control.Interactable)
local GenericTextLabel = require(Core.Text.GenericTextLabel.GenericTextLabel)
local ImageSetComponent = require(Core.ImageSet.ImageSetComponent)
local u54 = Images["icons/navigation/pushRight_small"]
local v1 = Roact.PureComponent:extend("CarouselHeader")
v1.validateProps = t.strictInterface({
    headerText = t.optional(t.string),
    onSeeAll = t.optional(t.callback),
    carouselMargin = t.optional(t.number),
    layoutOrder = t.optional(t.number),
})
v1.defaultProps = {headerText = "", carouselMargin = 0}

function v1.render(a1)
    -- Line: 49
    -- upvalues: withStyle (val), GetFontFromFontStyle (val), GetTextSize (val), getIconSize (val), IconSize (val)
    -- upvalues: Roact (val), Interactable (val), GenericTextLabel (val), ImageSetComponent (val), u54 (val)
    local headerText = a1.props.headerText
    local onSeeAll = a1.props.onSeeAll
    local layoutOrder = a1.props.layoutOrder
    local carouselMargin = a1.props.carouselMargin

    return withStyle(function(a1)
        -- Line: 56
        -- upvalues: GetFontFromFontStyle (upval), GetTextSize (upval), headerText (val), getIconSize (upval)
        -- upvalues: IconSize (upval), Roact (upval), layoutOrder (val), Interactable (upval), carouselMargin (val)
        -- upvalues: onSeeAll (val), GenericTextLabel (upval), ImageSetComponent (upval), u54 (upval)
        local Header1 = a1.Font.Header1
        local v1 = Header1.RelativeSize * a1.Font.BaseSize
        local v2 = GetFontFromFontStyle(Header1)
        local v3 = GetTextSize(headerText, v1, v2, Vector2.new(10000, 10000))
        local v4 = UDim2.fromOffset(v3.X + 4 + getIconSize(IconSize.Small), v3.Y)
        local createElement = Roact.createElement
        local v5 = {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, v3.Y),
            LayoutOrder = layoutOrder,
        }
        local v6 = {}
        local createElement_2 = Roact.createElement
        local v7 = {
            Position = UDim2.fromOffset(carouselMargin, 0),
            Size = v4,
            AutoButtonColor = false,
            BackgroundTransparency = 1,
            [Roact.Event.Activated] = onSeeAll,
            ["onStateChanged"] = function() -- Line: 78
            end,
        }
        local v8 = {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 4),
                }
            ),
        }
        v8.HeaderText = Roact.createElement(
            GenericTextLabel,
            {
                LayoutOrder = 1,
                Text = headerText,
                TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Center,
                fontStyle = Header1,
                colorStyle = a1.Theme.TextEmphasis,
            }
        )
        local v9 = onSeeAll
            and Roact.createElement(
                ImageSetComponent.Label,
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Size = UDim2.fromOffset(getIconSize(IconSize.Small), getIconSize(IconSize.Small)),
                    Image = u54,
                    ImageColor3 = a1.Theme.TextEmphasis.Color,
                    ImageTransparency = a1.Theme.TextEmphasis.Transparency,
                }
            )
            or nil
        v8.SeeAllArrow = v9
        v6.CarouselHeaderButton = createElement_2(Interactable, v7, v8)

        return createElement("Frame", v5, v6)
    end)
end

return v1