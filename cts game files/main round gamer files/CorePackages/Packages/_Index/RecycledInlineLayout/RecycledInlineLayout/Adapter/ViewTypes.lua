-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Adapter.ViewTypes
-- Decompile time: 27.11 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local Parent = RecycledInlineLayout.Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local ViewRecyclerReact = require(Parent.ViewRecyclerReact)
local ReportSizeContext = require(RecycledInlineLayout.Adapter.ReportSizeContext)
local Reactive = require(RecycledInlineLayout.Utils.Reactive)

require(RecycledInlineLayout.Types)

local pools = require(RecycledInlineLayout.Definitions.pools)
local useTestId = require(RecycledInlineLayout.Utils.useTestId)
local u37 = {}

local function warnStateBinding(a1, a2) -- Line: 43; upvalues: u37 (val); types: a1: string, a2: string
    local v1 = ("%*.%*"):format(a1, a2)

    if not u37[v1] then
        u37[v1] = true
        warn((("RecycledInlineLayout: %* is delivered as state, which doesn't follow a Binding; pass a plain value or a Signal"):format(v1)))
    end
end

local function readState(a1, a2) -- Line: 53; upvalues: Reactive (val)
    if Reactive.isBinding(a1) then
        return a1:getValue()
    end

    if Reactive.isSignal(a1) then
        return a1(a2)
    end

    return a1
end

local function sameState(a1, a2) -- Line: 62; upvalues: Reactive (val), readState (val); types: a1: table, a2: table
    local equals, v1

    if a1.specs ~= a2.specs then
        return false
    end

    local specs = a1.specs
    local v2 = nil
    local v3 = nil
    local v4, v5 = a1, a2

    for i, j in specs, v2, v3 do
        if j.delivery == "state" then
            equals = j.equals
            v1 = v4.props[i]

            if not equals(if not Reactive.isBinding(v1) then if not Reactive.isSignal(v1) then v1 else v1(false) else v1:getValue(), readState(v5.props[i], false)) then
                return false
            end
        end
    end

    return true
end

local function createWiring(a1, a2)
    -- Line: 82
    -- upvalues: React (val), Reactive (val), Signals (val), sameState (val)
    -- types: a1: boolean
    local u38 = {}
    local u31 = {}
    local u46 = {}
    local u39 = {}
    local u79 = nil
    local u56 = nil
    local u62 = nil
    local u53 = nil

    local function bindingFor(a1) -- Line: 92; upvalues: u31 (val), React (upval), u38 (val); types: a1: string
        if u31[a1] == nil then
            local v1, v2 = React.createBinding(nil)
            u38[a1] = v1
            u31[a1] = v2
        end

        return u31[a1]
    end

    local function callbackFor(a1) -- Line: 101; upvalues: u38 (val), u39 (val); types: a1: string
        if u38[a1] == nil then
            u38[a1] = function(...) -- Line: 103; upvalues: u39 (upval), a1 (val)
                local v1 = u39[a1]

                if v1 ~= nil then
                    return v1(...)
                end

                return nil
            end
        end
    end

    if a2 ~= nil then
        local v1, v2
        local v3 = nil
        local v4 = nil

        for i, j in a2, v3, v4 do
            if j.delivery == "binding" then
                if u31[i] == nil then
                    v1, v2 = React.createBinding(nil)
                    u38[i] = v1
                    u31[i] = v2
                end

                v1 = u31[i]
            elseif j.delivery == "callback" and u38[i] == nil then
                u38[i] = function(...) -- Line: 103; upvalues: u39 (val), i (val)
                    local v1 = u39[i]

                    if v1 ~= nil then
                        return v1(...)
                    end

                    return nil
                end
            end
        end
    end

    local function forward(a1, a2, a3, a4)
        -- Line: 125
        -- upvalues: u46 (val), Reactive (upval), React (upval), Signals (upval)
        -- types: a1: string, a3: function, a4: boolean
        local v1
        local v2 = u46[a1]

        if v2 ~= nil and v2.raw == a2 then
            if not v2.subscribed and a4 then
                if v2 ~= nil and v2.disconnect ~= nil then
                    v2.disconnect()
                end

                v1 = nil

                if Reactive.isBinding(a2) then
                    a3(a2:getValue())

                    if a4 then
                        v1 = React.__subscribeToBinding(a2, a3)
                    end
                elseif not Reactive.isSignal(a2) then
                    a3(a2)
                elseif not a4 then
                    a3(a2(false))
                else
                    v1 = Signals.createEffect(function(a1) -- Line: 141; upvalues: a3 (val), a2 (val)
                        a3(a2(a1))
                    end)
                end

                u46[a1] = {raw = a2, disconnect = v1, subscribed = a4}

                return
            end

            return
        end

        if v2 ~= nil and v2.disconnect ~= nil then
            v2.disconnect()
        end

        v1 = nil

        if Reactive.isBinding(a2) then
            a3(a2:getValue())

            if a4 then
                v1 = React.__subscribeToBinding(a2, a3)
            end
        elseif not Reactive.isSignal(a2) then
            a3(a2)
        elseif not a4 then
            a3(a2(false))
        else
            v1 = Signals.createEffect(function(a1) -- Line: 141; upvalues: a3 (val), a2 (val)
                a3(a2(a1))
            end)
        end

        u46[a1] = {raw = a2, disconnect = v1, subscribed = a4}
    end

    local u57 = if not a1 then
        nil
    else
        function(a1) -- Line: 155; upvalues: u53 (ref), u56 (ref); types: a1: userdata
            u53 = a1

            if u56 ~= nil then
                u56(a1)
            end
        end

    return {
        viewProps = u38,
        assign = function(a1, a2_2)
            -- Line: 163
            -- upvalues: u62 (ref), u56 (ref), forward (val), u31 (val), React (upval), u38 (val), u39 (val), a2 (val)
            -- upvalues: u53 (ref), sameState (upval), u79 (ref)
            -- types: a1: table, a2_2: boolean
            local v1, v2, v3, v4, v5, v6
            local v7 = u62
            u62 = a1
            u56 = a1.reportSize
            local specs = a1.specs
            local v8 = nil
            local v9 = nil
            local v10, v11 = a1, a2_2

            for i, j in specs, v8, v9 do
                v6 = v10.props[i]

                if j.delivery == "binding" then
                    if u31[i] == nil then
                        v3, v4 = React.createBinding(nil)
                        u38[i] = v3
                        u31[i] = v4
                    end

                    v2 = u31[i]
                    forward(i, v6, v2, v11)
                elseif j.delivery == "callback" then
                    u39[i] = v6

                    if u38[i] == nil then
                        u38[i] = function(...) -- Line: 103; upvalues: u39 (upval), i (val)
                            local v1 = u39[i]

                            if v1 ~= nil then
                                return v1(...)
                            end

                            return nil
                        end
                    end
                end
            end

            if a2 ~= nil then
                v8 = nil
                v9 = nil

                for k, n in a2, v8, v9 do
                    if v10.specs[k] == nil then
                        if n.delivery == "binding" then
                            if u31[k] == nil then
                                v2, v3 = React.createBinding(nil)
                                u38[k] = v2
                                u31[k] = v3
                            end

                            v1 = u31[k]
                            forward(k, nil, v1, v11)
                        elseif n.delivery == "callback" then
                            u39[k] = nil
                        end
                    end
                end
            end

            if v10.rows ~= nil then
                local rows = v10.rows

                if u31.rows == nil then
                    v5, v6 = React.createBinding(nil)
                    u38.rows = v5
                    u31.rows = v6
                end

                forward("rows", rows, u31.rows, v11)
            end

            if v10.reportSize ~= nil
                and u53 ~= nil
                and v7 ~= nil
                and v7.reportSize ~= v10.reportSize
                and sameState(v7, v10) then
                v10.reportSize(u53)
            end

            local spanState = v10.spanState

            if spanState ~= nil then
                local v12
                local spanState_2 = u38.spanState

                if spanState_2 == nil then
                    u38.spanState = {}
                end

                local v13 = nil
                v5 = nil

                for m, i5 in spanState, v13, v5 do
                    v12 = ("spanState.%*"):format(m)
                    v1 = u31[v12]

                    if v1 == nil then
                        v2, v3 = React.createBinding(i5(false))
                        spanState_2[m] = v2
                        u31[v12] = v3
                        v1 = v3
                    end

                    forward(v12, i5, v1, v11)
                end

                u79 = v10.setSpanState

                if u38.setSpanState == nil then
                    function u38.setSpanState(a1, a2) -- Line: 222; upvalues: u79 (upval); types: a1: string
                        if u79 ~= nil then
                            u79(a1, a2)
                        end
                    end
                end
            end
        end,
        disconnectAll = function() -- Line: 231; upvalues: u56 (ref), u31 (val), u46 (val)
            u56 = nil

            if u31.testId ~= nil then
                u31.testId(nil)
            end

            for i, j in u46 do
                if j.disconnect ~= nil then
                    j.disconnect()
                end
            end

            table.clear(u46)
        end,
        getReporter = function() -- Line: 252; upvalues: u57 (val)
            return u57
        end,
    }
end

local function isState(a1, a2) -- Line: 258; types: a2: string
    local v1 = a1[a2]
    local v2 = false

    if v1 ~= nil then
        v2 = v1.delivery == "state"
    end

    return v2
end

local function stateEquals(a1, a2) -- Line: 264; types: a1: table?
    if a1 ~= nil and a2 ~= nil and a1.values.rowCapacity == a2.values.rowCapacity then
        local v1, v2
        local specs = a1.specs
        local v3 = nil
        local v4 = nil
        local v5, v6 = a2, a1

        for i, j in specs, v3, v4 do
            if j.delivery == "state" then
                v2 = v5.specs[i]
                v1 = false

                if v2 ~= nil then
                    v1 = v2.delivery == "state"
                end

                if v1 and j.equals(v6.values[i], v5.values[i]) then
                    continue
                end

                return false
            end
        end

        v3 = nil
        v4 = nil

        for k, n in v5.specs, v3, v4 do
            if n.delivery == "state" then
                v2 = v6.specs[k]
                v1 = false

                if v2 ~= nil then
                    v1 = v2.delivery == "state"
                end

                if not v1 then
                    return false
                end
            end
        end

        return true
    end

    return false
end

local function createViewType(a1, a2, a3)
    -- Line: 283
    -- upvalues: React (val), createWiring (val), Signals (val), Reactive (val), u37 (val), stateEquals (val)
    -- upvalues: SignalsReact (val), ViewRecyclerReact (val), useTestId (val), ReportSizeContext (val)
    -- types: a2: boolean
    local u7 = typeof(a1) == "string"
    return ViewRecyclerReact.createRecyclableView(function(a1_2)
        -- Line: 287
        -- upvalues: React (upval), createWiring (upval), a2 (val), a3 (val), Signals (upval), Reactive (upval)
        -- upvalues: u37 (upval), stateEquals (upval), SignalsReact (upval), ViewRecyclerReact (upval), u7 (val)
        -- upvalues: useTestId (upval), ReportSizeContext (upval), a1 (val)
        -- types: a1_2: table
        local itemSignal = a1_2.itemSignal
        local u5 = React.useState(function()
            -- Line: 289
            -- upvalues: createWiring (upval), a2 (upval), a3 (upval), itemSignal (val)
            local v1 = createWiring(a2, a3)
            v1.assign(itemSignal(false), false)

            return v1
        end)
        local v1 = {itemSignal}
        local v2 = React.useMemo(
            function()
                -- Line: 297
                -- upvalues: Signals (upval), itemSignal (val), Reactive (upval), u37 (upval), stateEquals (upval)
                return Signals.createComputed(
                    function(a1) -- Line: 298; upvalues: itemSignal (upval), Reactive (upval), u37 (upval)
                        local v1, v2, v3
                        local v4 = itemSignal(a1)
                        local v5 = {}
                        local v6 = nil
                        local v7 = nil

                        for i, j in v4.specs, v6, v7 do
                            if j.delivery == "state" then
                                v2 = v4.props[i]

                                if j.layout == "none" and Reactive.isBinding(v2) then
                                    v1 = ("%*.%*"):format(v4.kind, i)

                                    if not u37[v1] then
                                        u37[v1] = true
                                        warn((("RecycledInlineLayout: %* is delivered as state, which doesn't follow a Binding; pass a plain value or a Signal"):format(v1)))
                                    end
                                end

                                v3 = if not Reactive.isBinding(v2) then
                                    if not Reactive.isSignal(v2) then v2 else v2(a1)
                                else
                                    v2:getValue()
                                v5[i] = v3
                            end
                        end

                        v5.rowCapacity = v4.rowCapacity

                        return {specs = v4.specs, values = v5}
                    end,
                    stateEquals
                )
            end,
            v1
        )
        local v3 = SignalsReact.useSignalState(v2)
        local u18 = ViewRecyclerReact.useRecyclingAssignment()
        local v4 = {itemSignal, u18}

        React.useLayoutEffect(
            function() -- Line: 318; upvalues: Signals (upval), u18 (val), u5 (val), itemSignal (val)
                local u3 = Signals.createEffect(function(a1)
                    -- Line: 319
                    -- upvalues: u18 (upval), u5 (upval), itemSignal (upval)
                    if u18(a1) == nil then
                        u5.disconnectAll()
                        return
                    end

                    u5.assign(itemSignal(a1), true)
                end)
                return function() -- Line: 326; upvalues: u3 (val), u5 (upval)
                    u3()
                    u5.disconnectAll()
                end
            end,
            v4
        )

        React.useLayoutEffect(function() -- Line: 332; upvalues: itemSignal (val)
            local v1 = itemSignal(false)

            if v1.diagnostics ~= nil then
                v1.diagnostics({type = "viewRender", kind = v1.kind, key = v1.key})
            end
        end)

        local v5 = table.clone(u5.viewProps)

        for i, j in v3.values do
            v5[i] = j
        end

        local v6 = React.useRef(nil)

        if u7 then
            useTestId(
                v5.testId,
                {v6}
            )

            v5.testId = nil
            v5.ref = v6
        end

        return React.createElement(
            ReportSizeContext.Provider,
            {value = u5.getReporter() or false},
            {View = React.createElement(a1, v5)}
        )
    end)
end

local u48 = setmetatable(
    {},
    {__mode = "k"}
)
local u52 = setmetatable(
    {},
    {__mode = "k"}
)

return {
    getViewType = function(a1)
        -- Line: 364
        -- upvalues: u48 (val), pools (val), React (val), createWiring (val), Signals (val), Reactive (val), u37 (val)
        -- upvalues: stateEquals (val), SignalsReact (val), ViewRecyclerReact (val), useTestId (val)
        -- upvalues: ReportSizeContext (val), u52 (val)
        local v1 = u48[if a1.pool == nil then a1 else a1.pool]

        if v1 == nil then
            local pool
            local v2 = if a1.pool == nil then nil else pools.get(a1.pool)

            if v2 == nil then
                local view_2 = a1.view
                local u45 = false

                if a1.measure ~= nil then
                    u45 = a1.split == nil
                end

                local u51 = typeof(view_2) == "string"
                local u52_2 = nil
                v1 = ViewRecyclerReact.createRecyclableView(function(a1)
                    -- Line: 287
                    -- upvalues: React (upval), createWiring (upval), u45 (val), u52_2 (val), Signals (upval)
                    -- upvalues: Reactive (upval), u37 (upval), stateEquals (upval), SignalsReact (upval)
                    -- upvalues: ViewRecyclerReact (upval), u51 (val), useTestId (upval), ReportSizeContext (upval)
                    -- upvalues: view_2 (val)
                    -- types: a1: table
                    local itemSignal = a1.itemSignal
                    local u5 = React.useState(function()
                        -- Line: 289
                        -- upvalues: createWiring (upval), u45 (upval), u52_2 (upval), itemSignal (val)
                        local v1 = createWiring(u45, u52_2)
                        v1.assign(itemSignal(false), false)

                        return v1
                    end)
                    local v1 = {itemSignal}
                    local v2 = React.useMemo(
                        function()
                            -- Line: 297
                            -- upvalues: Signals (upval), itemSignal (val), Reactive (upval), u37 (upval)
                            -- upvalues: stateEquals (upval)
                            return Signals.createComputed(
                                function(a1) -- Line: 298; upvalues: itemSignal (upval), Reactive (upval), u37 (upval)
                                    local v1, v2, v3
                                    local v4 = itemSignal(a1)
                                    local v5 = {}
                                    local v6 = nil
                                    local v7 = nil

                                    for i, j in v4.specs, v6, v7 do
                                        if j.delivery == "state" then
                                            v2 = v4.props[i]

                                            if j.layout == "none" and Reactive.isBinding(v2) then
                                                v1 = ("%*.%*"):format(v4.kind, i)

                                                if not u37[v1] then
                                                    u37[v1] = true
                                                    warn((("RecycledInlineLayout: %* is delivered as state, which doesn't follow a Binding; pass a plain value or a Signal"):format(v1)))
                                                end
                                            end

                                            v3 = if not Reactive.isBinding(v2) then
                                                if not Reactive.isSignal(v2) then v2 else v2(a1)
                                            else
                                                v2:getValue()
                                            v5[i] = v3
                                        end
                                    end

                                    v5.rowCapacity = v4.rowCapacity

                                    return {specs = v4.specs, values = v5}
                                end,
                                stateEquals
                            )
                        end,
                        v1
                    )
                    local v3 = SignalsReact.useSignalState(v2)
                    local u18 = ViewRecyclerReact.useRecyclingAssignment()
                    local v4 = {itemSignal, u18}

                    React.useLayoutEffect(
                        function() -- Line: 318; upvalues: Signals (upval), u18 (val), u5 (val), itemSignal (val)
                            local u3 = Signals.createEffect(function(a1)
                                -- Line: 319
                                -- upvalues: u18 (upval), u5 (upval), itemSignal (upval)
                                if u18(a1) == nil then
                                    u5.disconnectAll()
                                    return
                                end

                                u5.assign(itemSignal(a1), true)
                            end)
                            return function() -- Line: 326; upvalues: u3 (val), u5 (upval)
                                u3()
                                u5.disconnectAll()
                            end
                        end,
                        v4
                    )

                    React.useLayoutEffect(function() -- Line: 332; upvalues: itemSignal (val)
                        local v1 = itemSignal(false)

                        if v1.diagnostics ~= nil then
                            v1.diagnostics({type = "viewRender", kind = v1.kind, key = v1.key})
                        end
                    end)

                    local v5 = table.clone(u5.viewProps)

                    for i, j in v3.values do
                        v5[i] = j
                    end

                    local v6 = React.useRef(nil)

                    if u51 then
                        useTestId(
                            v5.testId,
                            {v6}
                        )

                        v5.testId = nil
                        v5.ref = v6
                    end

                    return React.createElement(
                        ReportSizeContext.Provider,
                        {value = u5.getReporter() or false},
                        {View = React.createElement(view_2, v5)}
                    )
                end)
                u52[v1] = a1.name
            else
                local view = v2.view
                local atomic = v2.atomic
                local specs = v2.specs
                local u22 = typeof(view) == "string"
                v1 = ViewRecyclerReact.createRecyclableView(function(a1)
                    -- Line: 287
                    -- upvalues: React (upval), createWiring (upval), atomic (val), specs (val), Signals (upval)
                    -- upvalues: Reactive (upval), u37 (upval), stateEquals (upval), SignalsReact (upval)
                    -- upvalues: ViewRecyclerReact (upval), u22 (val), useTestId (upval), ReportSizeContext (upval)
                    -- upvalues: view (val)
                    -- types: a1: table
                    local itemSignal = a1.itemSignal
                    local u5 = React.useState(function()
                        -- Line: 289
                        -- upvalues: createWiring (upval), atomic (upval), specs (upval), itemSignal (val)
                        local v1 = createWiring(atomic, specs)
                        v1.assign(itemSignal(false), false)

                        return v1
                    end)
                    local v1 = {itemSignal}
                    local v2 = React.useMemo(
                        function()
                            -- Line: 297
                            -- upvalues: Signals (upval), itemSignal (val), Reactive (upval), u37 (upval)
                            -- upvalues: stateEquals (upval)
                            return Signals.createComputed(
                                function(a1) -- Line: 298; upvalues: itemSignal (upval), Reactive (upval), u37 (upval)
                                    local v1, v2, v3
                                    local v4 = itemSignal(a1)
                                    local v5 = {}
                                    local v6 = nil
                                    local v7 = nil

                                    for i, j in v4.specs, v6, v7 do
                                        if j.delivery == "state" then
                                            v2 = v4.props[i]

                                            if j.layout == "none" and Reactive.isBinding(v2) then
                                                v1 = ("%*.%*"):format(v4.kind, i)

                                                if not u37[v1] then
                                                    u37[v1] = true
                                                    warn((("RecycledInlineLayout: %* is delivered as state, which doesn't follow a Binding; pass a plain value or a Signal"):format(v1)))
                                                end
                                            end

                                            v3 = if not Reactive.isBinding(v2) then
                                                if not Reactive.isSignal(v2) then v2 else v2(a1)
                                            else
                                                v2:getValue()
                                            v5[i] = v3
                                        end
                                    end

                                    v5.rowCapacity = v4.rowCapacity

                                    return {specs = v4.specs, values = v5}
                                end,
                                stateEquals
                            )
                        end,
                        v1
                    )
                    local v3 = SignalsReact.useSignalState(v2)
                    local u18 = ViewRecyclerReact.useRecyclingAssignment()
                    local v4 = {itemSignal, u18}

                    React.useLayoutEffect(
                        function() -- Line: 318; upvalues: Signals (upval), u18 (val), u5 (val), itemSignal (val)
                            local u3 = Signals.createEffect(function(a1)
                                -- Line: 319
                                -- upvalues: u18 (upval), u5 (upval), itemSignal (upval)
                                if u18(a1) == nil then
                                    u5.disconnectAll()
                                    return
                                end

                                u5.assign(itemSignal(a1), true)
                            end)
                            return function() -- Line: 326; upvalues: u3 (val), u5 (upval)
                                u3()
                                u5.disconnectAll()
                            end
                        end,
                        v4
                    )

                    React.useLayoutEffect(function() -- Line: 332; upvalues: itemSignal (val)
                        local v1 = itemSignal(false)

                        if v1.diagnostics ~= nil then
                            v1.diagnostics({type = "viewRender", kind = v1.kind, key = v1.key})
                        end
                    end)

                    local v5 = table.clone(u5.viewProps)

                    for i, j in v3.values do
                        v5[i] = j
                    end

                    local v6 = React.useRef(nil)

                    if u22 then
                        useTestId(
                            v5.testId,
                            {v6}
                        )

                        v5.testId = nil
                        v5.ref = v6
                    end

                    return React.createElement(
                        ReportSizeContext.Provider,
                        {value = u5.getReporter() or false},
                        {View = React.createElement(view, v5)}
                    )
                end)
                u52[v1] = (table.concat(v2.names, "+"))
            end

            u48[pool] = v1
        end

        return v1
    end,
    getName = function(a1) -- Line: 384; upvalues: u52 (val)
        return u52[a1]
    end,
}