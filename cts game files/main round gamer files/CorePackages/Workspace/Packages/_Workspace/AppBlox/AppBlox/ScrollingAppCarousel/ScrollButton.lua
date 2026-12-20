-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.ScrollingAppCarousel.ScrollButton
-- Decompile time: 3.03 ms

local Parent = script:FindFirstAncestor("AppBlox").Parent
local Roact = require(Parent.Roact)
local UIBlox = require(Parent.UIBlox)
local t = require(Parent.t)
local withStyle = UIBlox.Core.Style.withStyle
local getIconSize = UIBlox.App.ImageSet.getIconSize
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local Interactable = UIBlox.Core.Control.Interactable
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local v1 = Roact.PureComponent:extend("ScrollButton")
v1.validateProps = t.strictInterface({icon = t.table, callback = t.callback})

function v1.render(a1)
    -- Line: 24
    -- upvalues: withStyle (val), Roact (val), Interactable (val), ImageSetLabel (val), getIconSize (val)
    -- upvalues: IconSize (val)
    return withStyle(function(a1_2)
        -- Line: 25
        -- upvalues: Roact (upval), Interactable (upval), a1 (val), ImageSetLabel (upval), getIconSize (upval)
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

        function v2.onStateChanged() -- Line: 34
        end

        return createElement(
            v1,
            v2,
            {
                Icon = Roact.createElement(
                    ImageSetLabel,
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