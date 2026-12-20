-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.RecyclingScope
-- Decompile time: 13.63 ms

local withPoolObserver
local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact08
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")

require(ViewRecyclerReact.Parent.ViewRecycler)

local React = require(ViewRecyclerReact.Parent.React)
local RecyclingRoot = require(ViewRecyclerReact.ReactAdapter.Private.RecyclingRoot)
local RecyclingScopeContext = require(ViewRecyclerReact.ReactAdapter.Private.RecyclingScopeContext)
local createElement = React.createElement

if not FFlagViewRecyclerReact084 then
    withPoolObserver = nil

    if FFlagViewRecyclerReact08 then
        local function PoolObserver_2(a1) -- Line: 57; upvalues: React (val); types: a1: table
            local observePool = a1.observePool
            local diagnostics = a1.diagnostics
            local v1 = {observePool, diagnostics}

            React.useLayoutEffect(
                function() -- Line: 63; upvalues: diagnostics (val), observePool (val)
                    if diagnostics == nil then
                        return nil
                    end

                    return observePool(diagnostics)
                end,
                v1
            )

            return nil
        end

        function withPoolObserver(a1, a2, a3)
            -- Line: 74
            -- upvalues: createElement (val), React (val), PoolObserver_2 (ref)
            -- types: a1: function
            return createElement(
                React.Fragment,
                nil,
                createElement(
                    PoolObserver_2,
                    {observePool = a1, diagnostics = a2}
                ),
                createElement(React.Fragment, nil, a3)
            )
        end
    end
else
    local function PoolObserver(a1) -- Line: 26; upvalues: React (val); types: a1: table
        local observePool = a1.observePool
        local diagnostics = a1.diagnostics
        local v1 = {observePool, diagnostics}

        React.useLayoutEffect(
            function() -- Line: 32; upvalues: diagnostics (val), observePool (val)
                if diagnostics == nil then
                    return nil
                end

                return observePool(diagnostics)
            end,
            v1
        )

        return nil
    end

    function withPoolObserver(a1, a2, a3)
        -- Line: 43
        -- upvalues: createElement (val), React (val), PoolObserver (ref)
        -- types: a1: function
        return createElement(
            React.Fragment,
            nil,
            createElement(
                PoolObserver,
                {observePool = a1, diagnostics = a2}
            ),
            createElement(React.Fragment, nil, a3)
        )
    end
end

return {
    create = function(a1)
        -- Line: 88
        -- upvalues: FFlagViewRecyclerReact084 (val), React (val), RecyclingRoot (val), withPoolObserver (ref)
        -- upvalues: createElement (val), RecyclingScopeContext (val), FFlagViewRecyclerReact08 (val)
        -- types: a1: table?
        local CreatedRecyclingScope
        local createPortal = if a1 ~= nil then a1.createPortal else nil

        if not FFlagViewRecyclerReact084 then
            CreatedRecyclingScope = nil

            if FFlagViewRecyclerReact08 then
                function CreatedRecyclingScope(a1)
                    -- Line: 176
                    -- upvalues: createPortal (val), React (upval), RecyclingRoot (upval), withPoolObserver (upval)
                    -- upvalues: createElement (upval), RecyclingScopeContext (upval)
                    -- types: a1: table
                    local u12
                    assert(createPortal ~= nil, "RecyclingScope requires a configured portal renderer")

                    _, u12 = React.useState(0)
                    local u16 = React.useRef(0)
                    local u20 = React.useRef(false)
                    local u24 = React.useRef(false)
                    local u29 = React.useState(function()
                        -- Line: 182
                        -- upvalues: RecyclingRoot (upval), u20 (val), u12 (val), a1 (val)
                        return RecyclingRoot.new(
                            function() -- Line: 183; upvalues: u20 (upval), u12 (upval)
                                if not u20.current then
                                    u12(function(a1) -- Line: 185
                                        return a1 + 1
                                    end)
                                end
                            end,
                            a1.maxPoolSize
                        )
                    end)

                    local function destroyRootIfReady()
                        -- Line: 192
                        -- upvalues: u20 (val), u16 (val), u24 (val), u29 (val)
                        if u20.current and u16.current == 0 and not u24.current then
                            u24.current = true
                            u29.destroy()
                        end
                    end

                    local v1 = React.useState(function()
                        -- Line: 199
                        -- upvalues: u29 (val), u24 (val), u20 (val), u16 (val), destroyRootIfReady (val)
                        return table.freeze({
                            getScope = u29.getScope,
                            observePool = u29.observePool,
                            registerConsumer = function()
                                -- Line: 203
                                -- upvalues: u24 (upval), u20 (upval), u16 (upval), destroyRootIfReady (upval)
                                assert(not u24.current, "RecyclingScope: cannot register after destruction")

                                u20.current = false
                                local v1 = u16
                                v1.current = v1.current + 1
                                local u11 = true

                                return function()
                                    -- Line: 208
                                    -- upvalues: u11 (ref), u16 (upval), destroyRootIfReady (upval)
                                    if not u11 then
                                        return
                                    end

                                    u11 = false
                                    local v1 = u16
                                    v1.current = v1.current - 1

                                    task.defer(destroyRootIfReady)
                                end
                            end,
                        })
                    end)
                    local useLayoutEffect = React.useLayoutEffect
                    local v2 = {u29, a1.maxPoolSize}

                    useLayoutEffect(
                        function() -- Line: 220; upvalues: u29 (val), a1 (val)
                            u29.setMaxPoolSize(a1.maxPoolSize)
                        end,
                        v2
                    )

                    v2 = {u29}
                    React.useEffect(
                        function() -- Line: 224; upvalues: u20 (val), destroyRootIfReady (val)
                            u20.current = false
                            return function() -- Line: 226; upvalues: u20 (upval), destroyRootIfReady (upval)
                                u20.current = true
                                task.defer(destroyRootIfReady)
                            end
                        end,
                        v2
                    )

                    local v3 = {
                        Consumers = withPoolObserver(u29.observePool, a1.diagnostics, a1.children),
                    }

                    for i, j in u29.getPortalChildren(createPortal) do
                        v3[i] = j
                    end

                    return createElement(
                        RecyclingScopeContext.Provider,
                        {value = v1},
                        v3
                    )
                end
            end
        else
            function CreatedRecyclingScope(a1)
                -- Line: 93
                -- upvalues: createPortal (val), React (upval), RecyclingRoot (upval), withPoolObserver (upval)
                -- upvalues: createElement (upval), RecyclingScopeContext (upval)
                -- types: a1: table
                local u12
                assert(createPortal ~= nil, "RecyclingScope requires a configured portal renderer")

                _, u12 = React.useState(0)
                local u16 = React.useRef(0)
                local u20 = React.useRef(false)
                local u24 = React.useRef(false)
                local u29 = React.useState(function()
                    -- Line: 99
                    -- upvalues: RecyclingRoot (upval), u20 (val), u12 (val), a1 (val)
                    return RecyclingRoot.new(
                        function() -- Line: 100; upvalues: u20 (upval), u12 (upval)
                            if not u20.current then
                                u12(function(a1) -- Line: 102
                                    return a1 + 1
                                end)
                            end
                        end,
                        a1.maxPoolSize
                    )
                end)

                local function destroyRootIfReady() -- Line: 109; upvalues: u20 (val), u16 (val), u24 (val), u29 (val)
                    if u20.current and u16.current == 0 and not u24.current then
                        u24.current = true
                        u29.destroy()
                    end
                end

                local v1 = React.useState(function()
                    -- Line: 116
                    -- upvalues: u29 (val), u24 (val), u20 (val), u16 (val), destroyRootIfReady (val)
                    return table.freeze({
                        getScope = u29.getScope,
                        observePool = u29.observePool,
                        registerConsumer = function()
                            -- Line: 120
                            -- upvalues: u24 (upval), u20 (upval), u16 (upval), destroyRootIfReady (upval)
                            assert(not u24.current, "RecyclingScope: cannot register after destruction")

                            u20.current = false
                            local v1 = u16
                            v1.current = v1.current + 1
                            local u11 = true

                            return function()
                                -- Line: 125
                                -- upvalues: u11 (ref), u16 (upval), destroyRootIfReady (upval)
                                if not u11 then
                                    return
                                end

                                u11 = false
                                local v1 = u16
                                v1.current = v1.current - 1

                                task.defer(destroyRootIfReady)
                            end
                        end,
                    })
                end)
                local useLayoutEffect = React.useLayoutEffect
                local v2 = {u29, a1.maxPoolSize}

                useLayoutEffect(
                    function() -- Line: 137; upvalues: u29 (val), a1 (val)
                        u29.setMaxPoolSize(a1.maxPoolSize)
                    end,
                    v2
                )

                v2 = {u29}
                React.useEffect(
                    function() -- Line: 141; upvalues: u20 (val), destroyRootIfReady (val)
                        u20.current = false
                        return function() -- Line: 143; upvalues: u20 (upval), destroyRootIfReady (upval)
                            u20.current = true
                            task.defer(destroyRootIfReady)
                        end
                    end,
                    v2
                )

                v2 = {u29}
                local v3 = React.useCallback(
                    function(a1) -- Line: 149; upvalues: u29 (val); types: a1: userdata?
                        u29.setVacantHostParent(a1)
                    end,
                    v2
                )
                local v4 = {
                    Consumers = withPoolObserver(u29.observePool, a1.diagnostics, a1.children),
                    ViewRecyclerVacantHostAnchor = createElement(
                        "Frame",
                        {
                            BackgroundTransparency = 1,
                            Visible = false,
                            Size = UDim2.fromScale(1, 1),
                            ref = v3,
                        }
                    ),
                }

                for i, j in u29.getPortalChildren(createPortal) do
                    v4[i] = j
                end

                return createElement(
                    RecyclingScopeContext.Provider,
                    {value = v1},
                    v4
                )
            end
        end

        return function(a1)
            -- Line: 250
            -- upvalues: FFlagViewRecyclerReact084 (upval), React (upval), RecyclingScopeContext (upval)
            -- upvalues: createElement (upval), CreatedRecyclingScope (ref), FFlagViewRecyclerReact08 (upval)
            -- upvalues: createPortal (val), RecyclingRoot (upval), withPoolObserver (upval)
            -- types: a1: table
            local v1

            if FFlagViewRecyclerReact084 then
                v1 = React.useContext(RecyclingScopeContext)

                if v1 == nil then
                    return (createElement(CreatedRecyclingScope, a1))
                end

                return ((if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then createElement else withPoolObserver else withPoolObserver)(if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then React.Fragment else v1.observePool else v1.observePool, if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then nil else a1.diagnostics else a1.diagnostics, if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then nil else a1.children else a1.children))
            end

            v1 = nil

            if FFlagViewRecyclerReact08 then
                v1 = React.useContext(RecyclingScopeContext)

                if v1 == nil then
                    return (createElement(CreatedRecyclingScope, a1))
                end

                return ((if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then createElement else withPoolObserver else withPoolObserver)(if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then React.Fragment else v1.observePool else v1.observePool, if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then nil else a1.diagnostics else a1.diagnostics, if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then nil else a1.children else a1.children))
            end

            assert(createPortal ~= nil, "RecyclingScope requires a configured portal renderer")

            local v2, v3 = React.useState(0)
            local u56 = v3
            local u61 = React.useRef(0)
            local u66 = React.useRef(false)
            local u71 = React.useRef(false)
            local u76 = React.useState(function() -- Line: 271; upvalues: RecyclingRoot (upval), u66 (ref), u56 (ref)
                return RecyclingRoot.new(function() -- Line: 272; upvalues: u66 (upval), u56 (upval)
                    if not u66.current then
                        u56(function(a1) -- Line: 274
                            return a1 + 1
                        end)
                    end
                end)
            end)

            local function destroyRootIfReady() -- Line: 281; upvalues: u66 (ref), u61 (ref), u71 (ref), u76 (ref)
                if u66.current and u61.current == 0 and not u71.current then
                    u71.current = true
                    u76.destroy()
                end
            end

            local u82 = React.useState(function()
                -- Line: 288
                -- upvalues: u71 (ref), u66 (ref), u61 (ref), destroyRootIfReady (ref)
                return function()
                    -- Line: 289
                    -- upvalues: u71 (upval), u66 (upval), u61 (upval), destroyRootIfReady (upval)
                    assert(not u71.current, "RecyclingScope: cannot register after destruction")

                    u66.current = false
                    local v1 = u61
                    v1.current = v1.current + 1
                    local u11 = true

                    return function() -- Line: 294; upvalues: u11 (ref), u61 (upval), destroyRootIfReady (upval)
                        if not u11 then
                            return
                        end

                        u11 = false
                        local v1 = u61
                        v1.current = v1.current - 1

                        task.defer(destroyRootIfReady)
                    end
                end
            end)
            local useMemo = React.useMemo
            local v4 = {a1.maxPoolSize, a1.diagnostics, u82, u76}
            local v5 = useMemo(
                function() -- Line: 304; upvalues: u76 (ref), a1 (val), u82 (ref)
                    return {
                        root = u76,
                        listOptions = {maxPoolSize = a1.maxPoolSize, diagnostics = a1.diagnostics},
                        registerConsumer = u82,
                    }
                end,
                v4
            )
            v4 = {u76}

            React.useEffect(
                function() -- Line: 315; upvalues: u66 (ref), destroyRootIfReady (ref)
                    u66.current = false
                    return function() -- Line: 317; upvalues: u66 (upval), destroyRootIfReady (upval)
                        u66.current = true
                        task.defer(destroyRootIfReady)
                    end
                end,
                v4
            )

            local v6 = {
                Consumers = createElement(
                    RecyclingScopeContext.Provider,
                    {value = v5},
                    a1.children
                ),
            }

            for i, j in u76.getPortalChildren(createPortal) do
                v6[i] = j
            end

            return ((if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then createElement else withPoolObserver else withPoolObserver)(if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then React.Fragment else v1.observePool else v1.observePool, if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then nil else a1.diagnostics else a1.diagnostics, if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then v6 else a1.children else a1.children))
        end
    end,
}