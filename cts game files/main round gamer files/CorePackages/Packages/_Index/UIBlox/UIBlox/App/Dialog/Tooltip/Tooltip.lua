-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Dialog.Tooltip.Tooltip
-- Decompile time: 4.19 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local Roact = require(Parent_2.Roact)
local t = require(Parent_2.t)
local withStyle = require(Parent.Core.Style.withStyle)
local TooltipContainer = require(Parent_3.TooltipContainer)
local TooltipOrientation = require(Parent_3.Enum.TooltipOrientation)
local v1 = Roact.PureComponent:extend("Tooltip")
v1.validateProps = t.strictInterface({
    triggerPosition = t.Vector2,
    triggerSize = t.Vector2,
    bodyText = t.string,
    headerText = t.optional(t.string),
    backgroundColor = t.optional(t.Color3),
    backgroundTransparency = t.optional(t.number),
    onDismiss = t.optional(t.callback),
    onClose = t.optional(t.callback),
    screenSize = t.optional(t.Vector2),
    position = t.optional(t.UDim2),
    orientation = t.optional(TooltipOrientation.isEnumValue),
    triggerOnHover = t.optional(t.boolean),
    forceClickTriggerPoint = t.optional(t.boolean),
    isDirectChild = t.optional(t.boolean),
    minContentWidth = t.optional(t.number),
})
v1.defaultProps = {
    triggerOnHover = false,
    forceClickTriggerPoint = false,
    isDirectChild = false,
    screenSize = Vector2.new(10000, 10000),
    orientation = TooltipOrientation.Bottom,
}

function v1.init(a1) -- Line: 67
    function a1.onDismissDefault() -- Line: 68; upvalues: a1 (val)
        if not a1.props.forceClickTriggerPoint and not a1.props.triggerOnHover then
            if a1.props.onDismiss then
                a1.props.onDismiss()
            end
        end
    end
end

function v1.render(a1) -- Line: 78; upvalues: withStyle (val), Roact (val), TooltipContainer (val)
    local forceClickTriggerPoint = a1.props.forceClickTriggerPoint

    if not forceClickTriggerPoint then
        forceClickTriggerPoint = a1.props.triggerOnHover
    end

    local isDirectChild = a1.props.isDirectChild

    return withStyle(function(a1_2)
        -- Line: 81
        -- upvalues: a1 (val), Roact (upval), isDirectChild (val), forceClickTriggerPoint (val)
        -- upvalues: TooltipContainer (upval)
        local v1, v2
        local Theme = a1_2.Theme
        local v3 = {}
        local v4 = not a1.props.forceClickTriggerPoint

        if v4 then
            local createElement = Roact.createElement
            v1 = {
                ZIndex = 0,
                AutoButtonColor = false,
                BackgroundColor3 = Theme.Overlay.Color,
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
            }
            v2 = isDirectChild
                and UDim2.fromOffset(-a1.props.triggerPosition.X, -a1.props.triggerPosition.Y)
                or UDim2.fromOffset(0, 0)
            v1.Position = v2
            v1.Size = UDim2.fromOffset(a1.props.screenSize.X, a1.props.screenSize.Y)
            v1.Text = ""
            v1[Roact.Event.Activated] = a1.onDismissDefault
            v1[Roact.Event.TouchSwipe] = a1.onDismissDefault
            v1[Roact.Event.MouseWheelForward] = a1.onDismissDefault
            v1[Roact.Event.MouseWheelBackward] = a1.onDismissDefault
            v4 = createElement("TextButton", v1)
        end

        v3.Background = v4
        v4 = forceClickTriggerPoint

        if v4 then
            local createElement_2 = Roact.createElement
            v1 = {
                Text = "",
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Selectable = false,
                Size = UDim2.fromOffset(a1.props.triggerSize.X, a1.props.triggerSize.Y),
            }
            v2 = isDirectChild and UDim2.fromOffset(0, 0)
                or UDim2.fromOffset(a1.props.triggerPosition.X, a1.props.triggerPosition.Y)
            v1.Position = v2
            v1[Roact.Event.Activated] = a1.props.onDismiss
            v4 = createElement_2("TextButton", v1)
        end

        v3.TriggerPointMask = v4
        v3.TooltipContainer = Roact.createElement(
            TooltipContainer,
            {
                triggerPosition = a1.props.triggerPosition,
                triggerSize = a1.props.triggerSize,
                bodyText = a1.props.bodyText,
                headerText = a1.props.headerText,
                screenSize = a1.props.screenSize,
                position = a1.props.position,
                orientation = a1.props.orientation,
                isDirectChild = isDirectChild,
            }
        )

        return isDirectChild
            and Roact.createElement(
                "Frame",
                {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1)},
                v3
            )
            or Roact.createFragment(v3)
    end)
end

return v1