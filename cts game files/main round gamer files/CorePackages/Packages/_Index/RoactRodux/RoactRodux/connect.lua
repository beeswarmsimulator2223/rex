-- Script path: game:GetService("CorePackages").Packages._Index.RoactRodux.RoactRodux.connect
-- Decompile time: 7.10 ms

local Roact = require(script.Parent.Parent.Roact)
local shallowEqual = require(script.Parent.shallowEqual)
local join = require(script.Parent.join)
local StoreContext = require(script.Parent.StoreContext)

local function formatMessage(a1, a2) -- Line: 9
    return (table.concat(a1, "\n")):format(
        (unpack(
            a2 or {}
        ))
    )
end

local function noop() -- Line: 13
    return nil
end

local function makeStateUpdater(a1) -- Line: 26; upvalues: join (val)
    return function(a1_2, a2, a3) -- Line: 27; upvalues: a1 (val), join (upval)
        if a3 == nil then
            a3 = a2.mapStateToProps(a1:getState(), a1_2)
        end

        return {mappedStoreState = a3, propsForChild = join(a1_2, a3, a2.mappedStoreDispatch)}
    end
end

return function(a1, a2)
    -- Line: 50
    -- upvalues: noop (val), Roact (val), join (val), shallowEqual (val), StoreContext (val)
    local u3 = debug.traceback()

    if a1 == nil then
        a1 = noop
    else
        assert(typeof(a1) == "function", "mapStateToProps must be a function or nil!")
    end

    local u18 = typeof(a2)

    if a2 == nil then
        a2 = noop
    else
        local v1 = true

        if u18 ~= "function" then
            v1 = u18 == "table"
        end

        assert(v1, "mapDispatchToProps must be a function, table, or nil!")
    end

    return function(a1_2)
        -- Line: 69
        -- upvalues: u3 (val), Roact (upval), a1 (ref), u18 (val), a2 (ref), join (upval), shallowEqual (upval)
        -- upvalues: StoreContext (upval)
        if a1_2 == nil then
            error(
                (table.concat(
                    {
                        "connect returns a function that must be passed a component.",
                        "Check the connection at:",
                        "%s",
                    },
                    "\n"
                )):format(
                    (unpack(
                        {u3} or {}
                    ))
                ),
                2
            )
        end

        local v1 = ("RoduxConnection(%s)"):format((tostring(a1_2)))
        local u39 = Roact.Component:extend(v1)

        function u39.getDerivedStateFromProps(a1, a2) -- Line: 86
            if a2.stateUpdater ~= nil then
                return a2.stateUpdater(a1.innerProps, a2)
            end
        end

        function u39.init(a1_3, a2_2)
            -- Line: 92
            -- upvalues: a1_2 (val), a1 (upval), u18 (upval), a2 (upval), join (upval)
            local v1, v2
            a1_3.store = a2_2.store

            if a1_3.store == nil then
                v1 = {(tostring(a1_2))}
                error(
                    ((table.concat(
                        {
                            "Cannot initialize Roact-Rodux connection without being a descendent of StoreProvider!",
                            "Tried to wrap component %q",
                            "Make sure there is a StoreProvider above this component in the tree.",
                        },
                        "\n"
                    )):format(
                        (unpack(
                            v1 or {}
                        ))
                    ))
                )
            end

            local v3 = a1_3.store:getState()
            local v4 = a1
            v1 = v4(v3, a1_3.props.innerProps)

            if typeof(v1) == "function" then
                v1 = v1(v3, a1_3.props.innerProps)
            end

            if v1 ~= nil and typeof(v1) ~= "table" then
                v2 = {tostring(v1), (typeof(v1))}
                error(
                    ((table.concat(
                        {
                            "mapStateToProps must either return a table, or return another function that returns a table.",
                            "Instead, it returned %q, which is of type %s.",
                        },
                        "\n"
                    )):format(
                        (unpack(
                            v2 or {}
                        ))
                    ))
                )
            end

            local function dispatch(...) -- Line: 133; upvalues: a1_3 (val)
                return a1_3.store:dispatch(...)
            end

            local v5 = nil

            if u18 == "table" then
                v5 = {}

                for k, v in pairs(a2) do
                    assert(typeof(v) == "function", "mapDispatchToProps must contain function values")

                    v5[k] = function(...) -- Line: 144; upvalues: dispatch (val), v (val)
                        dispatch(v(...))
                    end
                end
            elseif u18 == "function" then
                v5 = a2(dispatch)
            end

            local store = a1_3.store

            function v2(a1, a2, a3) -- Line: 27; upvalues: store (val), join (upval)
                if a3 == nil then
                    a3 = a2.mapStateToProps(store:getState(), a1)
                end

                return {
                    mappedStoreState = a3,
                    propsForChild = join(a1, a3, a2.mappedStoreDispatch),
                }
            end

            a1_3.state = {stateUpdater = v2, mapStateToProps = v4, mappedStoreDispatch = v5}

            for k2, i in pairs((v2(a1_3.props.innerProps, a1_3.state, v1))) do
                a1_3.state[k2] = i
            end
        end

        function u39.didMount(a1) -- Line: 179; upvalues: shallowEqual (upval)
            local u5 = a1.store:getState()
            a1:setState(function(a1, a2) -- Line: 181; upvalues: u5 (val), shallowEqual (upval)
                local v1 = a1.mapStateToProps(u5, a2.innerProps)

                if shallowEqual(v1, a1.mappedStoreState) then
                    return nil
                end

                return a1.stateUpdater(a2.innerProps, a1, v1)
            end)

            a1.storeChangedConnection = a1.store.changed:connect(function(a1_2)
                -- Line: 180
                -- upvalues: a1 (val), shallowEqual (upval)
                a1:setState(function(a1, a2) -- Line: 181; upvalues: a1_2 (val), shallowEqual (upval)
                    local v1 = a1.mapStateToProps(a1_2, a2.innerProps)

                    if shallowEqual(v1, a1.mappedStoreState) then
                        return nil
                    end

                    return a1.stateUpdater(a2.innerProps, a1, v1)
                end)
            end)
        end

        function u39.willUnmount(a1) -- Line: 203
            if a1.storeChangedConnection then
                a1.storeChangedConnection:disconnect()

                a1.storeChangedConnection = nil
            end
        end

        function u39.render(a1) -- Line: 210; upvalues: Roact (upval), a1_2 (val)
            return Roact.createElement(a1_2, a1.state.propsForChild)
        end

        local v2 = Roact.Component:extend(v1)

        function v2.render(a1) -- Line: 216; upvalues: Roact (upval), StoreContext (upval), u39 (val)
            return Roact.createElement(
                StoreContext.Consumer,
                {
                    render = function(a1_2) -- Line: 218; upvalues: Roact (upval), u39 (upval), a1 (val)
                        return Roact.createElement(
                            u39,
                            {innerProps = a1.props, store = a1_2}
                        )
                    end,
                }
            )
        end

        return v2
    end
end