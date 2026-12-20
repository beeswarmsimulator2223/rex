-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.views.SwitchView.SwitchView
-- Decompile time: 0.99 ms

local Parent = script.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local SceneView = require(script.Parent.Parent.SceneView)

return function(a1) -- Line: 8; upvalues: React (val), SceneView (val)
    local state = a1.navigation.state
    local v1 = a1.descriptors[state.routes[state.index].key]

    return React.createElement(
        SceneView,
        {
            component = v1.getComponent(),
            navigation = v1.navigation,
            screenProps = a1.screenProps,
        }
    )
end