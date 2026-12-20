-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Navigation.Navigation.useStackScreens
-- Decompile time: 12.63 ms

local RouteViewStatesReducer
local Parent = script.Parent.Parent
local React = require(Parent.React)
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local StackActions = (require(Parent.RoactNavigation)).StackActions
local FFlagLuaAppDerivedStackAndSwitchState = (require(Parent.SharedFlags)).FFlagLuaAppDerivedStackAndSwitchState
local ViewState = require(script.Parent.ViewState)

require(script.Parent.types)

function RouteViewStatesReducer(a1, a2)
    -- Line: 73
    -- upvalues: Array (val), RouteViewStatesReducer (val), ViewState (val), Object (val)
    -- types: a1: table, a2: table
    local v1
    local v2 = Array.findIndex(
        a1,
        function(a1) -- Line: 74; upvalues: a2 (val)
            return a1.descriptor.key == a2.key
        end
    )

    if a2.type == "SetCurrent" then
        for i, j in a2.navigationState.routes do
            a1 = RouteViewStatesReducer(
                a1,
                {
                    type = "SetOpening",
                    key = j.key,
                    descriptor = a2.descriptors[j.key],
                }
            )
        end

        local v3 = nil
        local v4 = nil

        for k, n in a1, v3, v4 do
            if not (a2.descriptors[n.descriptor.key] ~= nil) then
                a1 = RouteViewStatesReducer(
                    a1,
                    {type = "SetClosing", key = n.descriptor.key}
                )
            end
        end

        return a1
    end

    if a2.type == "SetOpening" then
        if v2 == -1 then
            v1 = table.clone(a1)
            table.insert(
                v1,
                {viewState = ViewState.Opening, descriptor = a2.descriptor}
            )

            return v1
        end

        if a1[v2].viewState == ViewState.Closing then
            v1 = table.clone(a1)
            v1[v2] = (Object.assign(
                {},
                v1[v2],
                {viewState = ViewState.Opening, descriptor = a2.descriptor}
            ))

            return v1
        end

        if a1[v2].descriptor == a2.descriptor then
            return a1
        end

        v1 = table.clone(a1)
        v1[v2] = (Object.assign(
            {},
            v1[v2],
            {descriptor = a2.descriptor}
        ))

        return v1
    end

    if a2.type == "SetOpened" then
        if v2 ~= -1 and a1[v2].viewState == ViewState.Opening then
            v1 = table.clone(a1)
            v1[v2] = (Object.assign(
                {},
                v1[v2],
                {viewState = ViewState.Opened}
            ))

            return v1
        end

        return a1
    end

    if a2.type == "SetClosing" then
        if v2 ~= -1 and a1[v2].viewState ~= ViewState.Closing then
            v1 = table.clone(a1)
            v1[v2] = (Object.assign(
                {},
                v1[v2],
                {viewState = ViewState.Closing}
            ))

            return v1
        end

        return a1
    end

    if a2.type == "SetClosed" and v2 ~= -1 and a1[v2].viewState == ViewState.Closing then
        a1 = table.clone(a1)
        table.remove(a1, v2)
    end

    return a1
end

return function(a1)
    -- Line: 147
    -- upvalues: React (val), RouteViewStatesReducer (val), FFlagLuaAppDerivedStackAndSwitchState (val)
    -- upvalues: StackActions (val), Array (val), Object (val)
    -- types: a1: table
    local v1
    local navigation = a1.navigation
    local state = navigation.state
    local descriptors = a1.descriptors
    local u8, u9 = React.useReducer(
        RouteViewStatesReducer,
        {}
    )

    if not FFlagLuaAppDerivedStackAndSwitchState then
        v1 = {state, descriptors}
        React.useLayoutEffect(
            function() -- Line: 166; upvalues: u9 (val), state (val), descriptors (val)
                u9({type = "SetCurrent", navigationState = state, descriptors = descriptors})
            end,
            v1
        )
    else
        v1 = {state, descriptors}
        React.useMemo(
            function() -- Line: 158; upvalues: u9 (val), state (val), descriptors (val)
                u9({type = "SetCurrent", navigationState = state, descriptors = descriptors})
            end,
            v1
        )
    end

    v1 = {navigation}
    local u31 = React.useCallback(
        function(a1) -- Line: 175; upvalues: navigation (val), StackActions (upval); types: a1: string
            if navigation.state.isTransitioning then
                navigation.dispatch(
                    StackActions.completeTransition({key = navigation.state.key, toChildKey = a1})
                )
            end
        end,
        v1
    )
    local v2 = {u31}
    local u38 = React.useCallback(
        function(a1) -- Line: 184; upvalues: u9 (val), u31 (val); types: a1: table
            u9({type = "SetOpened", key = a1.descriptor.key})
            u31(a1.descriptor.key)
        end,
        v2
    )
    local u43 = React.useCallback(
        function(a1) -- Line: 192; upvalues: u9 (val); types: a1: table
            u9({type = "SetClosed", key = a1.descriptor.key})
        end,
        {}
    )

    return (React.useMemo(
        function() -- Line: 199; upvalues: Array (upval), u8 (val), Object (upval), u38 (val), u43 (val)
            return Array.map(
                u8,
                function(a1) -- Line: 200; upvalues: Object (upval), u38 (upval), u43 (upval); types: a1: table
                    return Object.assign(
                        {},
                        a1,
                        {
                            setOpened = function() -- Line: 202; upvalues: u38 (upval), a1 (val)
                                u38(a1)
                            end,
                            setClosed = function() -- Line: 205; upvalues: u43 (upval), a1 (val)
                                u43(a1)
                            end,
                        }
                    )
                end
            )
        end,
        {u8, u38, u43}
    ))
end