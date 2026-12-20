-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Bar.ThreeSectionBar
-- Decompile time: 8.57 ms

local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent.Parent
local t = require(Parent_2.t)
local Cryo = require(Parent_2.Cryo)
local Roact = require(Parent_2.Roact)
local FitFrame = require(Parent_2.FitFrame)
local bindingValidator = require(Parent.Utility.bindingValidator)
local v1 = Roact.PureComponent:extend("ThreeSectionBar")
v1.validateProps = t.strictInterface({
    BackgroundColor3 = t.optional(t.Color3),
    BackgroundTransparency = t.optional(t.union(t.number, bindingValidator(t.number))),
    barHeight = t.optional(t.number),
    contentPaddingLeft = t.optional(t.UDim),
    contentPaddingRight = t.optional(t.UDim),
    estimatedCenterWidth = t.optional(t.number),
    marginLeft = t.optional(t.number),
    marginRight = t.optional(t.number),
    onWidthChange = t.optional(t.callback),
    renderCenter = t.optional(t.callback),
    renderLeft = t.optional(t.callback),
    renderRight = t.optional(t.callback),
    automaticHeight = t.optional(t.boolean),
    sectionSpacing = t.optional(t.number),
})
v1.defaultProps = {
    barHeight = 32,
    BackgroundTransparency = 0,
    marginLeft = 0,
    marginRight = 0,
    estimatedCenterWidth = (1 / 0),
    automaticHeight = false,
    sectionSpacing = 8,
    contentPaddingLeft = UDim.new(0, 0),
    contentPaddingRight = UDim.new(0, 0),
    onWidthChange = function() -- Line: 46
        return nil
    end,
}

function v1.init(a1) -- Line: 55; upvalues: Roact (val)
    local v1, v2 = Roact.createBinding(0)
    a1.leftWidth = v1
    a1.updateLeftWidth = v2
    v1, v2 = Roact.createBinding(0)
    a1.rightWidth = v1
    a1.updateRightWidth = v2
    v1, v2 = Roact.createBinding(0)
    a1.fullWidth = v1
    a1.updateFullWidth = v2

    function a1.computeCenteredSize(a1_2) -- Line: 60; upvalues: a1 (val)
        local v1 = a1_2[1]
        local v2 = a1_2[2]
        local v3 = a1_2[3]
        local v4 = math.max(v1, v2)
        local magnitude = ((Vector2.new(v3 / 2, 0)) - (Vector2.new(v4, 0))).magnitude

        if a1.props.renderLeft and a1.props.renderRight then
            return UDim2.new(0, magnitude * 2, 1, 0)
        end

        return UDim2.new(1, -v4, 1, 0)
    end

    function a1.computeBumpedPosition(a1) -- Line: 78
        local v1 = a1[1]
        return UDim2.new(0, v1 + (a1[3] - v1 - a1[2]) / 2, 0.5, 0)
    end

    function a1.computeBumpedSize(a1) -- Line: 86
        return UDim2.new(1, -a1[1] - a1[2], 1, 0)
    end
end

function v1.didUpdate(a1) -- Line: 93
    if not a1.props.renderLeft then
        a1.updateLeftWidth(0)
    end

    if not a1.props.renderRight then
        a1.updateRightWidth(0)
    end
end

function v1.render(a1) -- Line: 104; upvalues: Roact (val), FitFrame (val), Cryo (val)
    local v1, v2, v3
    local v4 = Vector2.new(0.5, 0.5)
    local u29 = if a1.props.renderLeft then
        if not a1.props.renderLeft then
            UDim2.fromScale(0.5, 0.5)
        else
            if a1.props.renderRight then
                UDim2.fromScale(0.5, 0.5)
            else
                UDim2.fromScale(1, 0.5)
    else
        if not a1.props.renderRight then
            if not a1.props.renderLeft then
                UDim2.fromScale(0.5, 0.5)
            else
                if a1.props.renderRight then
                    UDim2.fromScale(0.5, 0.5)
                else
                    UDim2.fromScale(1, 0.5)
        else
            UDim2.fromScale(0, 0.5)
    local createElement = Roact.createElement
    local v5 = {
        Size = UDim2.new(1, 0, 0, a1.props.barHeight),
        BackgroundColor3 = a1.props.BackgroundColor3,
        BackgroundTransparency = a1.props.BackgroundTransparency,
        BorderSizePixel = 0,
    }
    v5.AutomaticSize = if not a1.props.automaticHeight then nil else Enum.AutomaticSize.Y

    v5[Roact.Change.AbsoluteSize] = function(a1_2) -- Line: 123; upvalues: a1 (val)
        a1.props.onWidthChange(a1_2.AbsoluteSize.X)
        a1.updateFullWidth(a1_2.AbsoluteSize.X)
    end

    local v6 = {}
    local renderLeft = a1.props.renderLeft

    if renderLeft then
        local createElement_2 = Roact.createElement
        local FitFrameHorizontal = FitFrame.FitFrameHorizontal
        v3 = {
            AnchorPoint = Vector2.new(0, 0),
            Position = UDim2.fromScale(0, 0),
            BackgroundTransparency = 1,
            minimumSize = UDim.new(0, 200),
            height = UDim.new(1, 0),
            FillDirection = Enum.FillDirection.Horizontal,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            contentPadding = a1.props.contentPaddingLeft,
            margin = {
                top = 0,
                bottom = 0,
                left = a1.props.marginLeft,
                right = a1.props.sectionSpacing,
            },
        }

        v3[Roact.Change.AbsoluteSize] = function(a1_2) -- Line: 144; upvalues: a1 (val)
            a1.updateLeftWidth(a1_2.AbsoluteSize.X)
        end

        v1 = {}
        local renderLeft_2 = a1.props.renderLeft
        local join = Cryo.Dictionary.join
        local props_2 = a1.props
        v2 = {}
        v2[Roact.Children] = {
            sizeConstraint = Roact.createElement(
                "UISizeConstraint",
                {
                    MaxSize = (Roact.joinBindings({a1.leftWidth, a1.rightWidth, a1.fullWidth})):map(function(a1_2)
                        -- Line: 153
                        -- upvalues: a1 (val)
                        local v1 = a1_2[1]
                        return Vector2.new(math.max(0, a1_2[3] - a1_2[2] - a1.props.marginLeft), (1 / 0))
                    end),
                }
            ),
        }
        v1.leftContent = renderLeft_2(join(props_2, v2))
        renderLeft = createElement_2(FitFrameHorizontal, v3, v1)
    end

    v6.leftFrame = renderLeft
    local renderCenter = a1.props.renderCenter

    if renderCenter then
        local createElement_4 = Roact.createElement
        v3 = {BackgroundTransparency = 1, AnchorPoint = v4}
        v3.Position = (Roact.joinBindings({a1.leftWidth, a1.rightWidth, a1.fullWidth})):map(function(a1_2)
            -- Line: 169
            -- upvalues: a1 (val), u29 (ref)
            if (math.abs((a1.computeCenteredSize(a1_2)).X.Offset))
                <= a1.props.estimatedCenterWidth then
                return a1.computeBumpedPosition(a1_2)
            end

            return u29
        end)
        v3.Size = (Roact.joinBindings({a1.leftWidth, a1.rightWidth, a1.fullWidth})):map(function(a1_2)
            -- Line: 178
            -- upvalues: a1 (val)
            local v1 = a1.computeCenteredSize(a1_2)

            if (math.abs(v1.X.Offset)) <= a1.props.estimatedCenterWidth then
                return a1.computeBumpedSize(a1_2)
            end

            return v1
        end)
        v1 = {}
        local createElement_5 = Roact.createElement
        local v7 = {}
        v2 = a1.props.renderLeft and UDim.new(0, 0)
            or UDim.new(0, a1.props.marginLeft)
        v7.PaddingLeft = v2
        v2 = a1.props.renderRight and UDim.new(0, 0)
            or UDim.new(0, a1.props.marginRight)
        v7.PaddingRight = v2
        v1.UIPadding = createElement_5("UIPadding", v7)
        v1["$layout"] = Roact.createElement(
            "UIListLayout",
            {
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
            }
        )
        v1.centerContent = a1.props.renderCenter(a1.props)
        renderCenter = createElement_4("Frame", v3, v1)
    end

    v6.centerFrame = renderCenter
    local renderRight = a1.props.renderRight

    if renderRight then
        local createElement_7 = Roact.createElement
        local FitFrameHorizontal_2 = FitFrame.FitFrameHorizontal
        v3 = {
            AnchorPoint = Vector2.new(1, 0),
            Position = UDim2.fromScale(1, 0),
            BackgroundTransparency = 1,
            minimumSize = UDim.new(0, 200),
            height = UDim.new(1, 0),
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            VerticalAlignment = Enum.VerticalAlignment.Center,
            contentPadding = a1.props.contentPaddingRight,
            margin = {
                top = 0,
                bottom = 0,
                left = a1.props.sectionSpacing,
                right = a1.props.marginRight,
            },
        }

        v3[Roact.Change.AbsoluteSize] = function(a1_2) -- Line: 216; upvalues: a1 (val)
            a1.updateRightWidth(a1_2.AbsoluteSize.X)
        end

        renderRight = createElement_7(
            FitFrameHorizontal_2,
            v3,
            {rightContent = a1.props.renderRight(a1.props)}
        )
    end

    v6.rightFrame = renderRight

    return (createElement("Frame", v5, v6))
end

return v1