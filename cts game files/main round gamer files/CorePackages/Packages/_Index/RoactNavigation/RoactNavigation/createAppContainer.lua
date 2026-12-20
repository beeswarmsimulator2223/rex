-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.createAppContainer
-- Decompile time: 14.85 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local LuauPolyfill = require(Parent.LuauPolyfill)
local console = LuauPolyfill.console
local Object = LuauPolyfill.Object
local NavigationActions = require(Parent_2.NavigationActions)
local Events = require(Parent_2.Events)
local NavigationContext = require(Parent_2.views.NavigationContext)
local getNavigation = require(Parent_2.getNavigation)
local _assert = assert
local urlToPathAndParams = (require(Parent_2.routers.pathUtils)).urlToPathAndParams

local function isStateful(a1) -- Line: 20
    return not a1.navigation
end

local function validateProps(a1) -- Line: 24; upvalues: Object (val), _assert (val)
    local v1

    if a1.persistenceKey then
        warn("You passed persistenceKey prop to a navigator. The persistenceKey prop was replaced by a more flexible persistence mechanism, please see the navigation state persistence docs for more information. Passing the persistenceKey prop is a no-op.")
    end

    if not a1.navigation then
        return
    end

    local v2 = Object.assign(
        table.clone(a1),
        {
            navigation = Object.None,
            screenProps = Object.None,
            persistNavigationState = Object.None,
            loadNavigationState = Object.None,
            externalDispatchConnector = Object.None,
        }
    )

    if next(v2) ~= nil then
        error("This navigator has both navigation and container props, so it is " .. (("unclear if it should own its own state. Remove props: %q "):format((table.concat(Object.keys(v2), ", ")))) .. "if the navigator should get its state from the navigation prop. If the navigator should maintain its own state, do not pass a navigation prop.")
    end

    local persistNavigationState = a1.persistNavigationState
    local loadNavigationState = a1.loadNavigationState

    if persistNavigationState ~= nil then
        v1 = false

        if type(persistNavigationState) == "function" then
            v1 = type(loadNavigationState) == "function"
        end
    else
        v1 = true

        if loadNavigationState ~= nil then
            v1 = false

            if type(persistNavigationState) == "function" then
                v1 = type(loadNavigationState) == "function"
            end
        end
    end

    _assert(v1, "both persistNavigationState and loadNavigationState must either be undefined, or be functions")
end

local u32 = 0

return {
    createAppContainer = function(a1, a2)
        -- Line: 117
        -- upvalues: _assert (val), React (val), validateProps (val), NavigationActions (val), urlToPathAndParams (val)
        -- upvalues: console (val), u32 (ref), Events (val), getNavigation (val), NavigationContext (val), Object (val)
        local v1 = false

        if type(a1) == "table" then
            v1 = a1.router ~= nil
        end

        _assert(v1, "AppComponent must be a navigator or a stateful Roact component with a 'router' field")

        local v2 = string.format("NavigationContainer(%s)", (tostring(a1)))
        v1 = React.Component:extend(v2)
        v1.router = a1.router

        function v1.getDerivedStateFromProps(a1) -- Line: 128; upvalues: validateProps (upval)
            validateProps(a1)
            return nil
        end

        function v1.init(a1_2) -- Line: 133; upvalues: validateProps (upval), NavigationActions (upval), a1 (val)
            validateProps(a1_2.props)

            a1_2._actionEventSubscribers = {}
            a1_2._initialAction = NavigationActions.init()
            local v1 = nil

            if a1_2:_isStateful() and not a1_2.props.loadNavigationState then
                v1 = a1.router.getStateForAction(a1_2._initialAction)
            end

            a1_2.state = {nav = v1}
        end

        function v1:_updateExternalDispatchConnector() -- Line: 155
            if self._disconnectExternalDispatch then
                self._disconnectExternalDispatch()

                self._disconnectExternalDispatch = nil
            end

            local externalDispatchConnector = self.props.externalDispatchConnector

            if externalDispatchConnector ~= nil then
                self._disconnectExternalDispatch = externalDispatchConnector(function(...)
                    -- Line: 163
                    -- upvalues: self (val)
                    if self._isMounted then
                        return self:dispatch(...)
                    end

                    return false
                end)
            end
        end

        function v1:_renderLoading() -- Line: 174
            return self.props.renderLoading and self.props.renderLoading()
        end

        function v1:_isStateful() -- Line: 178
            return not self.props.navigation
        end

        function v1:_handleOpenURL(a2) -- Line: 182; upvalues: urlToPathAndParams (upval), a1 (val)
            local url = a2.url
            local enableURLHandling = self.props.enableURLHandling
            local uriPrefix = self.props.uriPrefix

            if enableURLHandling == false then
                return
            end

            local v1 = urlToPathAndParams(url, uriPrefix)

            if v1 then
                local v2 = a1.router.getActionForPathAndParams(v1.path, v1.params)

                if v2 then
                    self:dispatch(v2)
                end
            end
        end

        function v1:_onNavigationStateChange(a2, a3, a4) -- Line: 201; upvalues: console (upval)
            local onNavigationStateChange = self.props.onNavigationStateChange

            if onNavigationStateChange == nil and self:_isStateful() and _G.REACT_NAV_LOGGING then
                console.group("Navigation Dispatch: ")
                console.log("Action: ", a4)
                console.log("New State: ", a3)
                console.log("Last State: ", a2)
                console.groupEnd()

                return
            end

            if type(onNavigationStateChange) == "function" then
                onNavigationStateChange(a2, a3, a4)
            end
        end

        function v1.didUpdate(a1, a2) -- Line: 218
            if a1._navState == a1.state.nav then
                a1._navState = nil
            end

            if a1.props.externalDispatchConnector ~= a2.externalDispatchConnector then
                a1:_updateExternalDispatchConnector()
            end
        end

        function v1.didMount(a1_2)
            -- Line: 231
            -- upvalues: u32 (upval), console (upval), a2 (val), a1 (val), Events (upval)
            a1_2._isMounted = true
            a1_2:_updateExternalDispatchConnector()

            if not a1_2:_isStateful() then
                return
            end

            if _G.__DEV__ and not a1_2.props.detached and u32 > 0 then
                console.warn("You should only render one navigator explicitly in your app, and other navigators should be rendered by including them in that navigator. Full details at: https://reactnavigation.org/docs/4.x/common-mistakes#explicitly-rendering-more-than-one-navigator")
            end

            u32 = u32 + 1

            if a2 then
                a2:listenForLuaURLs(
                    function(a1) -- Line: 256; upvalues: a1_2 (val)
                        a1_2:_handleOpenURL({url = a1})
                    end,
                    false
                )
            end

            local parsedUrl = nil
            local userProvidedStartupState = nil

            if a1_2.props.enableURLHandling ~= false then
                local v1 = a1_2:getStartupParams()
                parsedUrl = v1.parsedUrl
                userProvidedStartupState = v1.userProvidedStartupState
            end

            local _initialAction = a1_2._initialAction
            local nav = a1_2.state.nav or a1.router.getStateForAction(_initialAction)

            if userProvidedStartupState then
                nav = userProvidedStartupState
            end

            if parsedUrl then
                local v2 = a1.router.getActionForPathAndParams(parsedUrl.path, parsedUrl.params)

                if v2 then
                    _initialAction = v2
                    nav = a1.router.getStateForAction(v2, nav)
                end
            end

            local function dispatchAction() -- Line: 300; upvalues: a1_2 (val), Events (upval), _initialAction (ref)
                local v1

                for i in a1_2._actionEventSubscribers do
                    v1 = {
                        type = Events.Action,
                        action = _initialAction,
                        state = a1_2.state.nav,
                    }
                    i(v1)
                end
            end

            if nav == a1_2.state.nav then
                spawn(dispatchAction)
                return
            end

            a1_2:setState(
                {nav = nav},
                dispatchAction
            )
        end

        function v1:getStartupParams() -- Line: 326; upvalues: a2 (val), urlToPathAndParams (upval)
            local props = self.props
            local uriPrefix = props.uriPrefix
            local loadNavigationState = props.loadNavigationState
            local u4 = nil
            local u5 = nil

            if a2 then
                pcall(function() -- Line: 334; upvalues: u4 (ref), a2 (upval)
                    u4 = a2:getLastLuaURL()
                end)
            end

            if loadNavigationState then
                pcall(function() -- Line: 340; upvalues: u5 (ref), loadNavigationState (val)
                    u5 = loadNavigationState()
                end)
            end

            local v1 = {}
            local v2 = u4 and urlToPathAndParams(u4, uriPrefix)
            v1.parsedUrl = v2
            v1.userProvidedStartupState = u5

            return v1
        end

        function v1:_persistNavigationState(a2) -- Line: 353
            local persistNavigationState = self.props.persistNavigationState

            if persistNavigationState then
                local success, err = pcall(persistNavigationState, a2)

                if not success then
                    warn("Uncaught error while calling persistNavigationState()! " .. "You should handle exceptions thrown from persistNavigationState(), " .. "ignoring them may result in undefined behavior.\n" .. err)
                end
            end
        end

        function v1.willUnmount(a1) -- Line: 369; upvalues: a2 (val), u32 (upval)
            a1._isMounted = false

            if a2 then
                a2:stopListeningForLuaURLs()
            end

            if a1._disconnectExternalDispatch then
                a1._disconnectExternalDispatch()

                a1._disconnectExternalDispatch = nil
            end

            if a1:_isStateful() then
                u32 = u32 - 1
            end
        end

        function v1:dispatch(a2) -- Line: 395; upvalues: _assert (upval), a1 (val), Events (upval)
            if self.props.navigation then
                return self.props.navigation.dispatch(a2)
            end

            local _navState_2 = self._navState or self.state.nav
            self._navState = _navState_2
            local _navState = self._navState
            local v1 = _navState ~= nil

            _assert(v1, "should be set in constructor if stateful")

            local v2 = a1.router.getStateForAction(a2, _navState)
            local u31 = v2

            if v2 == nil then
                u31 = _navState
            end

            local function dispatchActionEvents()
                -- Line: 411
                -- upvalues: self (val), Events (upval), a2 (val), u31 (ref), _navState (val)
                local v1

                for i in self._actionEventSubscribers do
                    v1 = {type = Events.Action, action = a2, state = u31, lastState = _navState}
                    i(v1)
                end
            end

            if v2 == nil then
                dispatchActionEvents()
                return true
            end

            if u31 == _navState then
                dispatchActionEvents()
                return false
            end

            self._navState = u31
            self:setState(
                {nav = u31},
                function()
                    -- Line: 436
                    -- upvalues: self (val), _navState (val), u31 (ref), a2 (val), dispatchActionEvents (val)
                    self:_onNavigationStateChange(_navState, u31, a2)
                    task.defer(dispatchActionEvents)
                    self:_persistNavigationState(u31)
                end
            )

            return true
        end

        function v1:_getScreenProps(a2, a3) -- Line: 450
            if a2 == nil then
                return self.props.screenProps
            end

            local screenProps = self.props.screenProps

            if screenProps ~= nil and screenProps[a2] ~= nil then
                return screenProps[a2]
            end

            return a3
        end

        function v1.render(a1_2)
            -- Line: 465
            -- upvalues: getNavigation (upval), a1 (val), _assert (upval), React (upval), NavigationContext (upval)
            -- upvalues: Object (upval)
            local navigation = a1_2.props.navigation

            if a1_2:_isStateful() then
                local nav = a1_2.state.nav

                if not nav then
                    return a1_2:_renderLoading()
                end

                if not a1_2._navigation then
                    a1_2._navigation = getNavigation(
                        a1.router,
                        nav,
                        function(...) -- Line: 478; upvalues: a1_2 (val)
                            return a1_2:dispatch(...)
                        end,
                        a1_2._actionEventSubscribers,
                        function(...) -- Line: 482; upvalues: a1_2 (val)
                            return a1_2:_getScreenProps(...)
                        end,
                        function() -- Line: 485; upvalues: a1_2 (val)
                            return a1_2._navigation
                        end
                    )
                elseif a1_2._navigation.state ~= nav then
                    a1_2._navigation = getNavigation(
                        a1.router,
                        nav,
                        function(...) -- Line: 478; upvalues: a1_2 (val)
                            return a1_2:dispatch(...)
                        end,
                        a1_2._actionEventSubscribers,
                        function(...) -- Line: 482; upvalues: a1_2 (val)
                            return a1_2:_getScreenProps(...)
                        end,
                        function() -- Line: 485; upvalues: a1_2 (val)
                            return a1_2._navigation
                        end
                    )
                end

                navigation = a1_2._navigation
            end

            local v1 = navigation ~= nil
            _assert(v1, "failed to get navigation")

            return React.createElement(
                NavigationContext.Provider,
                {value = navigation},
                {
                    AppComponent = React.createElement(
                        a1,
                        Object.assign(
                            table.clone(a1_2.props),
                            {navigation = navigation}
                        )
                    ),
                }
            )
        end

        return v1
    end,
    _TESTING_ONLY_reset_container_count = function() -- Line: 72; upvalues: u32 (ref)
        u32 = 0
    end,
}