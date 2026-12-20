-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.views.RobloxStackView.StackViewLayout
-- Decompile time: 10.06 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent.Parent
local Object = require(Parent_2.LuauPolyfill).Object
local React = require(Parent_2.React)
local StackPresentationStyle = require(Parent_3.StackPresentationStyle)
local StackViewTransitionConfigs = require(Parent_3.StackViewTransitionConfigs)
local StackViewOverlayFrame = require(Parent_3.StackViewOverlayFrame)
local StackViewCard = require(Parent_3.StackViewCard)
local SceneView = require(Parent.SceneView)
local u27 = {
    absorbInput = true,
    absorbInputSelectable = true,
    overlayEnabled = false,
    overlayTransparency = 0.7,
    transparent = false,
}
u27.overlayColor3 = Color3.new(0, 0, 0)

function u27.renderOverlay(a1, a2, a3) -- Line: 22; upvalues: React (val), StackViewOverlayFrame (val)
    return React.createElement(
        StackViewOverlayFrame,
        {navigationOptions = a1, initialTransitionValue = a2, transitionChangedSignal = a3}
    )
end

local function calculateTransitionValue(a1, a2) -- Line: 34
    return (math.max(math.min(1 + a2 - a1, 1), 0))
end

local v1 = React.Component:extend("StackViewLayout")

function v1.init(a1) -- Line: 40
    a1:setState({})

    local index = a1.props.transitionProps.navigation.state.index
    a1._isMounted = false
    a1._positionLastValue = index

    function a1._renderScene(a1_2) -- Line: 47; upvalues: a1 (val)
        return a1:_renderInnerScene(a1_2)
    end

    function a1._subscribeToOverlayUpdates(a1_2) -- Line: 51; upvalues: a1 (val)
        local position = a1.props.transitionProps.position
        local index = a1.props.transitionProps.scene.index

        return position:onStep(function(a1) -- Line: 55; upvalues: a1_2 (val), index (val)
            a1_2((math.max(math.min(1 + a1 - index, 1), 0)))
        end)
    end
end

function v1:_renderCard(a2, a3) -- Line: 61; upvalues: Object (val), React (val), StackViewCard (val)
    local transitionProps = self.props.transitionProps
    local lastTransitionProps = self.props.lastTransitionProps
    local transitionConfig = self.state.transitionConfig
    local cardColor3 = a3.cardColor3
    local overlayEnabled = a3.overlayEnabled
    local transparent = a3.transparent
    local index = transitionProps.scene.index

    if lastTransitionProps then
        index = lastTransitionProps.scene.index
    end

    local v1 = {}
    local screenInterpolator = transitionConfig.screenInterpolator

    if screenInterpolator then
        v1 = screenInterpolator(
            Object.assign(
                table.clone(transitionProps),
                {initialPositionValue = index, scene = a2}
            )
        )
    end

    local createElement = React.createElement
    local assign_2 = Object.assign
    local v2 = table.clone(transitionProps)
    local v3 = {
        key = "card_" .. tostring(a2.key),
        scene = a2,
        renderScene = self._renderScene,
    }
    v3.cardColor3 = if overlayEnabled then nil else if not transparent then cardColor3 else nil

    return createElement(StackViewCard, assign_2(v2, v1, v3))
end

function v1:_renderInnerScene(a2) -- Line: 96; upvalues: React (val), SceneView (val)
    return React.createElement(
        SceneView,
        {
            screenProps = self.props.screenProps,
            navigation = a2.descriptor.navigation,
            component = a2.descriptor.getComponent(),
        }
    )
end

function v1.render(a1) -- Line: 109; upvalues: Object (val), u27 (val), React (val)
    local Fragment, absorbInput, absorbInputSelectable, createElement_4, createElement_5, createElement_6, key,
        overlayEnabled, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12
    local v13 = {}
    local v14 = nil
    local v15 = nil

    for i, j in a1.props.transitionProps.scenes, v14, v15 do
        v1 = false

        if j.index < a1.state.topMostOpaqueSceneIndex then
            v1 = not j.isActive
        end

        v2 = if not j.descriptor.options then
            table.clone(u27)
        else
            Object.assign(table.clone(u27), j.descriptor.options)
        overlayEnabled = v2.overlayEnabled
        absorbInput = v2.absorbInput
        absorbInputSelectable = v2.absorbInputSelectable
        v3 = nil

        if overlayEnabled then
            v3 = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    ClipsDescendants = true,
                    BorderSizePixel = 0,
                    ZIndex = 1,
                    Size = UDim2.new(1, 0, 1, 0),
                },
                {
                    Overlay = v2.renderOverlay(v2, math.max(math.min(1 + v16._positionLastValue - j.index, 1), 0), v16._subscribeToOverlayUpdates),
                }
            )
        end

        v4 = nil

        if not v1 and absorbInput then
            v4 = React.createElement(
                "TextButton",
                {
                    Active = true,
                    AutoButtonColor = false,
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Text = " ",
                    Selectable = absorbInputSelectable,
                    Size = UDim2.new(1, 0, 1, 0),
                    ZIndex = 2 * j.index - 1,
                }
            )
        end

        createElement_4 = React.createElement
        Fragment = React.Fragment
        v6 = {AbsorbInput = v4}
        v7 = tostring(j.index)
        createElement_5 = React.createElement
        v8 = {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ClipsDescendants = false,
            Size = UDim2.new(1, 0, 1, 0),
            ZIndex = 2 * j.index,
            Visible = not v1,
        }
        v9 = {StationaryContent = v3}
        createElement_6 = React.createElement
        v10 = {
            BackgroundTransparency = 1,
            ClipsDescendants = false,
            BorderSizePixel = 0,
            ZIndex = 2,
            Size = UDim2.new(1, 0, 1, 0),
        }
        v11 = {}
        v12 = "card_" .. j.key
        v11[v12] = (v16:_renderCard(j, v2))
        v9.DynamicContent = createElement_6("Frame", v10, v11)
        v6[v7] = (createElement_5("Frame", v8, v9))
        v5 = createElement_4(
            Fragment,
            {},
            v6
        )
        key = j.key
        v13[tostring(key)] = v5
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            ClipsDescendants = false,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
        },
        v13
    )
end

function v1.getDerivedStateFromProps(a1, a2)
    -- Line: 204
    -- upvalues: StackPresentationStyle (val), Object (val), u27 (val), StackViewTransitionConfigs (val)
    local transparent, v1, v2, v3
    local transitionProps = a1.transitionProps
    local scenes = transitionProps.scenes
    local isTransitioning = transitionProps.navigation.state.isTransitioning
    local v4 = #scenes
    local v5 = true

    if a1.mode ~= StackPresentationStyle.Modal then
        v5 = a1.mode == StackPresentationStyle.Overlay
    end

    local v6 = 0

    for i = v4, 1, -1 do
        v2 = scenes[i]
        v3 = if not v2.descriptor.options then
            table.clone(u27)
        else
            Object.assign(table.clone(u27), v2.descriptor.options)
        transparent = v3.transparent or v5 and v3.overlayEnabled

        if not transparent then
            if isTransitioning and i == v4 then
                continue
            end

            v6 = i
            break
        end
    end

    return {
        topMostOpaqueSceneIndex = v6,
        transitionConfig = StackViewTransitionConfigs.getTransitionConfig(v1.transitionConfig, v1.transitionProps, v1.lastTransitionProps, v1.mode),
    }
end

function v1.didMount(a1) -- Line: 243
    a1._isMounted = true
    a1._positionDisconnector = a1.props.transitionProps.position:onStep(function(...) -- Line: 246; upvalues: a1 (val)
        a1:_onPositionStep(...)
    end)
end

function v1.willUnmount(a1) -- Line: 251
    a1._isMounted = false

    if a1._positionDisconnector then
        a1._positionDisconnector()

        a1._positionDisconnector = nil
    end
end

function v1.didUpdate(a1, a2) -- Line: 260
    local position = a1.props.transitionProps.position

    if position ~= a2.transitionProps.position then
        a1._positionDisconnector()

        a1._positionDisconnector = position:onStep(function(...) -- Line: 265; upvalues: a1 (val)
            a1:_onPositionStep(...)
        end)
    end
end

function v1:_onPositionStep(a2) -- Line: 271
    if self._isMounted then
        self._positionLastValue = a2
    end
end

return v1