-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.routers.StackRouter
-- Decompile time: 62.57 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local NavigationActions = require(Parent_2.NavigationActions)
local StackActions = require(script.Parent.StackActions)
local KeyGenerator = require(Parent_2.utils.KeyGenerator)
local StateUtils = require(Parent_2.StateUtils)
local getScreenForRouteName = require(script.Parent.getScreenForRouteName)
local createConfigGetter = require(script.Parent.createConfigGetter)
local validateRouteConfigArray = require(script.Parent.validateRouteConfigArray)
local validateRouteConfigMap = require(script.Parent.validateRouteConfigMap)
local invariant = require(Parent_2.utils.invariant)
local createPathParser = (require(script.Parent.pathUtils)).createPathParser
local u58 = require(script.Parent["ChildIsScreenRouterSymbol.roblox"])

local function u59() -- Line: 28
    return {}
end

local function behavesLikePushAction(a1) -- Line: 32; upvalues: NavigationActions (val), StackActions (val)
    local v1 = true

    if a1.type ~= NavigationActions.Navigate then
        v1 = a1.type == StackActions.Push
    end

    return v1
end

local function isResetToRootStack(a1) -- Line: 36; upvalues: StackActions (val)
    local v1 = false

    if a1.type == StackActions.Reset then
        v1 = a1.key == nil
    end

    return v1
end

local function mapToRouteName(a1) -- Line: 40
    return (next(a1))
end

local function foldToRoutes(a1, a2, a3) -- Line: 45
    local v1, v2 = next(a2)
    a1[v1] = v2

    return a1
end

return function(a1, a2)
    -- Line: 51
    -- upvalues: validateRouteConfigArray (val), validateRouteConfigMap (val), Array (val), foldToRoutes (val)
    -- upvalues: mapToRouteName (val), u58 (val), u59 (val), NavigationActions (val), StackActions (val), Object (val)
    -- upvalues: KeyGenerator (val), createPathParser (val), invariant (val), getScreenForRouteName (val)
    -- upvalues: StateUtils (val), createConfigGetter (val)
    local screen, v1
    validateRouteConfigArray(a1)

    local u168 = a2 or {}
    local u172 = validateRouteConfigMap(
        Array.reduce(
            a1,
            foldToRoutes,
            {}
        )
    )
    local order = u168.order or Array.map(a1, mapToRouteName)
    local u160 = {}
    local v2 = nil
    local v3 = nil

    for i, j in order, v2, v3 do
        v1 = u172[j]
        screen = if type(v1) ~= "table" then
            v1
        else
            if not v1.screen then v1 else v1.screen

        if type(screen) ~= "table" or not screen.router then
            u160[j] = u58
        else
            u160[j] = screen.router
        end
    end

    local initialRouteParams = u168.initialRouteParams
    local getCustomActionCreators = u168.getCustomActionCreators

    if not getCustomActionCreators then
        getCustomActionCreators = u59
    end

    local initialRouteName = u168.initialRouteName

    if not initialRouteName then
        initialRouteName = order[1]
    end

    local u49 = u160[initialRouteName]

    if (Array.indexOf(order, initialRouteName)) < 1 then
        v1 = ""

        for k, n in order do
            v1 = v1 .. n .. ","
        end

        error(string.format("Invalid initialRouteName '%s'. Must be one of [%s]", initialRouteName, v1), 2)
    end

    local function getInitialState(a1)
        -- Line: 97
        -- upvalues: u160 (val), NavigationActions (upval), StackActions (upval), u58 (upval), Object (upval)
        -- upvalues: KeyGenerator (upval), u49 (val), initialRouteName (val), initialRouteParams (val), u172 (val)
        -- upvalues: u168 (ref)
        local assign_2, params_2, params_3, v1, v2
        local v3 = {}
        local v4 = u160[a1.routeName]
        local v5 = true

        if a1.type ~= NavigationActions.Navigate then
            v5 = a1.type == StackActions.Push
        end

        if v5 and v4 ~= nil then
            v5 = {}

            if v4 ~= u58 then
                v5 = v4.getStateForAction(
                    a1.action or NavigationActions.init({params = a1.params})
                )
            end

            local v6 = {key = "StackRouterRoot", isTransitioning = false, index = 1}
            v1 = {}
            local assign = Object.assign
            local v7 = {params = a1.params}
            v2 = {}
            local key = a1.key or KeyGenerator.generateKey()
            v2.key = key
            v2.routeName = a1.routeName
            v1[1] = assign(v7, v5, v2)
            v6.routes = v1

            return v6
        end

        if u49 ~= nil and u49 ~= u58 then
            v3 = u49.getStateForAction(
                NavigationActions.navigate({routeName = initialRouteName, params = initialRouteParams})
            )
        end

        v5 = u172[initialRouteName]
        local params = false

        if type(v5) == "table" then
            params = v5.params
        end

        if params or v3.params or a1.params then
            assign_2 = Object.assign
            params_2 = v3.params or {}
            params_3 = a1.params or {}
            v2 = initialRouteParams or {}
            v1 = assign_2(
                if not params then {} else table.clone(params),
                params_2,
                params_3,
                v2
            )
        else
            v1 = initialRouteParams

            if v1 then
                assign_2 = Object.assign
                params_2 = v3.params or {}
                params_3 = a1.params or {}
                v2 = initialRouteParams or {}
                v1 = assign_2(
                    if not params then {} else table.clone(params),
                    params_2,
                    params_3,
                    v2
                )
            end
        end

        local initialRouteKey = u168.initialRouteKey
        local assign_3 = Object.assign
        local v8 = table.clone(v3)
        v2 = {params = v1, routeName = initialRouteName}
        local key_2 = a1.key or initialRouteKey or KeyGenerator.generateKey()
        v2.key = key_2

        return {
            key = "StackRouterRoot",
            isTransitioning = false,
            index = 1,
            routes = {(assign_3(v8, v2))},
        }
    end

    local function getParamsForRouteAndAction(a1, a2) -- Line: 162; upvalues: Object (upval), u172 (val)
        if a2.params == Object.None then
            return nil
        end

        local v1 = u172[a1]

        if type(v1) == "table" and v1.params then
            return Object.assign(table.clone(v1.params), a2.params)
        end

        if a2.params then
            return Object.assign(
                {},
                a2.params
            )
        end

        return nil
    end

    local v4 = createPathParser(u160, u172, u168)
    local getPathAndParamsForRoute = v4.getPathAndParamsForRoute
    local getActionForPathAndParams = v4.getActionForPathAndParams
    local v5 = {}

    for m, i5 in u160 do
        if i5 ~= u58 then
            v5[m] = i5
        end
    end

    return {
        childRouters = v5,
        _CHILD_IS_SCREEN = u58,
        getComponentForState = function(a1)
            -- Line: 199
            -- upvalues: invariant (upval), u160 (val), u58 (upval), getScreenForRouteName (upval), u172 (val)
            local v1 = a1.routes[a1.index] or {}
            local routeName = v1.routeName

            invariant(routeName, "There is no route defined for index '%d'. Make sure that you passed in a navigation state with a valid stack index.", a1.index)

            local v2 = u160[routeName]

            if v2 ~= nil and v2 ~= u58 then
                return u160[routeName].getComponentForState(v1)
            end

            return getScreenForRouteName(u172, routeName)
        end,
        getComponentForRouteName = function(a1) -- Line: 220; upvalues: getScreenForRouteName (upval), u172 (val)
            return getScreenForRouteName(u172, a1)
        end,
        getActionCreators = function(a1, a2)
            -- Line: 224
            -- upvalues: Object (upval), getCustomActionCreators (val), StackActions (upval), invariant (upval)
            -- upvalues: NavigationActions (upval)
            return Object.assign(
                table.clone(getCustomActionCreators(a1, a2)),
                {
                    pop = function(a1, a2) -- Line: 226; upvalues: StackActions (upval), Object (upval)
                        return StackActions.pop(
                            Object.assign(
                                {n = a1},
                                a2 or {}
                            )
                        )
                    end,
                    popToTop = function(a1) -- Line: 229; upvalues: StackActions (upval)
                        return StackActions.popToTop(a1)
                    end,
                    push = function(a1, a2, a3) -- Line: 232; upvalues: StackActions (upval)
                        return StackActions.push({routeName = a1, params = a2, action = a3})
                    end,
                    replace = function(a1_2, a2, a3, a4)
                        -- Line: 239
                        -- upvalues: StackActions (upval), a1 (val), invariant (upval)
                        if type(a1_2) == "string" then
                            return StackActions.replace({
                                routeName = a1_2,
                                params = a2,
                                action = a3,
                                key = a1.key,
                                newKey = a4,
                            })
                        end

                        invariant(type(a1_2) == "table", "replaceWith must be a table or string")
                        invariant(a2 == nil, "params must not be provided to .replace() when specifying a table")
                        invariant(a3 == nil, "Child action must not be provided to .replace() when specifying a table")
                        invariant(a4 == nil, "newKey must not be provided to .replace() when specifying a table")

                        return StackActions.replace(a1_2)
                    end,
                    reset = function(a1, a2_2) -- Line: 257; upvalues: StackActions (upval), a2 (val)
                        local v1 = a2_2

                        if a2_2 == nil then
                            v1 = #a1
                        end

                        return StackActions.reset({actions = a1, index = v1, key = a2})
                    end,
                    dismiss = function() -- Line: 269; upvalues: NavigationActions (upval), a2 (val)
                        return NavigationActions.back({key = a2})
                    end,
                }
            )
        end,
        getStateForAction = function(a1, a2)
            -- Line: 277
            -- upvalues: getInitialState (val), StackActions (upval), NavigationActions (upval), u160 (val), u58 (upval)
            -- upvalues: StateUtils (upval), Object (upval), invariant (upval), Array (upval)
            -- upvalues: getParamsForRouteAndAction (val), KeyGenerator (upval)
            local None, None_2, action, action_2, action_3, assign_10, assign_17, assign_18, assign_2, assign_5,
                assign_6, assign_7, assign_8, assign_9, immediate, index, isTransitioning, isTransitioning_2, key,
                key_2, key_3, key_4, key_5, key_6, key_7, n, newKey, prune, replaceAndPrune, replaceAt, v1, v2, v3,
                v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16
            local dispatch = 0

            while true do
                if dispatch < 103 then
                    if dispatch < 53 then
                        if dispatch < 33 then
                            if dispatch < 9 then
                                if dispatch < 4 then
                                    if dispatch < 2 then
                                        if not (dispatch < 1) then
                                            return (getInitialState(a1))
                                        end

                                        dispatch = if a2 then 2 else 1
                                    elseif dispatch < 3 then
                                        v9 = a2.routes[a2.index]
                                        v10 = false
                                        dispatch = if a1.type ~= StackActions.Reset then 6 else 3
                                    else
                                        dispatch = if a1.key == nil then 5 else 4
                                    end
                                elseif dispatch < 6 then
                                    v10 = not (dispatch < 5)
                                    dispatch = 6
                                elseif dispatch < 7 then
                                    dispatch = if v10 then 17 else 7
                                elseif dispatch < 8 then
                                    dispatch = if a1.type == NavigationActions.Navigate then 17 else 8
                                else
                                    v10 = u160[v9.routeName]
                                    dispatch = if v10 == nil then 35 else 9
                                end
                            elseif dispatch < 13 then
                                if dispatch < 11 then
                                    if dispatch < 10 then
                                        dispatch = if v10 == u58 then 35 else 10
                                    else
                                        v11 = v10.getStateForAction(a1, v9)
                                        dispatch = if v11 == nil then 35 else 11
                                    end
                                elseif dispatch < 12 then
                                    dispatch = if v11 == v9 then 35 else 12
                                else
                                    replaceAt = StateUtils.replaceAt
                                    key_3 = v9.key
                                    dispatch = if a1.type == NavigationActions.SetParams then
                                        14
                                    else
                                        13
                                end
                            elseif dispatch < 15 then
                                v16 = not (dispatch < 14)
                                dispatch = 15
                            elseif dispatch < 17 then
                                return replaceAt(a2, key_3, v11, v16)
                            elseif dispatch < 18 then
                                dispatch = if a1.type ~= NavigationActions.Navigate then 35 else 18
                            else
                                local dispatchExit = nil
                                v1 = a2

                                for i9 = #a2.routes, 1, -1 do
                                    local dispatch2 = 19

                                    while true do
                                        if dispatch2 < 26 then
                                            if dispatch2 < 22 then
                                                if dispatch2 < 20 then
                                                    v13 = v1.routes[i9]
                                                    v14 = u160[v13.routeName]
                                                    action = a1
                                                    dispatch2 = if a1.routeName ~= v13.routeName then
                                                        22
                                                    else
                                                        20
                                                elseif dispatch2 < 21 then
                                                    dispatch2 = if not a1.action then 22 else 21
                                                else
                                                    action = a1.action
                                                    dispatch2 = 22
                                                end
                                            elseif dispatch2 < 24 then
                                                if dispatch2 < 23 then
                                                    if v14 == nil then
                                                        break
                                                    else
                                                        dispatch2 = 23
                                                    end
                                                elseif v14 == u58 then
                                                    break
                                                else
                                                    dispatch2 = 24
                                                end
                                            elseif dispatch2 < 25 then
                                                v16 = v14.getStateForAction(action, v13)
                                                dispatch2 = if v16 == nil then 26 else 25
                                            elseif v16 == v13 then
                                                break
                                            else
                                                dispatch2 = 26
                                            end
                                        elseif not (dispatch2 < 29) then
                                            if not (dispatch2 < 31) then
                                                if not (dispatch2 < 32) then
                                                    isTransitioning = true
                                                    return Object.assign(
                                                        table.clone(v2),
                                                        {isTransitioning = isTransitioning}
                                                    )
                                                end

                                                isTransitioning = false

                                                return Object.assign(
                                                    table.clone(v2),
                                                    {isTransitioning = isTransitioning}
                                                )
                                            end

                                            if dispatch2 < 30 then
                                                v2 = replaceAndPrune(v1, key_4, v16 or v13)
                                                isTransitioning = v1.isTransitioning

                                                if v1.index == v2.index then
                                                    return Object.assign(
                                                        table.clone(v2),
                                                        {isTransitioning = isTransitioning}
                                                    )
                                                else
                                                    dispatch2 = 30
                                                end
                                            else
                                                dispatch2 = if a1.immediate ~= true then 32 else 31
                                            end
                                        elseif dispatch2 < 27 then
                                            replaceAndPrune = StateUtils.replaceAndPrune
                                            dispatch2 = if not v16 then 28 else 27
                                        else
                                            key_4 = if dispatch2 < 28 then v16.key else v13.key
                                            dispatch2 = 29
                                        end
                                    end

                                    if dispatchExit then
                                        break
                                    end
                                end

                                if not dispatchExit then end

                                dispatch = 35
                            end
                        elseif dispatch < 43 then
                            if dispatch < 38 then
                                if dispatch < 36 then
                                    if dispatch < 35 then
                                        return Object.assign(
                                            table.clone(v2),
                                            {isTransitioning = isTransitioning}
                                        )
                                    else
                                        v10 = true
                                        dispatch = if a1.type == NavigationActions.Navigate then
                                            39
                                        else
                                            36
                                    end
                                elseif dispatch < 37 then
                                    dispatch = if a1.type == StackActions.Push then 38 else 37
                                else
                                    v10 = false
                                    dispatch = 39
                                end
                            elseif dispatch < 40 then
                                if dispatch < 39 then
                                    v10 = true
                                    dispatch = 39
                                else
                                    dispatch = if not v10 then 77 else 40
                                end
                            elseif dispatch < 41 then
                                dispatch = if u160[a1.routeName] == nil then 77 else 41
                            elseif dispatch < 42 then
                                v10 = u160[a1.routeName]
                                v11 = invariant
                                v12 = true
                                dispatch = if a1.type ~= StackActions.Push then 45 else 42
                            else
                                dispatch = if a1.key == nil then 44 else 43
                            end
                        elseif dispatch < 48 then
                            if dispatch < 45 then
                                v12 = not (dispatch < 44)
                                dispatch = 45
                            elseif dispatch < 46 then
                                v11(v12, "StackRouter does not support key on the push action")

                                function v11(a1_2) -- Line: 349; upvalues: a1 (val)
                                    return a1_2.routeName == a1.routeName
                                end

                                dispatch = if not a1.key then 47 else 46
                            elseif dispatch < 47 then
                                function v11(a1_2) -- Line: 353; upvalues: a1 (val)
                                    return a1_2.key == a1.key
                                end

                                dispatch = 47
                            else
                                v12 = Array.findIndex(v1.routes, v11)
                                dispatch = if a1.type == StackActions.Push then 64 else 48
                            end
                        elseif dispatch < 50 then
                            dispatch = if dispatch < 49 then
                                if not (v12 > 0) then 64 else 49
                            else
                                if v1.index ~= v12 then 52 else 50
                        elseif dispatch < 51 then
                            dispatch = if a1.params then 52 else 51
                        elseif dispatch < 52 then
                            return nil
                        else
                            v13 = Array.slice(v1.routes, 1, v12 + 1)
                            dispatch = if not a1.params then 59 else 53
                        end
                    elseif dispatch < 71 then
                        if dispatch < 62 then
                            if dispatch < 57 then
                                if dispatch < 55 then
                                    if dispatch < 54 then
                                        v14 = v1.routes[v12]
                                        assign_2 = Object.assign
                                        v16 = table.clone(v14)
                                        v2 = {}
                                        dispatch = if a1.params ~= Object.None then 55 else 54
                                    else
                                        None = Object.None
                                        dispatch = 58
                                    end
                                elseif dispatch < 56 then
                                    dispatch = if v14.params then 57 else 56
                                else
                                    None = table.clone(a1.params)
                                    dispatch = 58
                                end
                            elseif dispatch < 59 then
                                if dispatch < 58 then
                                    None = Object.assign(table.clone(v14.params), a1.params)
                                    dispatch = 58
                                else
                                    v2.params = None
                                    v13[v12] = (assign_2(v16, v2))
                                    dispatch = 59
                                end
                            elseif dispatch < 60 then
                                isTransitioning_2 = v1.isTransitioning
                                dispatch = if v1.index == v12 then 63 else 60
                            elseif dispatch < 61 then
                                dispatch = if a1.immediate ~= true then 62 else 61
                            else
                                isTransitioning_2 = false
                                dispatch = 63
                            end
                        elseif dispatch < 66 then
                            if dispatch < 64 then
                                if not (dispatch < 63) then
                                    return Object.assign(
                                        table.clone(v1),
                                        {
                                            isTransitioning = isTransitioning_2,
                                            index = v12,
                                            routes = v13,
                                        }
                                    )
                                end

                                isTransitioning_2 = true
                                dispatch = 63
                            elseif dispatch < 65 then
                                dispatch = if v10 == u58 then 70 else 65
                            else
                                action_2 = a1.action
                                dispatch = if action_2 then 67 else 66
                            end
                        elseif dispatch < 68 then
                            if dispatch < 67 then
                                action_2 = NavigationActions.init({params = getParamsForRouteAndAction(a1.routeName, a1)})
                                dispatch = 67
                            else
                                assign_5 = Object.assign
                                v16 = {params = getParamsForRouteAndAction(a1.routeName, a1)}
                                v2 = v10.getStateForAction(action_2)
                                v3 = {routeName = a1.routeName}
                                key_5 = a1.key
                                dispatch = if key_5 then 69 else 68
                            end
                        elseif dispatch < 69 then
                            key_5 = KeyGenerator.generateKey()
                            dispatch = 69
                        elseif dispatch < 70 then
                            v3.key = key_5
                            v13 = assign_5(v16, v2, v3)
                            dispatch = 73
                        else
                            v14 = {
                                params = getParamsForRouteAndAction(a1.routeName, a1),
                                routeName = a1.routeName,
                            }
                            key_6 = a1.key
                            dispatch = if key_6 then 72 else 71
                        end
                    elseif dispatch < 80 then
                        if dispatch < 75 then
                            if dispatch < 73 then
                                if dispatch < 72 then
                                    key_6 = KeyGenerator.generateKey()
                                    dispatch = 72
                                else
                                    v14.key = key_6
                                    v13 = v14
                                    dispatch = 73
                                end
                            elseif dispatch < 74 then
                                assign_6 = Object.assign
                                v15 = StateUtils.push(v1, v13)
                                v16 = {}
                                dispatch = if a1.immediate ~= true then 75 else 74
                            else
                                v2 = false
                                dispatch = 76
                            end
                        elseif dispatch < 77 then
                            if not (dispatch < 76) then
                                v16.isTransitioning = v2
                                return assign_6(v15, v16)
                            end

                            v2 = true
                            dispatch = 76
                        elseif dispatch < 78 then
                            dispatch = if a1.type ~= StackActions.Push then 80 else 78
                        else
                            if not (dispatch < 79) then
                                return v1
                            end

                            dispatch = if u160[a1.routeName] ~= nil then 80 else 79
                        end
                    elseif dispatch < 85 then
                        if dispatch < 82 then
                            if dispatch < 81 then
                                v10 = true
                                dispatch = if a1.type == NavigationActions.Navigate then 84 else 81
                            else
                                dispatch = if a1.type == StackActions.Push then 83 else 82
                            end
                        elseif dispatch < 83 then
                            v10 = false
                            dispatch = 84
                        elseif dispatch < 84 then
                            v10 = true
                            dispatch = 84
                        else
                            dispatch = if not v10 then 100 else 85
                        end
                    elseif dispatch < 100 then
                        if not (dispatch < 98) then
                            v7.isTransitioning = v8
                            return assign_8(v6, v7)
                        end

                        v10 = u160
                        v11 = nil
                        v12 = nil
                        local dispatchExit2 = nil

                        for i10 in v10, v11, v12 do
                            local dispatch3 = 86

                            while true do
                                if dispatch3 < 92 then
                                    if dispatch3 < 89 then
                                        if dispatch3 < 87 then
                                            v15 = u160[i10]

                                            if v15 == nil then
                                                break
                                            else
                                                dispatch3 = 87
                                            end
                                        elseif not (dispatch3 < 88) then
                                            v16 = v15.getStateForAction(NavigationActions.init())
                                            v2 = v15.getStateForAction(a1, v16)
                                            v3 = nil
                                            dispatch3 = if v2 ~= nil then 90 else 89
                                        elseif v15 == u58 then
                                            break
                                        else
                                            dispatch3 = 88
                                        end
                                    elseif dispatch3 < 90 then
                                        v3 = v16
                                        dispatch3 = 92
                                    elseif dispatch3 < 91 then
                                        dispatch3 = if v2 == v16 then 92 else 91
                                    else
                                        v3 = v2
                                        dispatch3 = 92
                                    end
                                elseif not (dispatch3 < 95) then
                                    if not (dispatch3 < 96) then
                                        if not (dispatch3 < 97) then
                                            v8 = true
                                            v7.isTransitioning = v8

                                            return assign_8(v6, v7)
                                        end

                                        v8 = false
                                        v7.isTransitioning = v8

                                        return assign_8(v6, v7)
                                    end

                                    v6.key = key_7
                                    v4 = assign_7(v5, v6)
                                    assign_8 = Object.assign
                                    v6 = StateUtils.push(v1, v4)
                                    v7 = {}
                                    dispatch3 = if a1.immediate ~= true then 97 else 96
                                elseif dispatch3 < 93 then
                                    if not v3 then
                                        break
                                    else
                                        dispatch3 = 93
                                    end
                                elseif dispatch3 < 94 then
                                    assign_7 = Object.assign
                                    v5 = table.clone(v3)
                                    v6 = {routeName = i10}
                                    key_7 = a1.key
                                    dispatch3 = if key_7 then 95 else 94
                                else
                                    key_7 = KeyGenerator.generateKey()
                                    dispatch3 = 95
                                end
                            end

                            if dispatchExit2 then
                                break
                            end
                        end

                        if not dispatchExit2 then end

                        dispatch = 100
                    else
                        dispatch = if dispatch < 101 then
                            if a1.type ~= StackActions.PopToTop then 110 else 101
                        else
                            if dispatch < 102 then
                                if not a1.key then 104 else 102
                            else
                                if v1.key == a1.key then 104 else 103
                    end
                elseif dispatch < 140 then
                    if dispatch < 121 then
                        if dispatch < 112 then
                            if dispatch < 107 then
                                if dispatch < 105 then
                                    if dispatch < 104 then
                                        return v1
                                    else
                                        dispatch = if not (1 < v1.index) then 109 else 105
                                    end
                                elseif dispatch < 106 then
                                    assign_9 = Object.assign
                                    v11 = table.clone(v1)
                                    v12 = {index = 1}
                                    dispatch = if a1.immediate ~= true then 107 else 106
                                else
                                    v13 = false
                                    dispatch = 108
                                end
                            elseif dispatch < 109 then
                                if not (dispatch < 108) then
                                    v12.isTransitioning = v13
                                    v12.routes = {v1.routes[1]}

                                    return assign_9(v11, v12)
                                end

                                v13 = true
                                dispatch = 108
                            elseif dispatch < 110 then
                                return v1
                            else
                                dispatch = if dispatch < 111 then
                                    if a1.type ~= StackActions.Replace then 124 else 111
                                else
                                    if a1.key ~= nil then 114 else 112
                            end
                        elseif dispatch < 116 then
                            if dispatch < 114 then
                                if dispatch < 113 then
                                    dispatch = if not (#v1.routes > 0) then 114 else 113
                                else
                                    v10 = #v1.routes
                                    dispatch = 115
                                end
                            elseif dispatch < 115 then
                                v10 = Array.findIndex(
                                    v1.routes,
                                    function(a1_2) -- Line: 496; upvalues: a1 (val)
                                        return a1_2.key == a1.key
                                    end
                                )
                                dispatch = 115
                            else
                                dispatch = if not (v10 > 0) then 124 else 116
                            end
                        elseif dispatch < 118 then
                            if dispatch < 117 then
                                v11 = u160[a1.routeName]
                                v12 = {}
                                dispatch = if v11 == nil then 121 else 117
                            else
                                dispatch = if v11 == u58 then 121 else 118
                            end
                        elseif dispatch < 119 then
                            action_3 = a1.action
                            dispatch = if action_3 then 120 else 119
                        elseif dispatch < 120 then
                            action_3 = NavigationActions.init({params = getParamsForRouteAndAction(a1.routeName, a1)})
                            dispatch = 120
                        else
                            v12 = v11.getStateForAction(action_3)
                            dispatch = 121
                        end
                    elseif dispatch < 130 then
                        if dispatch < 125 then
                            if dispatch < 123 then
                                if dispatch < 122 then
                                    v13 = table.clone(v1.routes)
                                    assign_10 = Object.assign
                                    v15 = {params = getParamsForRouteAndAction(a1.routeName, a1)}
                                    v2 = {routeName = a1.routeName}
                                    newKey = a1.newKey
                                    dispatch = if newKey then 123 else 122
                                else
                                    newKey = KeyGenerator.generateKey()
                                    dispatch = 123
                                end
                            elseif dispatch < 124 then
                                v2.key = newKey
                                v13[v10] = (assign_10(v15, v12, v2))

                                return Object.assign(
                                    table.clone(v1),
                                    {routes = v13}
                                )
                            else
                                dispatch = if a1.type ~= StackActions.CompleteTransition then
                                    130
                                else
                                    125
                            end
                        elseif dispatch < 127 then
                            dispatch = if dispatch < 126 then
                                if a1.key == nil then 127 else 126
                            else
                                if a1.key ~= v1.key then 130 else 127
                        elseif dispatch < 128 then
                            dispatch = if a1.toChildKey ~= v1.routes[v1.index].key then
                                130
                            else
                                128
                        else
                            if not (dispatch < 129) then
                                return Object.assign(
                                    table.clone(v1),
                                    {isTransitioning = false}
                                )
                            end

                            dispatch = if not v1.isTransitioning then 130 else 129
                        end
                    elseif dispatch < 135 then
                        if dispatch < 132 then
                            if dispatch < 131 then
                                dispatch = if a1.type ~= NavigationActions.SetParams then 142 else 131
                            else
                                key = a1.key
                                v11 = Array.findIndex(
                                    v1.routes,
                                    function(a1) -- Line: 545; upvalues: key (val)
                                        return a1.key == key
                                    end
                                )
                                dispatch = if not (v11 > 0) then 142 else 132
                            end
                        elseif dispatch < 133 then
                            v12 = v1.routes[v11]
                            None_2 = Object.None
                            dispatch = if a1.params == Object.None then 141 else 133
                        else
                            dispatch = if dispatch < 134 then
                                if not v12.params then 136 else 134
                            else
                                if not a1.params then 136 else 135
                        end
                    elseif dispatch < 137 then
                        if dispatch < 136 then
                            None_2 = Object.assign(table.clone(v12.params), a1.params)
                            dispatch = 141
                        else
                            dispatch = if not v12.params then 138 else 137
                        end
                    elseif dispatch < 138 then
                        None_2 = table.clone(v12.params)
                        dispatch = 141
                    elseif dispatch < 139 then
                        dispatch = if not a1.params then 140 else 139
                    else
                        None_2 = table.clone(a1.params)
                        dispatch = 141
                    end
                elseif dispatch < 159 then
                    if dispatch < 149 then
                        if dispatch < 144 then
                            if dispatch < 142 then
                                if not (dispatch < 141) then
                                    v14 = table.clone(v1.routes)
                                    v14[v11] = (Object.assign(
                                        table.clone(v12),
                                        {params = None_2}
                                    ))

                                    return Object.assign(
                                        table.clone(v1),
                                        {routes = v14}
                                    )
                                end

                                None_2 = {}
                                dispatch = 141
                            else
                                dispatch = if dispatch < 143 then
                                    if a1.type ~= StackActions.Reset then 150 else 143
                                else
                                    if a1.key == nil then 146 else 144
                            end
                        elseif dispatch < 146 then
                            if not (dispatch < 145) then
                                return v1
                            end

                            dispatch = if a1.key == v1.key then 146 else 145
                        elseif dispatch < 147 then
                            dispatch = if not a1.actions then 148 else 147
                        else
                            v10 = if dispatch < 148 then
                                Array.map(
                                    a1.actions,
                                    function(a1)
                                        -- Line: 576
                                        -- upvalues: u160 (upval), u58 (upval), NavigationActions (upval)
                                        -- upvalues: getParamsForRouteAndAction (upval), Object (upval)
                                        -- upvalues: KeyGenerator (upval)
                                        local v1 = u160[a1.routeName]
                                        local v2 = {}

                                        if v1 ~= nil and v1 ~= u58 then
                                            v2 = v1.getStateForAction(
                                                a1.action
                                                    or NavigationActions.init({params = getParamsForRouteAndAction(a1.routeName, a1)})
                                            )
                                        end

                                        local assign = Object.assign
                                        local v3 = {
                                            params = getParamsForRouteAndAction(a1.routeName, a1),
                                        }
                                        local v4 = {routeName = a1.routeName}
                                        local key = a1.key or KeyGenerator.generateKey()
                                        v4.key = key

                                        return assign(v3, v2, v4)
                                    end
                                )
                            else
                                {}
                            dispatch = 149
                        end
                    elseif dispatch < 154 then
                        if dispatch < 151 then
                            if dispatch < 150 then
                                return Object.assign(
                                    table.clone(v1),
                                    {routes = v10, index = a1.index}
                                )
                            else
                                dispatch = if a1.type == NavigationActions.Back then 152 else 151
                            end
                        elseif dispatch < 152 then
                            dispatch = if a1.type ~= StackActions.Pop then 172 else 152
                        elseif dispatch < 153 then
                            key_2 = a1.key
                            n = a1.n
                            immediate = a1.immediate
                            prune = a1.prune
                            dispatch = if a1.type ~= StackActions.Pop then 162 else 153
                        else
                            dispatch = if prune ~= false then 162 else 154
                        end
                    elseif dispatch < 156 then
                        if dispatch < 155 then
                            dispatch = if not key_2 then 162 else 155
                        else
                            v14 = Array.findIndex(
                                v1.routes,
                                function(a1) -- Line: 617; upvalues: key_2 (val)
                                    return a1.key == key_2
                                end
                            )
                            dispatch = if not (v14 > 0) then 172 else 156
                        end
                    elseif dispatch < 157 then
                        v15 = math.max(v14 - (n or 1), 1)
                        v16 = Array.concat(Array.slice(v1.routes, 1, v15 + 1), Array.slice(v1.routes, v14 + 1))
                        dispatch = if not (#v16 > 0) then 172 else 157
                    elseif dispatch < 158 then
                        assign_17 = Object.assign
                        v3 = table.clone(v1)
                        v4 = {routes = v16, index = #v16}
                        dispatch = if immediate ~= true then 159 else 158
                    else
                        v5 = false
                        dispatch = 160
                    end
                elseif dispatch < 169 then
                    if dispatch < 164 then
                        if dispatch < 162 then
                            if not (dispatch < 160) then
                                v4.isTransitioning = v5
                                return assign_17(v3, v4)
                            end

                            v5 = true
                            dispatch = 160
                        elseif dispatch < 163 then
                            index = v1.index
                            dispatch = if a1.type ~= StackActions.Pop then 165 else 163
                        else
                            dispatch = if n == nil then 165 else 164
                        end
                    elseif dispatch < 166 then
                        if dispatch < 165 then
                            index = math.max(2, v1.index - n + 1)
                            dispatch = 167
                        else
                            dispatch = if not key_2 then 167 else 166
                        end
                    elseif dispatch < 167 then
                        index = Array.findIndex(
                            v1.routes,
                            function(a1) -- Line: 642; upvalues: key_2 (val)
                                return a1.key == key_2
                            end
                        )
                        dispatch = 167
                    elseif dispatch < 168 then
                        dispatch = if not (index > 1) then 172 else 168
                    else
                        assign_18 = Object.assign
                        v16 = table.clone(v1)
                        v2 = {
                            routes = Array.slice(v1.routes, 1, index),
                            index = index - 1,
                        }
                        dispatch = if immediate ~= true then 170 else 169
                    end
                elseif not (dispatch < 174) then
                    if not (dispatch < 182) then
                        if dispatch < 184 or not (dispatch < 186) then
                            return v1
                        end

                        return StateUtils.replaceAt(v1, v14.key, v16, a1.preserveFocus)
                    end

                    if dispatch < 175 then
                        v10 = nil
                        dispatch = 175
                    else
                        local dispatchExit3 = nil

                        for i11 = #v1.routes, 1, -1 do
                            local dispatch4 = 176

                            while true do
                                if dispatch4 < 179 then
                                    if dispatch4 < 177 then
                                        v14 = v1.routes[i11]

                                        if v14.key == v9.key then
                                            break
                                        else
                                            dispatch4 = 177
                                        end
                                    elseif dispatch4 < 178 then
                                        dispatch4 = if v10 == 1 then 179 else 178
                                    elseif v14.key ~= a1.key then
                                        break
                                    else
                                        dispatch4 = 179
                                    end
                                elseif not (dispatch4 < 181) then
                                    if not (dispatch4 < 183) then
                                        if v16 ~= v14 then
                                            return StateUtils.replaceAt(v1, v14.key, v16, a1.preserveFocus)
                                        end

                                        break
                                    end

                                    v16 = v15.getStateForAction(a1, v14)

                                    if v16 == nil then
                                        return v1
                                    end

                                    dispatch4 = 183
                                elseif dispatch4 < 180 then
                                    v15 = u160[v14.routeName]

                                    if v15 == nil then
                                        break
                                    else
                                        dispatch4 = 180
                                    end
                                elseif v15 == u58 then
                                    break
                                else
                                    dispatch4 = 181
                                end
                            end

                            if dispatchExit3 then
                                break
                            end
                        end

                        if not dispatchExit3 then end

                        dispatch = 186
                    end
                elseif dispatch < 171 then
                    v3 = not (dispatch < 170)
                    dispatch = 171
                elseif dispatch < 172 then
                    v2.isTransitioning = v3
                    return assign_18(v16, v2)
                elseif dispatch < 173 then
                    dispatch = if not a1.key then 174 else 173
                else
                    v10 = StateUtils.indexOf(v1, a1.key)
                    dispatch = 175
                end
            end
        end,
        getPathAndParamsForState = function(a1) -- Line: 696; upvalues: getPathAndParamsForRoute (val)
            return getPathAndParamsForRoute(a1.routes[a1.index])
        end,
        getActionForPathAndParams = function(a1, a2) -- Line: 701; upvalues: getActionForPathAndParams (val)
            return getActionForPathAndParams(a1, a2)
        end,
        getScreenOptions = createConfigGetter(u172, u168.defaultNavigationOptions),
    }
end