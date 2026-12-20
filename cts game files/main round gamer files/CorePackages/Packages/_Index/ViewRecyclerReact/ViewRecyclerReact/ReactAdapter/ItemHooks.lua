-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.ItemHooks
-- Decompile time: 25.65 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local React = require(ViewRecyclerReact.Parent.React)
local RecyclableViewContext = require(ViewRecyclerReact.ReactAdapter.Private.RecyclableViewContext)
local Signals = require(ViewRecyclerReact.Parent.Signals)
local v1 = {}

local function initialize(a1) -- Line: 38
    if type(a1) == "function" then
        return (a1())
    end

    return a1
end

local function useRecyclableViewContext() -- Line: 42; upvalues: React (val), RecyclableViewContext (val)
    local v1 = React.useContext(RecyclableViewContext)
    assert(type(v1) == "table", "Recycling hooks must be called within a Recyclable view")

    return v1
end

function v1.useRecyclingItem() -- Line: 48; upvalues: React (val), RecyclableViewContext (val)
    local v1 = React.useContext(RecyclableViewContext)
    assert(type(v1) == "table", "Recycling hooks must be called within a Recyclable view")

    return v1.itemSignal
end

function v1.useRecyclingAssignment() -- Line: 52; upvalues: React (val), RecyclableViewContext (val)
    local v1 = React.useContext(RecyclableViewContext)
    assert(type(v1) == "table", "Recycling hooks must be called within a Recyclable view")

    return v1.assignmentSignal
end

function v1.useRecyclingIndex() -- Line: 56; upvalues: React (val), RecyclableViewContext (val)
    local v1 = React.useContext(RecyclableViewContext)
    assert(type(v1) == "table", "Recycling hooks must be called within a Recyclable view")

    return v1.indexSignal
end

local function sameValues(a1, a2) -- Line: 60; types: a1: table, a2: table
    if #a1 ~= #a2 then
        return false
    end

    for i, j in a2 do
        if a1[i] ~= j then
            return false
        end
    end

    return true
end

local useRecyclingDependencies = nil
local readValues = nil
local useRecyclingToken = nil

if not FFlagViewRecyclerReact084 then
    function useRecyclingToken(a1)
        -- Line: 93
        -- upvalues: React (val), RecyclableViewContext (val), Signals (val)
        -- types: a1: table?
        local v1 = React.useContext(RecyclableViewContext)
        assert(type(v1) == "table", "Recycling hooks must be called within a Recyclable view")

        local itemKeySignal = v1.itemKeySignal
        local u24 = table.create(
            #(a1 or {}) + 1
        )
        u24[1] = itemKeySignal

        if a1 ~= nil then
            for i, j in a1 do
                table.insert(u24, j)
            end
        end

        local u45 = table.create(#u24)
        local v2 = nil

        for k, n in u24, nil, v2 do
            u45[k] = (n(false))
        end

        local v3, u61 = React.useState(function() -- Line: 107; upvalues: u45 (val)
            return {token = {}, values = u45}
        end)
        local values = v3.values

        if #values == #u45 then
            for m, i5 in u45 do
                if values[m] ~= i5 then
                    if true then
                        u61({token = {}, values = u45})
                    end

                    React.useLayoutEffect(
                        function() -- Line: 121; upvalues: Signals (upval), u24 (val), u61 (val)
                            return Signals.createEffect(function(a1) -- Line: 122; upvalues: u24 (upval), u61 (upval)
                                local u4 = table.create(#u24)

                                for i, j in u24 do
                                    u4[i] = (j(a1))
                                end

                                u61(function(a1) -- Line: 127; upvalues: u4 (val)
                                    local v1
                                    local values = a1.values

                                    if #values == #u4 then
                                        for i, j in u4 do
                                            if values[i] ~= j then
                                                if false then
                                                    return a1
                                                end

                                                return {token = {}, values = u4}
                                            end
                                        end

                                        v1 = true
                                    else
                                        v1 = false
                                    end

                                    if v1 then
                                        return a1
                                    end

                                    return {token = {}, values = u4}
                                end)
                            end)
                        end,
                        u24
                    )

                    return v3.token
                end
            end

            v2 = true
        else
            v2 = false
        end

        if not v2 then
            u61({token = {}, values = u45})
        end

        React.useLayoutEffect(
            function() -- Line: 121; upvalues: Signals (upval), u24 (val), u61 (val)
                return Signals.createEffect(function(a1) -- Line: 122; upvalues: u24 (upval), u61 (upval)
                    local u4 = table.create(#u24)

                    for i, j in u24 do
                        u4[i] = (j(a1))
                    end

                    u61(function(a1) -- Line: 127; upvalues: u4 (val)
                        local v1
                        local values = a1.values

                        if #values == #u4 then
                            for i, j in u4 do
                                if values[i] ~= j then
                                    if false then
                                        return a1
                                    end

                                    return {token = {}, values = u4}
                                end
                            end

                            v1 = true
                        else
                            v1 = false
                        end

                        if v1 then
                            return a1
                        end

                        return {token = {}, values = u4}
                    end)
                end)
            end,
            u24
        )

        return v3.token
    end
else
    function useRecyclingDependencies(a1)
        -- Line: 74
        -- upvalues: React (val), RecyclableViewContext (val)
        -- types: a1: table?
        local v1 = table.create(
            #(a1 or {}) + 1
        )
        local v2 = React.useContext(RecyclableViewContext)

        assert(type(v2) == "table", "Recycling hooks must be called within a Recyclable view")

        v1[1] = v2.itemKeySignal

        if a1 ~= nil then
            for i, j in a1 do
                table.insert(v1, j)
            end
        end

        return v1
    end

    function readValues(a1, a2) -- Line: 85; types: a1: table
        local v1 = table.create(#a1)

        for i, j in a1 do
            v1[i] = (j(a2))
        end

        return v1
    end
end

function v1.useRecyclingState(a1, a2, a3)
    -- Line: 143
    -- upvalues: FFlagViewRecyclerReact084 (val), useRecyclingDependencies (ref), readValues (ref)
    -- upvalues: useRecyclingToken (ref), React (val), Signals (val)
    -- types: a2: table?, a3: function?
    local u111, u138, u146, u181, v1, v2, v3, v4, v5
    local u3 = nil
    local u4 = nil
    local token = nil

    if not FFlagViewRecyclerReact084 then
        token = useRecyclingToken(a2)
    else
        u3 = useRecyclingDependencies(a2)
        u4 = readValues(u3, false)
    end

    local v6, u27 = React.useState(function()
        -- Line: 155
        -- upvalues: FFlagViewRecyclerReact084 (upval), token (ref), u4 (ref), a1 (val)
        return {
            token = if not FFlagViewRecyclerReact084 then token else {},
            values = if not FFlagViewRecyclerReact084 then nil else u4,
            value = if type(a1) ~= "function" then a1 else a1(),
        }
    end)

    if not FFlagViewRecyclerReact084 then
        v4 = v6.token ~= token
    else
        local values = v6.values
        local v7 = u4

        if #values == #v7 then
            v1 = v7
            v2 = nil
            v3 = nil

            for i, j in v1, v2, v3 do
                if values[i] ~= j then
                    v4 = true

                    if v4 then
                        v4 = {
                            token = if not FFlagViewRecyclerReact084 then token else {},
                            values = if not FFlagViewRecyclerReact084 then nil else u4,
                        }
                        v5 = if type(a1) ~= "function" then a1 else a1()
                        v4.value = v5

                        u27(v4)
                    end

                    u111 = nil

                    if FFlagViewRecyclerReact084 then
                        u111 = React.useRef({initialState = a1, resetCallback = a3})
                        React.useLayoutEffect(function() -- Line: 178; upvalues: u111 (ref), a1 (val), a3 (val)
                            u111.current = {initialState = a1, resetCallback = a3}
                        end)

                        React.useLayoutEffect(
                            function()
                                -- Line: 181
                                -- upvalues: Signals (upval), readValues (upval), u3 (ref), u27 (val), u111 (ref)
                                return Signals.createEffect(function(a1)
                                    -- Line: 182
                                    -- upvalues: readValues (upval), u3 (upval), u27 (upval), u111 (upval)
                                    local u4 = readValues(u3, a1)
                                    u27(function(a1) -- Line: 184; upvalues: u4 (val), u111 (upval)
                                        local initialState, v1
                                        local values = a1.values

                                        if #values == #u4 then
                                            for i, j in u4 do
                                                if values[i] ~= j then
                                                    if false then
                                                        return a1
                                                    end

                                                    v1 = {token = {}, values = u4}
                                                    initialState = u111.current.initialState
                                                    v1.value = if type(initialState) ~= "function" then
                                                        initialState
                                                    else
                                                        initialState()

                                                    return v1
                                                end
                                            end

                                            v1 = true
                                        else
                                            v1 = false
                                        end

                                        if v1 then
                                            return a1
                                        end

                                        v1 = {token = {}, values = u4}
                                        initialState = u111.current.initialState
                                        v1.value = if type(initialState) ~= "function" then
                                            initialState
                                        else
                                            initialState()

                                        return v1
                                    end)
                                end)
                            end,
                            u3
                        )

                        token = v6.token
                    end

                    u138 = React.useRef(false)
                    u146 = nil

                    if not FFlagViewRecyclerReact084 then
                        u146 = React.useRef(a3)
                    end

                    v2 = {if not FFlagViewRecyclerReact084 then a3 else token}
                    React.useLayoutEffect(
                        function()
                            -- Line: 205
                            -- upvalues: FFlagViewRecyclerReact084 (upval), u138 (val), u111 (ref), u146 (ref), a3 (val)
                            if not FFlagViewRecyclerReact084 then
                                u146.current = a3
                                return
                            end

                            if not u138.current then
                                u138.current = true
                                return
                            end

                            local resetCallback = u111.current.resetCallback

                            if resetCallback == nil then
                                return
                            end

                            resetCallback()
                        end,
                        v2
                    )

                    u181 = nil

                    if not FFlagViewRecyclerReact084 then
                        v3 = {token}
                        React.useLayoutEffect(
                            function() -- Line: 222; upvalues: u138 (val), u146 (ref)
                                if not u138.current then
                                    u138.current = true
                                    return
                                end

                                local current = u146.current

                                if current == nil then
                                    return
                                end

                                current()
                            end,
                            v3
                        )

                        u181 = token
                    end

                    v3 = {if not FFlagViewRecyclerReact084 then u181 else token}
                    v1 = React.useCallback(
                        function(a1)
                            -- Line: 236
                            -- upvalues: u27 (val), FFlagViewRecyclerReact084 (upval), token (ref), u181 (ref)
                            u27(function(a1_2)
                                -- Line: 237
                                -- upvalues: FFlagViewRecyclerReact084 (upval), token (upval), u181 (upval), a1 (val)
                                if a1_2.token ~= (if not FFlagViewRecyclerReact084 then u181 else token) then
                                    return a1_2
                                end

                                local v1 = if type(a1) ~= "function" then a1 else a1(a1_2.value)

                                return {
                                    token = a1_2.token,
                                    values = if not FFlagViewRecyclerReact084 then nil else a1_2.values,
                                    value = v1,
                                }
                            end)
                        end,
                        v3
                    )

                    return v6.value, v1
                end
            end

            v5 = true
        else
            v5 = false
        end

        v4 = not v5
    end

    if v4 then
        v4 = {
            token = if not FFlagViewRecyclerReact084 then token else {},
            values = if not FFlagViewRecyclerReact084 then nil else u4,
        }
        v5 = if type(a1) ~= "function" then a1 else a1()
        v4.value = v5

        u27(v4)
    end

    u111 = nil

    if FFlagViewRecyclerReact084 then
        u111 = React.useRef({initialState = a1, resetCallback = a3})
        React.useLayoutEffect(function() -- Line: 178; upvalues: u111 (ref), a1 (val), a3 (val)
            u111.current = {initialState = a1, resetCallback = a3}
        end)

        React.useLayoutEffect(
            function() -- Line: 181; upvalues: Signals (upval), readValues (upval), u3 (ref), u27 (val), u111 (ref)
                return Signals.createEffect(function(a1)
                    -- Line: 182
                    -- upvalues: readValues (upval), u3 (upval), u27 (upval), u111 (upval)
                    local u4 = readValues(u3, a1)
                    u27(function(a1) -- Line: 184; upvalues: u4 (val), u111 (upval)
                        local initialState, v1
                        local values = a1.values

                        if #values == #u4 then
                            for i, j in u4 do
                                if values[i] ~= j then
                                    if false then
                                        return a1
                                    end

                                    v1 = {token = {}, values = u4}
                                    initialState = u111.current.initialState
                                    v1.value = if type(initialState) ~= "function" then
                                        initialState
                                    else
                                        initialState()

                                    return v1
                                end
                            end

                            v1 = true
                        else
                            v1 = false
                        end

                        if v1 then
                            return a1
                        end

                        v1 = {token = {}, values = u4}
                        initialState = u111.current.initialState
                        v1.value = if type(initialState) ~= "function" then
                            initialState
                        else
                            initialState()

                        return v1
                    end)
                end)
            end,
            u3
        )

        token = v6.token
    end

    u138 = React.useRef(false)
    u146 = nil

    if not FFlagViewRecyclerReact084 then
        u146 = React.useRef(a3)
    end

    v2 = {if not FFlagViewRecyclerReact084 then a3 else token}
    React.useLayoutEffect(
        function()
            -- Line: 205
            -- upvalues: FFlagViewRecyclerReact084 (upval), u138 (val), u111 (ref), u146 (ref), a3 (val)
            if not FFlagViewRecyclerReact084 then
                u146.current = a3
                return
            end

            if not u138.current then
                u138.current = true
                return
            end

            local resetCallback = u111.current.resetCallback

            if resetCallback == nil then
                return
            end

            resetCallback()
        end,
        v2
    )

    u181 = nil

    if not FFlagViewRecyclerReact084 then
        v3 = {token}
        React.useLayoutEffect(
            function() -- Line: 222; upvalues: u138 (val), u146 (ref)
                if not u138.current then
                    u138.current = true
                    return
                end

                local current = u146.current

                if current == nil then
                    return
                end

                current()
            end,
            v3
        )

        u181 = token
    end

    v3 = {if not FFlagViewRecyclerReact084 then u181 else token}
    v1 = React.useCallback(
        function(a1) -- Line: 236; upvalues: u27 (val), FFlagViewRecyclerReact084 (upval), token (ref), u181 (ref)
            u27(function(a1_2)
                -- Line: 237
                -- upvalues: FFlagViewRecyclerReact084 (upval), token (upval), u181 (upval), a1 (val)
                if a1_2.token ~= (if not FFlagViewRecyclerReact084 then u181 else token) then
                    return a1_2
                end

                local v1 = if type(a1) ~= "function" then a1 else a1(a1_2.value)

                return {
                    token = a1_2.token,
                    values = if not FFlagViewRecyclerReact084 then nil else a1_2.values,
                    value = v1,
                }
            end)
        end,
        v3
    )

    return v6.value, v1
end

function v1.useRecyclingSignal(a1, a2, a3)
    -- Line: 252
    -- upvalues: FFlagViewRecyclerReact084 (val), useRecyclingDependencies (ref), useRecyclingToken (ref), React (val)
    -- upvalues: Signals (val), readValues (ref)
    -- types: a2: table?, a3: function?
    local v1
    local u3 = nil
    local u13 = nil

    if not FFlagViewRecyclerReact084 then
        u13 = useRecyclingToken(a2)
    else
        u3 = useRecyclingDependencies(a2)
    end

    local u20 = React.useState(function()
        -- Line: 263
        -- upvalues: Signals (upval), a1 (val), FFlagViewRecyclerReact084 (upval), readValues (upval), u3 (ref)
        -- upvalues: u13 (ref)
        local v1, v2 = Signals.createSignal(if type(a1) ~= "function" then a1 else a1())
        return {
            getter = v1,
            setter = v2,
            values = if not FFlagViewRecyclerReact084 then nil else readValues(u3, false),
            unmounted = if not FFlagViewRecyclerReact084 then nil else false,
            committedToken = if not FFlagViewRecyclerReact084 then u13 else nil,
        }
    end)
    local u57 = nil

    if not FFlagViewRecyclerReact084 then
        local u50 = React.useRef(false)
        v1 = {u13}

        React.useLayoutEffect(
            function() -- Line: 303; upvalues: u50 (ref), u20 (val), u13 (ref), a1 (val), a3 (val)
                if not u50.current then
                    u50.current = true
                    return
                end

                u20.committedToken = u13
                u20.setter(if type(a1) ~= "function" then a1 else a1())

                if a3 == nil then
                    return
                end

                a3()
            end,
            v1
        )

        u57 = u13
    else
        local u30 = React.useRef({initialState = a1, resetCallback = a3})
        React.useLayoutEffect(function() -- Line: 278; upvalues: u30 (ref), a1 (val), a3 (val)
            u30.current = {initialState = a1, resetCallback = a3}
        end)

        v1 = {u20}
        React.useLayoutEffect(
            function() -- Line: 281; upvalues: u20 (val)
                u20.unmounted = false
                return function() -- Line: 283; upvalues: u20 (upval)
                    u20.unmounted = true
                end
            end,
            v1
        )

        React.useLayoutEffect(
            function() -- Line: 287; upvalues: Signals (upval), readValues (upval), u3 (ref), u20 (val), u30 (ref)
                return Signals.createEffect(function(a1)
                    -- Line: 288
                    -- upvalues: readValues (upval), u3 (upval), u20 (upval), u30 (upval)
                    local initialState, resetCallback, setter, v1
                    local v2 = readValues(u3, a1)
                    local values = u20.values

                    if #values == #v2 then
                        for i, j in v2 do
                            if values[i] ~= j then
                                if false then
                                    return
                                end

                                u20.values = v2
                                setter = u20.setter
                                initialState = u30.current.initialState

                                setter(if type(initialState) ~= "function" then initialState else initialState())

                                resetCallback = u30.current.resetCallback

                                if resetCallback ~= nil then
                                    resetCallback()
                                end

                                return
                            end
                        end

                        v1 = true
                    else
                        v1 = false
                    end

                    if v1 then
                        return
                    end

                    u20.values = v2
                    setter = u20.setter
                    initialState = u30.current.initialState

                    setter(if type(initialState) ~= "function" then initialState else initialState())

                    resetCallback = u30.current.resetCallback

                    if resetCallback ~= nil then
                        resetCallback()
                    end
                end)
            end,
            u3
        )
    end

    v1 = if not FFlagViewRecyclerReact084 then {u57, u20} else {u20}
    local v2 = React.useCallback(
        function(a1)
            -- Line: 320
            -- upvalues: FFlagViewRecyclerReact084 (upval), u20 (val), u57 (ref)
            -- types: a1: userdata
            if if not FFlagViewRecyclerReact084 then
                u20.committedToken == u57
            else
                not u20.unmounted then
                u20.setter(a1)
            end
        end,
        v1
    )

    return u20.getter, v2
end

return (table.freeze(v1))