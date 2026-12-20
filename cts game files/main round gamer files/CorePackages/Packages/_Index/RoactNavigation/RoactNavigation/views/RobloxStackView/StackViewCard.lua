-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.views.RobloxStackView.StackViewCard
-- Decompile time: 2.91 ms

local Parent = script.Parent.Parent.Parent
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local invariant = require(Parent.utils.invariant)
local v1 = React.Component:extend("StackViewCard")

function v1.init(a1) -- Line: 29; upvalues: React (val)
    local index = a1.props.navigation.state.index
    a1._isMounted = false
    a1._positionLastValue = index
    a1._ref = React.createRef()
end

function v1.render(a1) -- Line: 38; upvalues: invariant (val), React (val)
    local forceHidden = a1.props.forceHidden
    local cardColor3 = a1.props.cardColor3
    local initialPosition = a1.props.initialPosition
    local renderScene = a1.props.renderScene
    local scene = a1.props.scene

    invariant(type(renderScene) == "function", "renderScene must be a function")

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            ClipsDescendants = false,
            Position = initialPosition,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = cardColor3,
            BackgroundTransparency = if cardColor3 ~= nil then nil else 1,
            Visible = not forceHidden,
            ref = a1._ref,
        },
        {Content = renderScene(scene)}
    )
end

function v1.didMount(a1) -- Line: 61
    a1._isMounted = true
    a1._positionDisconnector = a1.props.position:onStep(function(...) -- Line: 65; upvalues: a1 (val)
        a1:_onPositionStep(...)
    end)
end

function v1.willUnmount(a1) -- Line: 70
    a1._isMounted = false

    if a1._positionDisconnector then
        a1._positionDisconnector()

        a1._positionDisconnector = nil
    end
end

function v1.didUpdate(a1, a2) -- Line: 79
    local position = a1.props.position
    local positionStep = a1.props.positionStep

    if position ~= a2.position then
        a1._positionDisconnector()

        a1._positionDisconnector = position:onStep(function(...) -- Line: 85; upvalues: a1 (val)
            a1:_onPositionStep(...)
        end)
    end

    if positionStep ~= a2.positionStep then
        a1:_onPositionStep(a1._positionLastValue)
    end
end

function v1:_onPositionStep(a2) -- Line: 97
    if not self._isMounted then
        return
    end

    local positionStep = self.props.positionStep

    if positionStep then
        positionStep(self._ref, a2)
    end

    self._positionLastValue = a2
end

return v1