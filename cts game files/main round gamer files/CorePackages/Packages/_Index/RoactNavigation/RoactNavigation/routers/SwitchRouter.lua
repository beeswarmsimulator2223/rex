-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.routers.SwitchRouter
-- Decompile time: 30.28 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local NavigationActions = require(Parent_2.NavigationActions)
local BackBehavior = require(Parent_2.BackBehavior)
local getScreenForRouteName = require(script.Parent.getScreenForRouteName)
local createConfigGetter = require(script.Parent.createConfigGetter)
local validateRouteConfigMap = require(script.Parent.validateRouteConfigMap)
local validateRouteConfigArray = require(script.Parent.validateRouteConfigArray)
local invariant = require(Parent_2.utils.invariant)
local StackActions = require(Parent_2.routers.StackActions)
local SwitchActions = require(script.Parent.SwitchActions)
local createPathParser = (require(script.Parent.pathUtils)).createPathParser

local function defaultActionCreators() -- Line: 20
    return {}
end

local function mapToRouteName(a1) -- Line: 24
    return (next(a1))
end

local function foldToRoutes(a1, a2) -- Line: 29
    local v1, v2 = next(a2)
    a1[v1] = v2

    return a1
end

return function(a1, a2)
    -- Line: 35
    -- upvalues: validateRouteConfigArray (val), validateRouteConfigMap (val), Array (val), foldToRoutes (val)
    -- upvalues: mapToRouteName (val), defaultActionCreators (val), BackBehavior (val), getScreenForRouteName (val)
    -- upvalues: Object (val), createPathParser (val), NavigationActions (val), createConfigGetter (val)
    -- upvalues: SwitchActions (val), StackActions (val), invariant (val)
    local v1
    validateRouteConfigArray(a1)

    local v2 = a2 or {}
    local u135 = validateRouteConfigMap(
        Array.reduce(
            a1,
            foldToRoutes,
            {}
        )
    )
    local order = v2.order

    if not order then
        order = Array.map(a1, mapToRouteName)
    end

    local getCustomActionCreators = v2.getCustomActionCreators

    if not getCustomActionCreators then
        getCustomActionCreators = defaultActionCreators
    end

    local initialRouteParams = v2.initialRouteParams
    local initialRouteName = v2.initialRouteName

    if not initialRouteName then
        initialRouteName = order[1]
    end

    local backBehavior = v2.backBehavior

    if not backBehavior then
        backBehavior = BackBehavior.None
    end

    local resetOnBlur = true

    if v2.resetOnBlur ~= nil then
        resetOnBlur = v2.resetOnBlur
    end

    local u158 = Array.indexOf(order, initialRouteName)

    if u158 < 1 then
        error(
            ("Invalid initialRouteName '%s'. Should be one of %s"):format(
                initialRouteName,
                (table.concat(
                    Array.map(
                        order,
                        function(a1) -- Line: 61
                            return ("\"%s\""):format(a1)
                        end
                    ),
                    ", "
                ))
            ),
            2
        )
    end

    local u124 = {}
    local v3 = nil
    local v4 = nil

    for i, j in order, v3, v4 do
        v1 = getScreenForRouteName(u135, j)

        if type(v1) ~= "table" or not v1.router then
            u124[j] = false
        else
            u124[j] = v1.router
        end
    end

    local function getParamsForRoute(a1, a2) -- Line: 80; upvalues: u135 (val), Object (upval)
        local v1 = u135[a1]

        if type(v1) == "table" and v1.params then
            if a2 then
                return (Object.assign(table.clone(v1.params), a2))
            end

            return (table.clone(v1.params))
        end

        return a2
    end

    v3 = createPathParser(u124, u135, v2)
    local getPathAndParamsForRoute = v3.getPathAndParamsForRoute
    local getActionForPathAndParams = v3.getActionForPathAndParams

    local function resetChildRoute(a1)
        -- Line: 95
        -- upvalues: initialRouteName (val), initialRouteParams (val), u135 (val), Object (upval), u124 (val)
        -- upvalues: NavigationActions (upval)
        local v1 = if a1 ~= initialRouteName then nil else initialRouteParams
        local v2 = u135[a1]
        local v3 = if type(v2) ~= "table" or not v2.params then
            v1
        else
            if not v1 then
                table.clone(v2.params)
            else
                Object.assign(table.clone(v2.params), v1)
        v2 = u124[a1]

        if v2 then
            return Object.assign(
                table.clone(v2.getStateForAction((NavigationActions.init()))),
                {key = a1, routeName = a1, params = v3}
            )
        end

        return {key = a1, routeName = a1, params = v3}
    end

    local function getNextState(a1, a2, a3)
        -- Line: 118
        -- upvalues: resetOnBlur (ref), resetChildRoute (val), Object (upval), backBehavior (val), BackBehavior (upval)
        -- upvalues: NavigationActions (upval), Array (upval)
        local v1 = a3

        if a2 and a3 and a2.index ~= a3.index and resetOnBlur then
            local routeName = a2.routes[a2.index].routeName
            local v2 = table.clone(a3.routes)
            v2[a2.index] = (resetChildRoute(routeName))
            v1 = Object.assign(
                table.clone(a3),
                {routes = v2}
            )
        end

        if backBehavior ~= BackBehavior.History then
            return v1
        end

        if a2 and v1 and v1.index == a2.index then
            return v1
        end

        local routeKeyHistory = if not a2 then {} else a2.routeKeyHistory

        if a1.type == NavigationActions.Navigate then
            local key = v1.routes[v1.index].key
            routeKeyHistory = Array.filter(
                routeKeyHistory,
                function(a1) -- Line: 136; upvalues: key (val)
                    return a1 ~= key
                end
            )

            table.insert(routeKeyHistory, key)
        elseif a1.type == NavigationActions.Back then
            routeKeyHistory = table.clone(routeKeyHistory)
            table.remove(routeKeyHistory, #routeKeyHistory)
        end

        return Object.assign(
            table.clone(v1),
            {routeKeyHistory = routeKeyHistory}
        )
    end

    local function getInitialState()
        -- Line: 148
        -- upvalues: Array (upval), order (val), resetChildRoute (val), u158 (val), backBehavior (val)
        -- upvalues: BackBehavior (upval)
        local v1 = Array.map(order, resetChildRoute)
        local v2 = {routes = v1, index = u158}

        if backBehavior == BackBehavior.History then
            v2.routeKeyHistory = {v1[u158].key}
        end

        return v2
    end

    return {
        childRouters = u124,
        getActionCreators = function(a1, a2) -- Line: 165; upvalues: getCustomActionCreators (val)
            return getCustomActionCreators(a1, a2)
        end,
        getScreenOptions = createConfigGetter(u135, v2.defaultNavigationOptions),
        getStateForAction = function(a1, a2)
            -- Line: 171
            -- upvalues: getInitialState (val), NavigationActions (upval), Array (upval), initialRouteName (val)
            -- upvalues: initialRouteParams (val), Object (upval), SwitchActions (upval), getNextState (val), u124 (val)
            -- upvalues: order (val), backBehavior (val), BackBehavior (upval), u158 (val), StackActions (upval)
            local None, None_2, assign_3, index_2, key, routes, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
            local v11 = if not a2 then nil else table.clone(a2)
            local v12 = a2 or getInitialState()
            local index = v12.index

            if a1.type == NavigationActions.Init then
                local params = a1.params

                if params then
                    v12.routes = Array.map(
                        v12.routes,
                        function(a1)
                            -- Line: 181
                            -- upvalues: initialRouteName (upval), initialRouteParams (upval), Object (upval)
                            -- upvalues: params (val)
                            local v1 = not (a1.routeName ~= initialRouteName) and initialRouteParams
                                or {}
                            local assign = Object.assign
                            local v2 = table.clone(a1)
                            local v3 = {}
                            local v4 = if not a1.params then
                                Object.assign(table.clone(params), v1)
                            else
                                Object.assign(table.clone(a1.params), params, v1)
                            v3.params = v4

                            return assign(v2, v3)
                        end
                    )
                end
            end

            if a1.type ~= SwitchActions.JumpTo then
                v6 = v12.routes[v12.index]
                v7 = u124[order[v12.index]]

                if v7 then
                    v8 = v7.getStateForAction(a1, v6)

                    if not v8 and a2 then
                        return nil
                    end

                    if v8 and v8 ~= v6 then
                        v9 = table.clone(v12.routes)
                        v9[v12.index] = v8

                        return (getNextState(
                            a1,
                            v11,
                            (Object.assign(
                                table.clone(v12),
                                {routes = v9}
                            ))
                        ))
                    end
                end

                v8 = true

                if a1.key ~= nil then
                    v8 = a1.key == v6.key
                end

                if a1.type == NavigationActions.Back then
                    if not v8 then
                        if not v8 then
                            if v8 and backBehavior == BackBehavior.History then
                                v9 = #v12.routeKeyHistory

                                if v9 > 1 then
                                    v9 = v12.routeKeyHistory[#v12.routeKeyHistory - 1]
                                    index = Array.indexOf(order, v9)
                                end
                            end
                        elseif backBehavior == BackBehavior.Order then
                            index = math.max(1, index - 1)
                        elseif v8 and backBehavior == BackBehavior.History then
                            v9 = #v12.routeKeyHistory

                            if v9 > 1 then
                                v9 = v12.routeKeyHistory[#v12.routeKeyHistory - 1]
                                index = Array.indexOf(order, v9)
                            end
                        end
                    elseif backBehavior == BackBehavior.InitialRoute then
                        index = u158
                    elseif not v8 then
                        if v8 and backBehavior == BackBehavior.History then
                            v9 = #v12.routeKeyHistory

                            if v9 > 1 then
                                v9 = v12.routeKeyHistory[#v12.routeKeyHistory - 1]
                                index = Array.indexOf(order, v9)
                            end
                        end
                    elseif backBehavior == BackBehavior.Order then
                        index = math.max(1, index - 1)
                    elseif v8 and backBehavior == BackBehavior.History then
                        v9 = #v12.routeKeyHistory

                        if v9 > 1 then
                            v9 = v12.routeKeyHistory[#v12.routeKeyHistory - 1]
                            index = Array.indexOf(order, v9)
                        end
                    end
                end

                if a1.type == NavigationActions.Navigate
                    and Array.find(
                        order,
                        function(a1_2, a2) -- Line: 274; upvalues: a1 (val), index (ref)
                            if a1_2 ~= a1.routeName then
                                return false
                            else
                                index = a2
                                return true
                            end
                        end
                    )
                        ~= nil then
                    v10 = v12.routes[index]
                    v1 = u124[a1.routeName]
                    v2 = v10

                    if a1.action and v1 then
                        v3 = v1.getStateForAction(a1.action, v10)

                        if v3 then
                            v2 = v3
                        end
                    end

                    if a1.params then
                        assign_3 = Object.assign
                        v4 = table.clone(v2)
                        v5 = {}
                        None = if a1.params == Object.None then
                            Object.None
                        else
                            if not v2.params then
                                table.clone(a1.params)
                            else
                                Object.assign(table.clone(v2.params), a1.params)
                        v5.params = None
                        v2 = assign_3(v4, v5)
                    end

                    if v2 ~= v10 then
                        v3 = table.clone(v12.routes)
                        v3[index] = v2

                        return (getNextState(
                            a1,
                            v11,
                            (Object.assign(
                                table.clone(v12),
                                {routes = v3, index = index}
                            ))
                        ))
                    end

                    if v2 == v10 and v12.index == index and v11 then
                        return nil
                    end
                end

                if a1.type == NavigationActions.SetParams then
                    key = a1.key
                    v1 = Array.findIndex(
                        v12.routes,
                        function(a1) -- Line: 320; upvalues: key (val)
                            return a1.key == key
                        end
                    )

                    if v1 > 0 then
                        v2 = v12.routes[v1]
                        None_2 = Object.None

                        if a1.params ~= Object.None then
                            None_2 = if not v2.params or not a1.params then
                                if not v2.params then
                                    if not a1.params then {} else table.clone(a1.params)
                                else
                                    table.clone(v2.params)
                            else
                                Object.assign(table.clone(v2.params), a1.params)
                        end

                        v4 = table.clone(v12.routes)
                        v4[v1] = (Object.assign(
                            table.clone(v2),
                            {params = None_2}
                        ))

                        return (getNextState(
                            a1,
                            v11,
                            (Object.assign(
                                table.clone(v12),
                                {routes = v4}
                            ))
                        ))
                    end
                end

                if index ~= v12.index then
                    return (getNextState(
                        a1,
                        v11,
                        (Object.assign(
                            table.clone(v12),
                            {index = index}
                        ))
                    ))
                end

                if false then
                    return v12
                end

                if v9 then
                    return (table.clone(v12))
                end

                v10 = true

                if a1.type ~= NavigationActions.Back then
                    v10 = true

                    if a1.type ~= StackActions.Pop then
                        v10 = a1.type == StackActions.PopToTop
                    end
                end

                v1 = not v10

                if not v1 then
                    v1 = false

                    if a1.type == NavigationActions.Back then
                        v1 = a1.key ~= nil
                    end
                end

                if v1 then
                    index_2 = v12.index
                    routes = v12.routes

                    Array.find(
                        order,
                        function(a1_2, a2) -- Line: 363; upvalues: u124 (upval), index_2 (ref), routes (ref), a1 (val)
                            local v1 = u124[a1_2]

                            if a2 == index_2 then
                                return false
                            end

                            local v2 = routes[a2]

                            if v1 then
                                v2 = v1.getStateForAction(a1, v2)
                            end

                            if not v2 then
                                index_2 = a2
                                return true
                            end

                            if v2 == routes[a2] then
                                return false
                            end

                            routes = table.clone(routes)
                            routes[a2] = v2
                            index_2 = a2

                            return true
                        end
                    )

                    if a1.preserveFocus then
                        index_2 = v12.index
                    end

                    if index_2 == v12.index and routes == v12.routes then
                        return v12
                    end

                    return (getNextState(
                        a1,
                        v11,
                        (Object.assign(
                            table.clone(v12),
                            {index = index_2, routes = routes}
                        ))
                    ))
                end

                return v12
            end

            if a1.key ~= nil and a1.key ~= v12.key then
                v6 = v12.routes[v12.index]
                v7 = u124[order[v12.index]]

                if v7 then
                    v8 = v7.getStateForAction(a1, v6)

                    if not v8 and a2 then
                        return nil
                    end

                    if v8 and v8 ~= v6 then
                        v9 = table.clone(v12.routes)
                        v9[v12.index] = v8

                        return (getNextState(
                            a1,
                            v11,
                            (Object.assign(
                                table.clone(v12),
                                {routes = v9}
                            ))
                        ))
                    end
                end

                v8 = true

                if a1.key ~= nil then
                    v8 = a1.key == v6.key
                end

                if a1.type == NavigationActions.Back then
                    if not v8 then
                        if not v8 then
                            if v8 and backBehavior == BackBehavior.History then
                                v9 = #v12.routeKeyHistory

                                if v9 > 1 then
                                    v9 = v12.routeKeyHistory[#v12.routeKeyHistory - 1]
                                    index = Array.indexOf(order, v9)
                                end
                            end
                        elseif backBehavior == BackBehavior.Order then
                            index = math.max(1, index - 1)
                        elseif v8 and backBehavior == BackBehavior.History then
                            v9 = #v12.routeKeyHistory

                            if v9 > 1 then
                                v9 = v12.routeKeyHistory[#v12.routeKeyHistory - 1]
                                index = Array.indexOf(order, v9)
                            end
                        end
                    elseif backBehavior == BackBehavior.InitialRoute then
                        index = u158
                    elseif not v8 then
                        if v8 and backBehavior == BackBehavior.History then
                            v9 = #v12.routeKeyHistory

                            if v9 > 1 then
                                v9 = v12.routeKeyHistory[#v12.routeKeyHistory - 1]
                                index = Array.indexOf(order, v9)
                            end
                        end
                    elseif backBehavior == BackBehavior.Order then
                        index = math.max(1, index - 1)
                    elseif v8 and backBehavior == BackBehavior.History then
                        v9 = #v12.routeKeyHistory

                        if v9 > 1 then
                            v9 = v12.routeKeyHistory[#v12.routeKeyHistory - 1]
                            index = Array.indexOf(order, v9)
                        end
                    end
                end

                if a1.type == NavigationActions.Navigate
                    and Array.find(
                        order,
                        function(a1_2, a2) -- Line: 274; upvalues: a1 (val), index (ref)
                            if a1_2 ~= a1.routeName then
                                return false
                            else
                                index = a2
                                return true
                            end
                        end
                    )
                        ~= nil then
                    v10 = v12.routes[index]
                    v1 = u124[a1.routeName]
                    v2 = v10

                    if a1.action and v1 then
                        v3 = v1.getStateForAction(a1.action, v10)

                        if v3 then
                            v2 = v3
                        end
                    end

                    if a1.params then
                        assign_3 = Object.assign
                        v4 = table.clone(v2)
                        v5 = {}
                        None = if a1.params == Object.None then
                            Object.None
                        else
                            if not v2.params then
                                table.clone(a1.params)
                            else
                                Object.assign(table.clone(v2.params), a1.params)
                        v5.params = None
                        v2 = assign_3(v4, v5)
                    end

                    if v2 ~= v10 then
                        v3 = table.clone(v12.routes)
                        v3[index] = v2

                        return (getNextState(
                            a1,
                            v11,
                            (Object.assign(
                                table.clone(v12),
                                {routes = v3, index = index}
                            ))
                        ))
                    end

                    if v2 == v10 and v12.index == index and v11 then
                        return nil
                    end
                end

                if a1.type == NavigationActions.SetParams then
                    key = a1.key
                    v1 = Array.findIndex(
                        v12.routes,
                        function(a1) -- Line: 320; upvalues: key (val)
                            return a1.key == key
                        end
                    )

                    if v1 > 0 then
                        v2 = v12.routes[v1]
                        None_2 = Object.None

                        if a1.params ~= Object.None then
                            None_2 = if not v2.params or not a1.params then
                                if not v2.params then
                                    if not a1.params then {} else table.clone(a1.params)
                                else
                                    table.clone(v2.params)
                            else
                                Object.assign(table.clone(v2.params), a1.params)
                        end

                        v4 = table.clone(v12.routes)
                        v4[v1] = (Object.assign(
                            table.clone(v2),
                            {params = None_2}
                        ))

                        return (getNextState(
                            a1,
                            v11,
                            (Object.assign(
                                table.clone(v12),
                                {routes = v4}
                            ))
                        ))
                    end
                end

                if index ~= v12.index then
                    return (getNextState(
                        a1,
                        v11,
                        (Object.assign(
                            table.clone(v12),
                            {index = index}
                        ))
                    ))
                end

                if false then
                    return v12
                end

                if v9 then
                    return (table.clone(v12))
                end

                v10 = true

                if a1.type ~= NavigationActions.Back then
                    v10 = true

                    if a1.type ~= StackActions.Pop then
                        v10 = a1.type == StackActions.PopToTop
                    end
                end

                v1 = not v10

                if not v1 then
                    v1 = false

                    if a1.type == NavigationActions.Back then
                        v1 = a1.key ~= nil
                    end
                end

                if not v1 then
                    return v12
                end

                index_2 = v12.index
                routes = v12.routes

                Array.find(
                    order,
                    function(a1_2, a2) -- Line: 363; upvalues: u124 (upval), index_2 (ref), routes (ref), a1 (val)
                        local v1 = u124[a1_2]

                        if a2 == index_2 then
                            return false
                        end

                        local v2 = routes[a2]

                        if v1 then
                            v2 = v1.getStateForAction(a1, v2)
                        end

                        if not v2 then
                            index_2 = a2
                            return true
                        end

                        if v2 == routes[a2] then
                            return false
                        end

                        routes = table.clone(routes)
                        routes[a2] = v2
                        index_2 = a2

                        return true
                    end
                )

                if a1.preserveFocus then
                    index_2 = v12.index
                end

                if index_2 == v12.index and routes == v12.routes then
                    return v12
                end

                return (getNextState(
                    a1,
                    v11,
                    (Object.assign(
                        table.clone(v12),
                        {index = index_2, routes = routes}
                    ))
                ))
            end

            local params_2 = a1.params
            local u38 = Array.findIndex(
                v12.routes,
                function(a1_2) -- Line: 194; upvalues: a1 (val)
                    return a1_2.routeName == a1.routeName
                end
            )

            if u38 < 1 then
                error(
                    (("There is no route named '%s' in the navigator with the key '%s'.\n"):format(a1.routeName, a1.key))
                        .. "Must be one of: "
                            .. table.concat(
                                Array.map(
                                    v12.routes,
                                    function(a1) -- Line: 206
                                        return a1.routeName
                                    end
                                ),
                                ","
                            )
                )
            end

            local routes_4 = v12.routes

            if params_2 then
                return (v12.routes.map(function(a1, a2)
                    -- Line: 216
                    -- upvalues: u38 (val), Object (upval), params_2 (val)
                    if a2 == u38 then
                        return Object.assign(
                            table.clone(a1),
                            {
                                params = Object.assign(table.clone(a1.params), params_2),
                            }
                        )
                    end

                    return a1
                end))
            end

            return (getNextState(
                a1,
                v11,
                (Object.assign(
                    table.clone(v12),
                    {routes = routes_4, index = u38}
                ))
            ))
        end,
        getComponentForState = function(a1) -- Line: 410; upvalues: invariant (upval), u124 (val), getScreenForRouteName (upval), u135 (val)
            local v1 = a1.routes[a1.index] or {}
            local routeName = v1.routeName

            invariant(routeName, "There is no route defined for index '%d'. Check that you passed in a navigation state with a valid tab/screen index.", a1.index)

            local v2 = u124[routeName]

            if v2 then
                return v2.getComponentForState(a1.routes[a1.index])
            end

            return getScreenForRouteName(u135, routeName)
        end,
        getComponentForRouteName = function(a1) -- Line: 430; upvalues: getScreenForRouteName (upval), u135 (val)
            return getScreenForRouteName(u135, a1)
        end,
        getPathAndParamsForState = function(a1) -- Line: 434; upvalues: getPathAndParamsForRoute (val)
            return getPathAndParamsForRoute(a1.routes[a1.index])
        end,
        getActionForPathAndParams = function(a1, a2) -- Line: 439; upvalues: getActionForPathAndParams (val)
            return getActionForPathAndParams(a1, a2)
        end,
    }
end