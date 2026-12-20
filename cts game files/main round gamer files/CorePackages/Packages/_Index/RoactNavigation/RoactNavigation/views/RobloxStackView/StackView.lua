-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.views.RobloxStackView.StackView
-- Decompile time: 4.72 ms

local Parent_2 = script.Parent
local Parent_3 = Parent_2.Parent.Parent
local Parent = Parent_3.Parent
local Object = (require(Parent.LuauPolyfill)).Object
local React = require(Parent.React)
local StackActions = require(Parent_3.routers.StackActions)
local StackViewLayout = require(Parent_2.StackViewLayout)
local Transitioner = require(Parent_2.Transitioner)
local StackViewTransitionConfigs = require(Parent_2.StackViewTransitionConfigs)
local u28 = {mode = (require(Parent_2.StackPresentationStyle)).Default}
local v1 = React.Component:extend("StackView")

function v1.init(a1) -- Line: 20
    function a1._doRender(...) -- Line: 21; upvalues: a1 (val)
        return a1:_render(...)
    end

    function a1._doConfigureTransition(...) -- Line: 25; upvalues: a1 (val)
        return a1:_configureTransition(...)
    end

    function a1._doOnTransitionStart(...) -- Line: 29; upvalues: a1 (val)
        return a1:_onTransitionStart(...)
    end

    function a1._doOnTransitionEnd(...) -- Line: 33; upvalues: a1 (val)
        return a1:_onTransitionEnd(...)
    end

    function a1._doOnTransitionStep(...) -- Line: 37; upvalues: a1 (val)
        return a1:_onTransitionStep(...)
    end
end

function v1.render(a1) -- Line: 42; upvalues: React (val), Transitioner (val)
    return React.createElement(
        Transitioner,
        {
            render = a1._doRender,
            configureTransition = a1._doConfigureTransition,
            screenProps = a1.props.screenProps,
            navigation = a1.props.navigation,
            descriptors = a1.props.descriptors,
            onTransitionStart = a1._doOnTransitionStart,
            onTransitionEnd = a1._doOnTransitionEnd,
            onTransitionStep = a1._doOnTransitionStep,
        }
    )
end

function v1.didMount(a1) -- Line: 61; upvalues: StackActions (val)
    local navigation = a1.props.navigation

    if navigation.state.isTransitioning then
        navigation.dispatch(
            StackActions.completeTransition({key = navigation.state.key})
        )
    end
end

function v1:_render(a2, a3) -- Line: 70; upvalues: Object (val), u28 (val), React (val), StackViewLayout (val)
    return React.createElement(
        StackViewLayout,
        Object.assign(
            Object.assign(table.clone(u28), self.props.navigationConfig),
            {
                screenProps = self.props.screenProps,
                descriptors = self.props.descriptors,
                transitionProps = a2,
                lastTransitionProps = a3,
            }
        )
    )
end

function v1:_configureTransition(a2, a3) -- Line: 86; upvalues: StackViewTransitionConfigs (val)
    return StackViewTransitionConfigs.getTransitionConfig(self.props.navigationConfig.transitionConfig, a2, a3, self.props.navigationConfig.mode).transitionSpec
end

function v1:_onTransitionStart(a2, a3) -- Line: 95
    local onTransitionStart = self.props.onTransitionStart
        or self.props.navigationConfig.onTransitionStart

    if onTransitionStart and a2.index ~= a3.index then
        onTransitionStart(a2.navigation, a3.navigation)
    end
end

function v1:_onTransitionEnd(a2, a3) -- Line: 106; upvalues: StackActions (val)
    local navigationConfig = self.props.navigationConfig
    local navigation = self.props.navigation
    local onTransitionEnd = self.props.onTransitionEnd or navigationConfig.onTransitionEnd
    local key = a2.scene.route.key
    local v1 = navigation.state.routes[navigation.state.index].key == key

    if a2.navigation.state.isTransitioning and v1 then
        navigation.dispatch(
            StackActions.completeTransition({key = navigation.state.key, toChildKey = key})
        )
    end

    if onTransitionEnd and a2.index ~= a3.index then
        onTransitionEnd(a2.navigation, a3.navigation)
    end
end

function v1:_onTransitionStep(a2, a3, a4) -- Line: 128
    local onTransitionStep = self.props.onTransitionStep
        or self.props.navigationConfig.onTransitionStep

    if onTransitionStep and a2.index ~= a3.index then
        onTransitionStep(a2.navigation, a3.navigation, a4)
    end
end

return v1