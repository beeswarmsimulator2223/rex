-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.RectangleButton
-- Decompile time: 2.78 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Modules = (game:GetService("CoreGui")).RobloxGui.Modules
local Theme = require(Modules.Settings.Theme)
local v1 = Roact.PureComponent:extend("RectangleButton")
v1.defaultProps = {visible = true}

function v1.init(a1) -- Line: 12
    a1.state = {isHovering = false}
end

function v1.render(a1) -- Line: 18; upvalues: Roact (val), Theme (val)
    local size = a1.props.size
    local position = a1.props.position
    local anchorPoint = a1.props.anchorPoint
    local layoutOrder = a1.props.layoutOrder
    local zIndex = a1.props.zIndex
    local onClick = a1.props.onClick
    local visible = a1.props.visible
    local v1 = a1.props[Roact.Children] or {}
    v1.Border = Roact.createElement(
        "UIStroke",
        {
            Color = Theme.color("DefaultButtonStroke"),
            Transparency = Theme.transparency("DefaultButtonStroke"),
            Thickness = Theme.DefaultStokeThickness,
        }
    )
    v1.UICorner = Roact.createElement(
        "UICorner",
        {CornerRadius = Theme.DefaultCornerRadius}
    )
    local createElement_3 = Roact.createElement
    local v2 = {
        BackgroundTransparency = 1,
        Image = "",
        Selectable = false,
        Size = size,
        Position = position,
        AnchorPoint = anchorPoint,
        LayoutOrder = layoutOrder,
        ZIndex = zIndex,
        Visible = visible,
    }

    v2[Roact.Event.InputBegan] = function() -- Line: 51; upvalues: a1 (val)
        a1:setState({isHovering = true})
    end

    v2[Roact.Event.InputEnded] = function() -- Line: 54; upvalues: a1 (val)
        a1:setState({isHovering = false})
    end

    v2[Roact.Event.Activated] = function() -- Line: 58; upvalues: onClick (val), a1 (val)
        if onClick then
            a1:setState({isHovering = false})
            onClick()
        end
    end

    return createElement_3(
        "ImageButton",
        v2,
        {
            ButtonBackgroundUIBlox = Roact.createElement(
                "ImageLabel",
                {
                    BackgroundColor3 = Theme.color(if not a1.state.isHovering then "DefaultButton" else "DefaultButtonHover"),
                    BackgroundTransparency = Theme.transparency(if not a1.state.isHovering then "DefaultButton" else "DefaultButtonHover"),
                    Position = UDim2.new(0, 0, 0, 0),
                    Size = UDim2.new(1, 0, 1, 0),
                    ZIndex = zIndex,
                },
                v1
            ),
        }
    )
end

return v1