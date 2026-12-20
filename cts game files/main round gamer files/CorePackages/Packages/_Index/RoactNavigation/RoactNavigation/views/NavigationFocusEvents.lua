-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.views.NavigationFocusEvents
-- Decompile time: 12.67 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Array = require(Parent.LuauPolyfill).Array
local React = require(Parent.React)
local Events = require(Parent_2.Events)
local v1 = React.Component:extend("NavigationEventManager")

function v1.didMount(a1) -- Line: 13; upvalues: Events (val)
    local navigation = a1.props.navigation
    a1._actionSubscription = navigation.addListener(
        Events.Action,
        function(...) -- Line: 16; upvalues: a1 (val)
            return a1:_handleAction(...)
        end
    )
    a1._willFocusSubscription = navigation.addListener(
        Events.WillFocus,
        function(...) -- Line: 20; upvalues: a1 (val)
            return a1:_handleWillFocus(...)
        end
    )
    a1._willBlurSubscription = navigation.addListener(
        Events.WillBlur,
        function(...) -- Line: 24; upvalues: a1 (val)
            return a1:_handleWillBlur(...)
        end
    )
    a1._didFocusSubscription = navigation.addListener(
        Events.DidFocus,
        function(...) -- Line: 28; upvalues: a1 (val)
            return a1:_handleDidFocus(...)
        end
    )
    a1._didBlurSubscription = navigation.addListener(
        Events.DidBlur,
        function(...) -- Line: 32; upvalues: a1 (val)
            return a1:_handleDidBlur(...)
        end
    )
    a1._refocusSubscription = navigation.addListener(
        Events.Refocus,
        function(...) -- Line: 36; upvalues: a1 (val)
            return a1:_handleRefocus(...)
        end
    )
end

function v1.willUnmount(a1) -- Line: 41
    if a1._actionSubscription then
        a1._actionSubscription.remove()
    end

    if a1._willFocusSubscription then
        a1._willFocusSubscription.remove()
    end

    if a1._willBlurSubscription then
        a1._willBlurSubscription.remove()
    end

    if a1._didFocusSubscription then
        a1._didFocusSubscription.remove()
    end

    if a1._didBlurSubscription then
        a1._didBlurSubscription.remove()
    end

    if a1._refocusSubscription then
        a1._refocusSubscription.remove()
    end
end

function v1:_handleAction(a2) -- Line: 62; upvalues: Events (val)
    local state = a2.state
    local lastState = a2.lastState
    local action = a2.action
    local type_2 = a2.type
    local context = a2.context
    local navigation = self.props.navigation
    local onEvent = self.props.onEvent

    if not navigation.isFocused() then
        return
    end

    local v1 = nil

    if lastState and lastState.routes then
        v1 = lastState.routes[lastState.index]
    end

    local v2 = state.routes[state.index]
    local v3 = {
        context = ("%s:%s_%s"):format(v2.key, tostring(action.type), context or "Root"),
        state = v2,
        lastState = v1,
        action = action,
        type = type_2,
    }

    if (v1 and v1.key) ~= v2.key then
        self:_emitWillFocus(v2.key, v3)

        if v1 and v1.key then
            self:_emitWillBlur(v1.key, v3)
        end
    end

    if lastState
        and lastState.isTransitioning ~= state.isTransitioning
        and state.isTransitioning == false then
        if self._lastWillBlurKey then
            self:_emitDidBlur(self._lastWillBlurKey, v3)
        end

        if self._lastWillFocusKey then
            self:_emitDidFocus(self._lastWillFocusKey, v3)
        end
    end

    onEvent(v2.key, Events.Action, v3)
end

function v1:_handleWillFocus(a2) -- Line: 113; upvalues: Array (val)
    local lastState = a2.lastState
    local action = a2.action
    local context = a2.context
    local type_2 = a2.type
    local navigation = self.props.navigation
    local u12 = navigation.state.routes[navigation.state.index]
    local v1 = nil

    if lastState and lastState.routes then
        local v2 = if not lastState then
            -1
        else
            Array.findIndex(
                lastState.routes,
                function(a1) -- Line: 125; upvalues: u12 (val)
                    return a1.key == u12.key
                end
            )

        if v2 > 0 then
            v1 = lastState.routes[v2]
        end
    end

    self:_emitWillFocus(
        u12.key,
        {
            context = ("%s:%s_%s"):format(u12.key, tostring(action.type), context or "Root"),
            state = u12,
            lastState = v1,
            action = action,
            type = type_2,
        }
    )
end

function v1:_handleWillBlur(a2) -- Line: 143; upvalues: Array (val)
    local lastState = a2.lastState
    local action = a2.action
    local context = a2.context
    local type_2 = a2.type
    local navigation = self.props.navigation
    local u12 = navigation.state.routes[navigation.state.index]
    local v1 = nil

    if lastState and lastState.routes then
        local v2 = if not lastState then
            -1
        else
            Array.findIndex(
                lastState.routes,
                function(a1) -- Line: 155; upvalues: u12 (val)
                    return a1.key == u12.key
                end
            )

        if v2 > 0 then
            v1 = lastState.routes[v2]
        end
    end

    self:_emitWillBlur(
        u12.key,
        {
            context = ("%s:%s_%s"):format(u12.key, tostring(action.type), context or "Root"),
            state = u12,
            lastState = v1,
            action = action,
            type = type_2,
        }
    )
end

function v1:_handleDidFocus(a2) -- Line: 173; upvalues: Array (val)
    local lastState = a2.lastState
    local action = a2.action
    local context = a2.context
    local type_2 = a2.type
    local navigation = self.props.navigation

    if self._lastWillFocusKey then
        local v1 = Array.findIndex(
            navigation.state.routes,
            function(a1) -- Line: 182; upvalues: self (val)
                return a1.key == self._lastWillFocusKey
            end
        )

        if v1 > 0 then
            local u18 = navigation.state.routes[v1]
            local v2 = nil

            if lastState and lastState.routes then
                local v3 = if not lastState then
                    -1
                else
                    Array.findIndex(
                        lastState.routes,
                        function(a1) -- Line: 192; upvalues: u18 (val)
                            return a1.key == u18.key
                        end
                    )

                if v3 > 0 then
                    v2 = lastState.routes[v3]
                end
            end

            self:_emitDidFocus(
                u18.key,
                {
                    context = ("%s:%s_%s"):format(u18.key, tostring(action.type), context or "Root"),
                    state = u18,
                    lastState = v2,
                    action = action,
                    type = type_2,
                }
            )
        end
    end
end

function v1:_handleDidBlur(a2) -- Line: 212; upvalues: Array (val)
    local lastState = a2.lastState
    local action = a2.action
    local context = a2.context
    local type_2 = a2.type
    local navigation = self.props.navigation

    if self._lastWillBlurKey then
        local v1 = Array.findIndex(
            navigation.state.routes,
            function(a1) -- Line: 221; upvalues: self (val)
                return a1.key == self._lastWillBlurKey
            end
        )

        if v1 > 0 then
            local u18 = navigation.state.routes[v1]
            local v2 = nil

            if lastState and lastState.routes then
                local v3 = if not lastState then
                    -1
                else
                    Array.findIndex(
                        lastState.routes,
                        function(a1) -- Line: 231; upvalues: u18 (val)
                            return a1.key == u18.key
                        end
                    )

                if v3 > 0 then
                    v2 = lastState.routes[v3]
                end
            end

            self:_emitDidBlur(
                u18.key,
                {
                    context = ("%s:%s_%s"):format(u18.key, tostring(action.type), context or "Root"),
                    state = u18,
                    lastState = v2,
                    action = action,
                    type = type_2,
                }
            )
        end
    end
end

function v1:_handleRefocus() -- Line: 251; upvalues: Events (val)
    local onEvent = self.props.onEvent
    local navigation = self.props.navigation

    onEvent(navigation.state.routes[navigation.state.index].key, Events.Refocus)
end

function v1:_emitWillFocus(a2, a3) -- Line: 259; upvalues: Events (val)
    if self._lastWillBlurKey == a2 then
        self._lastWillBlurKey = nil
    end

    if self._lastWillFocusKey == a2 then
        return
    end

    self._lastDidFocusKey = nil
    self._lastWillFocusKey = a2
    local navigation = self.props.navigation

    self.props.onEvent(a2, Events.WillFocus, a3)

    if type(navigation.state.isTransitioning) ~= "boolean"
        or navigation.state.isTransitioning ~= true and not navigation._dangerouslyGetParent() then
        self:_emitDidFocus(a2, a3)
    end
end

function v1:_emitWillBlur(a2, a3) -- Line: 284; upvalues: Events (val)
    if self._lastWillFocusKey == a2 then
        self._lastWillFocusKey = nil
    end

    if self._lastWillBlurKey == a2 then
        return
    end

    self._lastDidBlurKey = nil
    self._lastWillBlurKey = a2
    local navigation = self.props.navigation

    self.props.onEvent(a2, Events.WillBlur, a3)

    if type(navigation.state.isTransitioning) ~= "boolean"
        or navigation.state.isTransitioning ~= true and not navigation._dangerouslyGetParent() then
        self:_emitDidBlur(a2, a3)
    end
end

function v1:_emitDidFocus(a2, a3) -- Line: 309; upvalues: Events (val)
    if self._lastWillFocusKey == a2 and self._lastDidFocusKey ~= a2 then
        self._lastDidFocusKey = a2
        self.props.onEvent(a2, Events.DidFocus, a3)
    end
end

function v1:_emitDidBlur(a2, a3) -- Line: 321; upvalues: Events (val)
    if self._lastWillBlurKey == a2 and self._lastDidBlurKey ~= a2 then
        self._lastDidBlurKey = a2
        self.props.onEvent(a2, Events.DidBlur, a3)
    end
end

function v1.render(a1) -- Line: 333
    return nil
end

return v1