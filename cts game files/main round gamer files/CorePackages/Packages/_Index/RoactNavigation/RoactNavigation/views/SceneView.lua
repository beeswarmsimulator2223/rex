-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.views.SceneView
-- Decompile time: 1.05 ms

local Parent_3 = script.Parent
local Parent_2 = Parent_3.Parent.Parent
local React = require(Parent_2.React)
local NavigationContext = require(Parent_3.NavigationContext)
local v1 = React.PureComponent:extend("SceneView")

function v1.render(a1) -- Line: 11; upvalues: React (val), NavigationContext (val)
    local screenProps = a1.props.screenProps
    local component = a1.props.component
    local navigation = a1.props.navigation

    return React.createElement(
        NavigationContext.Provider,
        {value = navigation},
        {
            Scene = React.createElement(
                component,
                {screenProps = screenProps, navigation = navigation}
            ),
        }
    )
end

return v1