-- Script path: game:GetService("CorePackages").Packages._Index.VirtualizedList.VirtualizedList.Components.ScrollView.ScrollViewStickyHeader
-- Decompile time: 10.02 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local clearTimeout = LuauPolyfill.clearTimeout
local setTimeout = LuauPolyfill.setTimeout
local u11 = {}

function u11.new(...) -- Line: 29
    return nil
end

local u13 = {}

function u13.new(...) -- Line: 35
    return nil
end

local React = require(Parent.React)
local StyleSheet = require(Parent_2.StyleSheet.StyleSheet)
local u23 = nil
local v1 = React.Component:extend("ScrollViewStickyHeader")

function v1.init(a1, a2) -- Line: 106; upvalues: React (val)
    warn("ScrollViewStickyHeader not fully implemented")

    a1.props = a2
    a1.state = {
        measured = false,
        layoutY = 0,
        layoutHeight = 0,
        nextHeaderLayoutY = a1.props.nextHeaderLayoutY,
    }
    a1._translateY = nil
    a1._shouldRecreateTranslateY = true
    a1._haveReceivedInitialZeroTranslateY = true
    a1._debounceTimeout = 64

    function a1.setNextHeaderY(a1_2, a2) -- Line: 128; upvalues: a1 (val); types: a2: number
        a1._shouldRecreateTranslateY = true
        a1.setState({nextHeaderLayoutY = a2})
    end

    function a1._onLayout(a1_2, a2) -- Line: 133; upvalues: a1 (val), React (upval)
        local y = a2.nativeEvent.layout.y
        local height = a2.nativeEvent.layout.height

        if y ~= a1.state.layoutY
            or height ~= a1.state.layoutHeight
            or a1.state.measured ~= true then
            a1._shouldRecreateTranslateY = true
        end

        a1:setState({measured = true, layoutY = y, layoutHeight = height})
        a1.props:onLayout(a2)

        local v1 = React.Children.only(a1.props.children)

        if v1.props.onLayout then
            v1.props:onLayout(a2)
        end
    end

    function a1._setComponentRef(a1_2, a2) -- Line: 152; upvalues: a1 (val)
        a1._ref = a2
    end
end

function v1.componentWillUnmount(a1) -- Line: 157; upvalues: Boolean (val), clearTimeout (val)
    if a1._translateY ~= nil and a1._animatedValueListenerId ~= nil then
        a1._translateY:removeListener(a1._animatedValueListenerId)
    end

    if Boolean.toJSBoolean(a1._timer) then
        clearTimeout(a1._timer)
    end
end

function v1.UNSAFE_componentWillReceiveProps(a1, a2) -- Line: 166
    if a2.scrollViewHeight ~= a1.props.scrollViewHeight
        or a2.scrollAnimatedValue ~= a1.props.scrollAnimatedValue
        or a2.inverted ~= a1.props.inverted then
        a1._shouldRecreateTranslateY = true
    end
end

function v1:updateTranslateListener(a2, a3, a4)
    -- Line: 176
    -- upvalues: Boolean (val), u11 (val), clearTimeout (val), setTimeout (val)
    -- types: self: table, a3: boolean
    if self._translateY ~= nil and self._animatedValueListenerId ~= nil then
        self._translateY:removeListener(self._animatedValueListenerId)
    end

    self.translateY = if not Boolean.toJSBoolean(a4) then a2 else u11.new(a2, a4)
    self._shouldRecreateTranslateY = false

    if not a3 then
        return
    end

    if not self._animatedValueListener then
        function self._animatedValueListener(a1)
            -- Line: 207
            -- upvalues: self (val), Boolean (upval), clearTimeout (upval), setTimeout (upval)
            local value = a1.value

            if value == 0 and not self._haveReceivedInitialZeroTranslateY then
                self._haveReceivedInitialZeroTranslateY = true
                return
            end

            if Boolean.toJSBoolean(self._timer) then
                clearTimeout(self._timer)
            end

            self._timer = setTimeout(
                function() -- Line: 218; upvalues: value (val), self (upval)
                    if value ~= self.state.translateY then
                        self:setState({translateY = value})
                    end
                end,
                self._debounceTimeout
            )
        end
    end

    if self.state.translateY ~= 0 and self.state.translateY ~= nil then
        self._haveReceivedInitialZeroTranslateY = false
    end

    self._animatedValueListenerId = a2:addListener(self._animatedValueListener)
end

function v1.render(a1) -- Line: 231; upvalues: Boolean (val), u13 (val), React (val), u23 (ref)
    local _ref = a1._ref
        and a1._ref._internalInstanceHandle
            and a1._ref._internalInstanceHandle.stateNode
                and Boolean.toJSBoolean(a1._ref._internalInstanceHandle.stateNode.canonical)

    if a1._shouldRecreateTranslateY then
        local inverted = a1.props.inverted
        local scrollViewHeight = a1.props.scrollViewHeight
        local measured = a1.state.measured
        local layoutHeight = a1.state.layoutHeight
        local layoutY = a1.state.layoutY
        local nextHeaderLayoutY = a1.state.nextHeaderLayoutY
        local v1 = {-1, 0}
        local v2 = {0, 0}

        if measured then
            local v3

            if not inverted then
                table.insert(v1, layoutY)
                table.insert(v2, 0)

                v3 = (nextHeaderLayoutY or 0) - layoutHeight

                if not (layoutY <= v3) then
                    table.insert(v1, layoutY + 1)
                    table.insert(v2, 1)
                else
                    table.insert(v1, v3)
                    table.insert(v1, v3 + 1)
                    table.insert(v2, v3 - layoutY)
                    table.insert(v2, v3 - layoutY)
                end
            elseif scrollViewHeight ~= nil then
                v3 = layoutY + layoutHeight - scrollViewHeight

                if v3 > 0 then
                    table.insert(v1, v3)
                    table.insert(v2, 0)
                    table.insert(v1, v3 + 1)
                    table.insert(v2, 1)

                    local v4 = (nextHeaderLayoutY or 0) - layoutHeight - scrollViewHeight

                    if v3 < v4 then
                        table.insert(v1, v4)
                        table.insert(v1, v4 + 1)
                        table.insert(v2, v4 - v3)
                        table.insert(v2, v4 - v3)
                    end
                end
            end
        end

        a1:updateTranslateListener(
            a1.props.scrollAnimatedValue:interpolate({inputRange = v1, outputRange = v2}),
            _ref,
            if not a1.props.hiddenOnScroll then
                nil
            else
                u13.new(
                    (a1.props.scrollAnimatedValue:interpolate({
                        extrapolateLeft = "clamp",
                        inputRange = {layoutY, layoutY + 1},
                        outputRange = {0, 1},
                    })):interpolate({inputRange = {0, 1}, outputRange = {0, -1}}),
                    -a1.state.layoutHeight,
                    0
                )
        )
    end

    local v5 = React.Children.only(a1.props.children)

    return React.createElement(
        "AnimatedView",
        {
            collapsable = false,
            nativeID = a1.props.nativeID,
            onLayout = a1._onLayout,
            ref = a1._setComponentRef,
            style = {
                v5.props.style,
                u23.header,
                {transform = {{translateY = a1._translateY}}},
            },
            passthroughAnimatedPropExplicitValues = if not _ref or a1.state.translateY == nil then
                nil
            else
                {style = {transform = {{translateY = a1.state.translateY}}}},
        },
        React.cloneElement(
            v5,
            {style = u23.fill}
        )
    )
end

u23 = (StyleSheet.create({header = {zIndex = 10, position = "relative"}, fill = {flex = 1}}))

return v1