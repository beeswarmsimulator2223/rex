-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.navigators.createNavigator
-- Decompile time: 4.26 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Object = LuauPolyfill.Object
local Array = LuauPolyfill.Array
local invariant = require(Parent_2.utils.invariant)
local NavigationFocusEvents = require(Parent_2.views.NavigationFocusEvents)

return function(a1, a2, a3)
    -- Line: 12
    -- upvalues: React (val), invariant (val), Array (val), Object (val), NavigationFocusEvents (val)
    local v1 = React.Component:extend("Navigator")
    v1.router = a2
    v1.navigationOptions = a3.navigationOptions

    function v1.init(a1) -- Line: 20
        a1.state = {
            descriptors = {},
            transitioningDescriptors = {},
            screenProps = a1.props.screenProps,
        }
    end

    function v1.getDerivedStateFromProps(a1, a2_2)
        -- Line: 32
        -- upvalues: invariant (upval), Array (upval), a2 (val), Object (upval)
        local descriptors = a2_2.descriptors
        local transitioningDescriptors = a2_2.transitioningDescriptors
        local navigation = a1.navigation
        local screenProps = a1.screenProps

        invariant(navigation ~= nil, "The navigation prop is missing for this navigator. In react-navigation v3 and v4 you must set up your app container directly. More info: https://reactnavigation.org/docs/en/app-containers.html")

        local routes = navigation.state.routes
        invariant(type(routes) == "table", "No \"routes\" found in navigation state. Did you try to pass the navigation prop of a React component to a Navigator child? See https://reactnavigation.org/docs/en/custom-navigators.html#navigator-navigation-prop")

        local v1 = Array.reduce(
            routes,
            function(a1, a2_3)
                -- Line: 55
                -- upvalues: descriptors (val), screenProps (val), a2_2 (val), a2 (upval), navigation (val)
                if descriptors
                    and descriptors[a2_3.key]
                    and a2_3 == descriptors[a2_3.key].state
                    and screenProps == a2_2.screenProps then
                    a1[a2_3.key] = descriptors[a2_3.key]
                    return a1
                end

                local v1 = navigation.getChildNavigation(a2_3.key)
                local v2 = a2.getScreenOptions(v1, screenProps)
                a1[a2_3.key] = {
                    key = a2_3.key,
                    getComponent = function() -- Line: 65; upvalues: a2 (upval), a2_3 (val)
                        return a2.getComponentForRouteName(a2_3.routeName)
                    end,
                    options = v2,
                    state = a2_3,
                    navigation = v1,
                }

                return a1
            end,
            {}
        )
        local v2 = {}

        if navigation.state.isTransitioning then
            v2 = Object.assign(
                {},
                transitioningDescriptors,
                descriptors,
                Array.reduce(
                    routes,
                    function(a1, a2) -- Line: 92; upvalues: Object (upval)
                        a1[a2.key] = Object.None
                        return a1
                    end,
                    {}
                )
            )
        end

        return {descriptors = v1, transitioningDescriptors = v2, screenProps = screenProps}
    end

    function v1.render(a1_2)
        -- Line: 111
        -- upvalues: React (upval), NavigationFocusEvents (upval), a1 (val), Object (upval), a3 (val)
        local navigation = a1_2.props.navigation
        local screenProps = a1_2.state.screenProps
        local descriptors = a1_2.state.descriptors
        local transitioningDescriptors = a1_2.state.transitioningDescriptors

        return React.createElement(
            React.Fragment,
            {},
            {
                Events = React.createElement(
                    NavigationFocusEvents,
                    {
                        navigation = navigation,
                        onEvent = function(a1, a2, a3) -- Line: 121; upvalues: descriptors (val), transitioningDescriptors (val)
                            if descriptors[a1] then
                                descriptors[a1].navigation.emit(a2, a3)
                                return
                            end

                            if transitioningDescriptors[a1] then
                                transitioningDescriptors[a1].navigation.emit(a2, a3)
                            end
                        end,
                    }
                ),
                View = React.createElement(
                    a1,
                    Object.assign(
                        table.clone(a1_2.props),
                        {
                            screenProps = screenProps,
                            navigation = navigation,
                            navigationConfig = a3,
                            descriptors = descriptors,
                        }
                    )
                ),
            }
        )
    end

    return v1
end