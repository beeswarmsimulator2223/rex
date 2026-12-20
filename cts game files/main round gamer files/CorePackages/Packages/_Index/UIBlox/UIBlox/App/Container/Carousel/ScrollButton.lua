-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Container.Carousel.ScrollButton
-- Decompile time: 2.23 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Parent_3 = Parent_2.Parent
local Roact = require(Parent_3.Roact)
local t = require(Parent_3.t)
local withStyle = require(Parent_2.Core.Style.withStyle)
local Core = Parent_2.Core
local getIconSize = require(Parent.ImageSet.getIconSize)
local IconSize = require(Parent.ImageSet.Enum.IconSize)
local Interactable = require(Core.Control.Interactable)
local ImageSetComponent = require(Core.ImageSet.ImageSetComponent)
local v1 = Roact.PureComponent:extend("ScrollButton")
v1.validateProps = t.strictInterface({icon = t.table, callback = t.callback})

function v1.render(a1)
    -- Line: 28
    -- upvalues: withStyle (val), Roact (val), Interactable (val), ImageSetComponent (val), getIconSize (val)
    -- upvalues: IconSize (val)
    return withStyle(function(a1_2)
        -- Line: 29
        -- upvalues: Roact (upval), Interactable (upval), a1 (val), ImageSetComponent (upval), getIconSize (upval)
        -- upvalues: IconSize (upval)
        local createElement = Roact.createElement
        local v1 = Interactable
        local v2 = {
            AutoButtonColor = false,
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = a1_2.Theme.BackgroundUIContrast.Color,
            BackgroundTransparency = a1_2.Theme.BackgroundUIContrast.Transparency,
            BorderSizePixel = 0,
        }
        v2[Roact.Event.Activated] = a1.props.callback

        function v2.onStateChanged() -- Line: 38
        end

        return createElement(
            v1,
            v2,
            {
                Icon = Roact.createElement(
                    ImageSetComponent.Label,
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromOffset(getIconSize(IconSize.Medium), getIconSize(IconSize.Medium)),
                        Position = UDim2.fromScale(0.5, 0.5),
                        AnchorPoint = Vector2.new(0.5, 0.5),
                        Image = a1.props.icon,
                        ImageColor3 = a1_2.Theme.IconEmphasis.Color,
                        ImageTransparency = a1_2.Theme.IconEmphasis.Transparency,
                    }
                ),
            }
        )
    end)
end

return v1