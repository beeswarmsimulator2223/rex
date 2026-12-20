-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.views.withNavigationFocus
-- Decompile time: 2.60 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local Object = (require(Parent_2.LuauPolyfill)).Object
local React = require(Parent_2.React)
local Events = require(Parent.Events)
local withNavigation = require(Parent_3.withNavigation)

local function isComponent(a1) -- Line: 12
    local v1 = type(a1)
    local v2 = true

    if v1 ~= "function" then
        v2 = v1 == "table"
    end

    return v2
end

return function(a1) -- Line: 17; upvalues: React (val), Events (val), Object (val), withNavigation (val)
    local v1 = type(a1)
    local v2 = true

    if v1 ~= "function" then
        v2 = v1 == "table"
    end

    assert(v2, "withNavigationFocus must be called with a Roact component (stateful or functional)")

    local v3 = React.Component:extend("NavigationFocusComponent")

    function v3.init(a1) -- Line: 21
        a1.state = {isFocused = a1.props.navigation.isFocused()}
    end

    function v3.didMount(a1) -- Line: 27; upvalues: Events (upval)
        local navigation = a1.props.navigation
        a1.subscriptions = {
            navigation.addListener(
                Events.WillFocus,
                function() -- Line: 31; upvalues: a1 (val)
                    a1:setState({isFocused = true})
                end
            ),
            (navigation.addListener(
                Events.WillBlur,
                function() -- Line: 37; upvalues: a1 (val)
                    a1:setState({isFocused = false})
                end
            )),
        }
    end

    function v3.willUnmount(a1) -- Line: 46
        for i, j in a1.subscriptions do
            j.remove()
        end
    end

    function v3.render(a1_2) -- Line: 52; upvalues: React (upval), a1 (val), Object (upval)
        return React.createElement(
            a1,
            Object.assign(
                table.clone(a1_2.props),
                {isFocused = a1_2.state.isFocused}
            )
        )
    end

    return withNavigation(
        v3,
        {forwardRef = false}
    )
end