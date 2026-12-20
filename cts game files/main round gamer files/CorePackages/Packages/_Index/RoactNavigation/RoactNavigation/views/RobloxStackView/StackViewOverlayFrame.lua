-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.views.RobloxStackView.StackViewOverlayFrame
-- Decompile time: 2.64 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local lerp = require(Parent_2.utils.lerp)
local v1 = React.Component:extend("StackViewOverlayFrame")

function v1.init(a1) -- Line: 10; upvalues: React (val)
    a1._signalDisconnect = nil
    a1._ref = React.createRef()
end

function v1.render(a1) -- Line: 16; upvalues: lerp (val), React (val)
    local navigationOptions = a1.props.navigationOptions
    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundColor3 = navigationOptions.overlayColor3,
            BackgroundTransparency = lerp(1, navigationOptions.overlayTransparency, a1.props.initialTransitionValue),
            ref = a1._ref,
        }
    )
end

function v1.didUpdate(a1, a2) -- Line: 31
    local transitionChangedSignal = a1.props.transitionChangedSignal

    if transitionChangedSignal ~= a2.transitionChangedSignal then
        if a1._signalDisconnect then
            a1._signalDisconnect()
        end

        a1._signalDisconnect = transitionChangedSignal(function(...) -- Line: 39; upvalues: a1 (val)
            a1:_transitionChanged(...)
        end)
    end
end

function v1.didMount(a1) -- Line: 45
    a1._isMounted = true
    a1._signalDisconnect = a1.props.transitionChangedSignal(function(...) -- Line: 47; upvalues: a1 (val)
        a1:_transitionChanged(...)
    end)
end

function v1.willUnmount(a1) -- Line: 52
    a1._isMounted = false

    if a1._signalDisconnect then
        a1._signalDisconnect()

        a1._signalDisconnect = nil
    end
end

function v1:_transitionChanged(a2) -- Line: 60; upvalues: lerp (val)
    if not self._isMounted then
        return
    end

    if self._ref.current then
        local v1 = lerp(1, self.props.navigationOptions.overlayTransparency, a2)
        self._ref.current.BackgroundTransparency = v1
    end
end

return v1