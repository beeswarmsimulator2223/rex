-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.App.Container.HorizontalPageMargin
-- Decompile time: 2.22 ms

local Parent = script.Parent.Parent.Parent.Parent
local Cryo = require(Parent.Cryo)
local Roact = require(Parent.Roact)
local t = require(Parent.t)
local getPageMargin = require(script.Parent.getPageMargin)
local v1 = Roact.Component:extend("PageMargin")
v1.validateProps = t.interface({
    anchorPoint = t.optional(t.Vector2),
    position = t.optional(t.UDim2),
    backgroundColor3 = t.optional(t.Color3),
    backgroundTransparency = t.optional(t.number),
    layoutOrder = t.optional(t.number),
    size = t.optional(t.UDim2),
    useAutomaticSizing = t.optional(t.boolean),
    zIndex = t.optional(t.number),
})
v1.defaultProps = {
    backgroundTransparency = 0,
    layoutOrder = 0,
    useAutomaticSizing = false,
    anchorPoint = Vector2.new(0, 0),
    position = UDim2.new(),
    size = UDim2.fromScale(1, 1),
}

function v1.init(a1) -- Line: 41; upvalues: Roact (val), getPageMargin (val)
    a1.state = {}
    a1.ref = Roact.createRef()

    function a1.onResize(a1_2) -- Line: 44; upvalues: a1 (val), getPageMargin (upval)
        if a1.mounted then
            local X = a1_2.AbsoluteSize.X
            a1:setState(function(a1) -- Line: 47; upvalues: getPageMargin (upval), X (val)
                local v1 = getPageMargin(X)

                if a1.margin ~= v1 then
                    return {margin = v1}
                end

                return nil
            end)
        end
    end
end

function v1.render(a1) -- Line: 61; upvalues: Roact (val), Cryo (val)
    local createElement = Roact.createElement
    local v1 = {AnchorPoint = a1.props.anchorPoint}
    v1.AutomaticSize = a1.props.useAutomaticSizing and Enum.AutomaticSize.Y
        or Enum.AutomaticSize.None
    v1.BackgroundColor3 = a1.props.backgroundColor3
    v1.BackgroundTransparency = a1.props.backgroundTransparency
    v1.BorderSizePixel = 0
    v1.Position = a1.props.position
    v1.Size = a1.props.size
    v1[Roact.Change.AbsoluteSize] = a1.onResize
    v1[Roact.Ref] = a1.ref
    v1.LayoutOrder = a1.props.layoutOrder
    v1.ZIndex = a1.props.zIndex

    return createElement(
        "Frame",
        v1,
        Cryo.Dictionary.join(
            a1.props[Roact.Children],
            {
                padding = Roact.createElement(
                    "UIPadding",
                    {
                        PaddingLeft = UDim.new(0, a1.state.margin),
                        PaddingRight = UDim.new(0, a1.state.margin),
                    }
                ),
            }
        )
    )
end

function v1.didMount(a1) -- Line: 86
    a1.mounted = true

    if a1.ref.current then
        a1.onResize(a1.ref.current)
    end
end

function v1.willUnmount(a1) -- Line: 93
    a1.mounted = false
end

return v1