-- Script path: game:GetService("CorePackages").Packages._Index.RoactFitComponents.RoactFitComponents.FitFrameOnAxis
-- Decompile time: 7.51 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Cryo = require(Parent.Cryo)
local Roact = require(Parent.Roact)
local isRoact17 = require(Parent_2.isRoact17)
local Rect = require(Parent_2.Rect)
local u15 = {Horizontal = {}, Vertical = {}, Both = {}}
local u23 = Roact.PureComponent:extend("FitFrameOnAxis")
u23.defaultProps = {
    axis = u15.Vertical,
    minimumSize = UDim2.new(UDim.new(0, 0), UDim.new(0, 0)),
    margin = Rect.square(0),
    FillDirection = Enum.FillDirection.Vertical,
    HorizontalAlignment = Enum.HorizontalAlignment.Left,
    ImageSet = {},
    VerticalAlignment = Enum.VerticalAlignment.Top,
    contentPadding = UDim.new(0, 0),
}

function u23.init(a1) -- Line: 31; upvalues: Roact (val), isRoact17 (val)
    a1.layoutRef = Roact.createRef()

    if not isRoact17() then
        local v1 = a1.props[Roact.Ref] or Roact.createRef()
        a1.frameRef = v1
    else
        local forwardedRef = a1.props.forwardedRef or Roact.createRef()
        a1.frameRef = forwardedRef
    end

    function a1.onResize() -- Line: 39; upvalues: a1 (val)
        local current = a1.layoutRef.current
        local current_2 = a1.frameRef.current

        if current_2 and current then
            current_2.Size = a1:__getSize(current)
        end
    end
end

function u23.render(a1) -- Line: 50; upvalues: Roact (val), Cryo (val)
    assert(a1.props.Size == nil, "Size is not a valid property of FitFrameOnAxis. Did you mean `minimumSize`?")

    local v1 = a1.props[Roact.Children] or {}
    local v2 = a1:__getFilteredProps()
    local v3 = if not a1.props.onActivated then "ImageLabel" else "ImageButton"
    local join = Cryo.Dictionary.join
    local v4 = {}
    local createElement = Roact.createElement
    local v5 = {
        FillDirection = a1.props.FillDirection,
        HorizontalAlignment = a1.props.HorizontalAlignment,
        Padding = a1.props.contentPadding,
        SortOrder = Enum.SortOrder.LayoutOrder,
        VerticalAlignment = a1.props.VerticalAlignment,
    }
    v5[Roact.Change.AbsoluteContentSize] = a1.onResize
    v5[Roact.Ref] = a1.layoutRef
    v4["$layout"] = createElement("UIListLayout", v5)
    v4["$margin"] = Roact.createElement(
        "UIPadding",
        {
            PaddingLeft = UDim.new(0, a1.props.margin.left),
            PaddingRight = UDim.new(0, a1.props.margin.right),
            PaddingTop = UDim.new(0, a1.props.margin.top),
            PaddingBottom = UDim.new(0, a1.props.margin.bottom),
        }
    )
    v1 = join(v1, v4)

    if a1.props.textProps then
        return Roact.createElement(
            v3,
            v2,
            {
                TextLabel = Roact.createElement(
                    "TextLabel",
                    Cryo.Dictionary.join(
                        a1.props.textProps,
                        {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
                    )
                ),
                ChildFrame = Roact.createElement(
                    "Frame",
                    {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)},
                    v1
                ),
            }
        )
    end

    return Roact.createElement(v3, v2, v1)
end

function u23.didMount(a1) -- Line: 93
    a1.onResize()
end

function u23.didUpdate(a1) -- Line: 97
    a1.onResize()
end

function u23:__getFilteredProps() -- Line: 101; upvalues: Cryo (val), Roact (val), u23 (val)
    local join = Cryo.Dictionary.join
    local ImageSet = self.props.ImageSet
    local v1 = {}
    v1[Roact.Ref] = self.frameRef
    v1[Roact.Event.Activated] = self.props.onActivated
    local v2 = join(ImageSet, v1)

    for k, v in pairs(u23.defaultProps) do
        v2[k] = Cryo.None
    end

    v2.textProps = Cryo.None
    local join_2 = Cryo.Dictionary.join
    local props_2 = self.props
    local v3 = {onActivated = Cryo.None, forwardedRef = Cryo.None}
    v3[Roact.Children] = Cryo.None

    return join_2(props_2, v2, v3)
end

function u23:__getSize(a2) -- Line: 124; upvalues: u15 (val)
    if self.props.axis == u15.Both then
        return self:__getBothAxisSize(a2)
    end

    local v1 = self:__getAxisUDim(a2.AbsoluteContentSize)
    local v2 = self:__getOtherUDim()

    if self.props.axis == u15.Vertical then
        return UDim2.new(v2, v1)
    end

    if self.props.axis == u15.Horizontal then
        return UDim2.new(v1, v2)
    end
end

function u23:__getBothAxisSize(a2) -- Line: 141
    local minimumSize = self.props.minimumSize
    local AbsoluteContentSize = a2.AbsoluteContentSize

    return UDim2.new(UDim.new(minimumSize.X.Scale, AbsoluteContentSize.X + self:__getHorizontalMargin()), (UDim.new(minimumSize.Y.Scale, AbsoluteContentSize.Y + self:__getVerticalMargin())))
end

function u23:__getAxisUDim(a2) -- Line: 151; upvalues: u15 (val)
    local minimumSize = self.props.minimumSize
    local Y = nil
    local v1 = nil

    if self.props.axis == u15.Vertical then
        Y = minimumSize.Y
        v1 = a2.Y + self:__getVerticalMargin()
    elseif self.props.axis == u15.Horizontal then
        Y = minimumSize.X
        v1 = a2.X + self:__getHorizontalMargin()
    end

    return UDim.new(Y.Scale, (math.max(v1, Y.Offset)))
end

function u23:__getVerticalMargin() -- Line: 169
    return self.props.margin.top + self.props.margin.bottom
end

function u23:__getHorizontalMargin() -- Line: 173
    return self.props.margin.left + self.props.margin.right
end

function u23:__getOtherUDim() -- Line: 177; upvalues: u15 (val)
    local minimumSize = self.props.minimumSize

    if self.props.axis == u15.Vertical then
        return minimumSize.X
    end

    if self.props.axis == u15.Horizontal then
        return minimumSize.Y
    end
end

local v1 = if not isRoact17() then
    u23
else
    Roact.forwardRef(function(a1, a2) -- Line: 191; upvalues: Roact (val), u23 (val), Cryo (val)
        return Roact.createElement(
            u23,
            Cryo.Dictionary.join(
                a1,
                {forwardedRef = a2}
            )
        )
    end)
v1.Axis = u15

return v1