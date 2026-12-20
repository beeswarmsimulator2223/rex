-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Components.InlineLayout
-- Decompile time: 29.82 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local Parent = RecycledInlineLayout.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local RunService = game:GetService("RunService")
local ViewRecyclerReact = require(Parent.ViewRecyclerReact)
local Reactive = require(RecycledInlineLayout.Utils.Reactive)

require(RecycledInlineLayout.Types)

local ViewTypes = require(RecycledInlineLayout.Adapter.ViewTypes)
local flatten = require(RecycledInlineLayout.Layout.flatten)
local layout = require(RecycledInlineLayout.Layout.layout)
local measureText = require(RecycledInlineLayout.Measure.measureText)
local uiScale = require(RecycledInlineLayout.Utils.uiScale)
local Reconcile = require(RecycledInlineLayout.Layout.Reconcile)
local warnOnce = require(RecycledInlineLayout.Utils.warnOnce)
local u60 = table.freeze({})

local function createSpanStore(a1) -- Line: 88; upvalues: Signals (val)
    local v1, v2
    local v3 = {}
    local u2 = {}

    for i, j in a1.state do
        v1, v2 = Signals.createSignal(j)
        v3[i] = v1
        u2[i] = v2
    end

    return {
        getters = v3,
        set = function(a1_2, a2) -- Line: 96; upvalues: u2 (val), a1 (val); types: a1_2: string
            local v1 = u2[a1_2]
            local v2 = ("%* has no Span state \"%*\""):format(a1.name, a1_2)

            assert(v1 ~= nil, v2)
            v1(a2)
        end,
    }
end

local function createLayoutController(a1, a2, a3)
    -- Line: 106
    -- upvalues: Signals (val), React (val), createSpanStore (val), ViewTypes (val), Reactive (val), flatten (val)
    -- upvalues: Reconcile (val), layout (val)
    -- types: a1: table, a3: function
    local u6, v1 = Signals.createSignal(0)
    local u11, u12 = Signals.createSignal(0)
    local u13 = {}
    local u14 = {}
    local u15 = {}
    local u16 = {}
    local u17 = {}
    local u18 = {}
    local u19 = {}
    local u20 = {}
    local u21 = {}
    local u22 = {}
    local u26, u27 = Signals.createSignal(0)
    local u28 = false
    local u29 = nil

    local function sameLayoutProps(a1, a2, a3) -- Line: 139
        for i, j in a1 do
            if j.layout ~= "none" and not j.equals(a2[i], a3[i]) then
                return false
            end
        end

        return true
    end

    local function reportedSize(a1, a2)
        -- Line: 148
        -- upvalues: u19 (val), u21 (val), sameLayoutProps (val)
        -- types: a1: string
        local v1 = u19[a1]
        local v2 = u21[a1]

        if v1 ~= nil
            and v2 ~= nil
            and sameLayoutProps(v2.definition.props, v1.props, a2) then
            return v1.size
        end

        return nil
    end

    local function scheduleRelayout() -- Line: 158; upvalues: u28 (ref), u27 (val)
        if u28 then
            return
        end

        u28 = true
        task.defer(function() -- Line: 163; upvalues: u28 (upval), u27 (upval)
            u28 = false
            u27(function(a1) -- Line: 165
                return a1 + 1
            end)
        end)
    end

    local function reporterFor(a1)
        -- Line: 171
        -- upvalues: u20 (val), u21 (val), u19 (val), sameLayoutProps (val), u22 (val), u28 (ref), u27 (val)
        -- types: a1: string
        local v1 = u20[a1]

        if v1 == nil then
            u20[a1] = function(a1_2)
                -- Line: 174
                -- upvalues: u21 (upval), a1 (val), u19 (upval), sameLayoutProps (upval), u22 (upval), u28 (upval)
                -- upvalues: u27 (upval)
                -- types: a1_2: userdata
                local v1 = u21[a1]

                if v1 == nil then
                    return
                end

                local props = v1.props
                local v2 = u19[a1]
                local v3 = u21[a1]
                local size = if v2 == nil then
                    nil
                else
                    if v3 == nil then
                        nil
                    else
                        if sameLayoutProps(v3.definition.props, v2.props, props) then
                            v2.size
                        else
                            nil
                u19[a1] = {size = a1_2, props = v1.props}

                if size == a1_2 then
                    return
                end

                if size == nil and u22[a1] == a1_2 then
                    return
                end

                if u28 then
                    return
                end

                u28 = true
                task.defer(function() -- Line: 163; upvalues: u28 (upval), u27 (upval)
                    u28 = false
                    u27(function(a1) -- Line: 165
                        return a1 + 1
                    end)
                end)
            end
        end

        return v1
    end

    local function syncSubscriptions(a1)
        -- Line: 191
        -- upvalues: u13 (val), React (upval), u12 (val)
        -- types: a1: table
        for i in a1 do
            if u13[i] == nil then
                u13[i] = (React.__subscribeToBinding(
                    i,
                    function() -- Line: 194; upvalues: u12 (upval)
                        u12(function(a1) -- Line: 195
                            return a1 + 1
                        end)
                    end
                ))
            end
        end

        for j, k in u13 do
            if not a1[j] then
                k()

                u13[j] = nil
            end
        end
    end

    local function trampolineFor(a1) -- Line: 209; upvalues: u18 (val), u17 (val); types: a1: string
        local v1 = u18[a1]

        if v1 == nil then
            u18[a1] = function(...) -- Line: 212; upvalues: u17 (upval), a1 (val)
                local v1 = u17[a1]

                if v1 ~= nil then
                    return v1(...)
                end

                return nil
            end
        end

        return v1
    end

    local function withTrampolines(a1, a2, a3) -- Line: 224; upvalues: u18 (val), u17 (val); types: a1: string
        local v1
        local v2 = nil
        local v3 = nil
        local v4 = nil
        local v5, v6 = a3, a1

        for i, j in a2, v3, v4 do
            if j.delivery == "callback" and v5[i] ~= nil then
                v2 = v2 or table.clone(v5)
                local u33 = ("%*\000%*"):format(v6, i)
                v1 = u18[u33]

                if v1 == nil then
                    u18[u33] = function(...) -- Line: 212; upvalues: u17 (upval), u33 (val)
                        local v1 = u17[u33]

                        if v1 ~= nil then
                            return v1(...)
                        end

                        return nil
                    end
                end

                v2[i] = v1
            end
        end

        return v2 or v5
    end

    local function recordCallbacks(a1) -- Line: 235; upvalues: u17 (val), u18 (val); types: a1: table
        local u47 = {}

        local function record(a1, a2, a3) -- Line: 237; upvalues: u17 (upval), u47 (val); types: a1: string
            local v1

            for i, j in a2 do
                if j.delivery == "callback" then
                    v1 = ("%*\000%*"):format(a1, i)
                    u17[v1] = a3[i]
                    u47[v1] = true
                end
            end
        end

        local v1 = nil
        local v2 = nil

        for i, j in a1, v1, v2 do
            if j.type == "Leaf" then
                record(j.key, j.definition.props, j.props)

                for k, n in j.spans do
                    record(n.key, n.definition.props, n.props)
                end
            end
        end

        for m in u17 do
            if not u47[m] then
                u17[m] = nil
                u18[m] = nil
            end
        end
    end

    local function rowsFor(a1, a2, a3)
        -- Line: 263
        -- upvalues: u16 (val), React (upval)
        -- types: a1: string, a2: table, a3: table
        a3[a1] = true
        local v1 = u16[a1]

        if v1 ~= nil then
            v1.set(a2)
        else
            local v2, v3 = React.createBinding(a2)
            u16[a1] = {capacity = 0, binding = v2, set = v3}
        end

        v1.capacity = math.max(v1.capacity, #a2)

        return v1
    end

    local function spanStoreFor(a1, a2) -- Line: 277; upvalues: u14 (val), createSpanStore (upval); types: a2: table
        a2[a1.key] = true
        local v1 = u14[a1.key]

        if v1 == nil then
            v1 = createSpanStore(a1.definition)
            u14[a1.key] = v1
        end

        return v1
    end

    local function sameProps(a1, a2, a3) -- Line: 289
        for i, j in a1 do
            if not j.equals(a2[i], a3[i]) then
                return false
            end
        end

        return true
    end

    local function cachedItem(a1, a2, a3) -- Line: 299; upvalues: u15 (val); types: a1: string, a3: table
        a3[a1] = true
        local v1 = u15[a1]

        if v1 ~= nil
            and v1.specs == a2.specs
            and v1.spanState == a2.spanState
            and v1.rows == a2.rows
            and v1.rowCapacity == a2.rowCapacity
            and v1.reportSize == a2.reportSize then
            for i, j in a2.specs do
                if not j.equals(v1.props[i], a2.props[i]) then
                    if false then
                        return v1
                    end

                    u15[a1] = a2

                    return a2
                end
            end

            if true then
                return v1
            end
        end

        u15[a1] = a2

        return a2
    end

    local function toSlots(a1_2)
        -- Line: 317
        -- upvalues: u14 (val), createSpanStore (upval), rowsFor (val), ViewTypes (upval), cachedItem (val)
        -- upvalues: withTrampolines (val), a1 (val), u21 (val), u20 (val), u19 (val), sameLayoutProps (val), u22 (val)
        -- upvalues: u28 (ref), u27 (val), u15 (val), u16 (val)
        local key, span, span_2, v1, v2, v3, v4, v5
        local v6 = table.create(#a1_2.fragments + #a1_2.decorations)
        local v7 = {}
        local v8 = {}
        local v9 = {}
        local v10 = nil
        local v11 = nil

        for i, j in a1_2.decorations, v10, v11 do
            span = j.span
            v8[span.key] = true
            v1 = u14[span.key]

            if v1 == nil then
                v1 = createSpanStore(span.definition)
                u14[span.key] = v1
            end

            v2 = rowsFor(j.key, j.rows, v9)
            span_2 = j.span

            table.insert(
                v6,
                {
                    zIndex = 1,
                    key = j.key,
                    viewType = ViewTypes.getViewType(j.definition),
                    item = cachedItem(
                        j.key,
                        {
                            key = j.key,
                            kind = j.definition.name,
                            specs = span_2.definition.props,
                            props = withTrampolines(span_2.key, span_2.definition.props, span_2.props),
                            spanState = v1.getters,
                            setSpanState = v1.set,
                            rows = v2.binding,
                            rowCapacity = v2.capacity,
                            diagnostics = a1.emit,
                        },
                        v7
                    ),
                    position = j.position,
                    size = j.size,
                }
            )
        end

        v10 = nil
        v11 = nil

        for k, n in a1_2.fragments, v10, v11 do
            v3 = {
                zIndex = 2,
                key = n.key,
                viewType = ViewTypes.getViewType(n.definition),
            }
            key = n.key
            v4 = {
                key = n.key,
                kind = n.definition.name,
                specs = n.definition.props,
                props = withTrampolines(n.leafKey, n.definition.props, n.props),
            }

            if n.definition.split ~= nil or u21[n.leafKey] == nil then
                v5 = nil
            else
                local leafKey = n.leafKey
                v5 = u20[leafKey]

                if v5 == nil then
                    u20[leafKey] = function(a1)
                        -- Line: 174
                        -- upvalues: u21 (upval), leafKey (val), u19 (upval), sameLayoutProps (upval), u22 (upval)
                        -- upvalues: u28 (upval), u27 (upval)
                        -- types: a1: userdata
                        local v1 = u21[leafKey]

                        if v1 == nil then
                            return
                        end

                        local props = v1.props
                        local v2 = u19[leafKey]
                        local v3 = u21[leafKey]
                        local size = if v2 == nil then
                            nil
                        else
                            if v3 == nil then
                                nil
                            else
                                if sameLayoutProps(v3.definition.props, v2.props, props) then
                                    v2.size
                                else
                                    nil
                        u19[leafKey] = {size = a1, props = v1.props}

                        if size == a1 then
                            return
                        end

                        if size == nil and u22[leafKey] == a1 then
                            return
                        end

                        if u28 then
                            return
                        end

                        u28 = true
                        task.defer(function() -- Line: 163; upvalues: u28 (upval), u27 (upval)
                            u28 = false
                            u27(function(a1) -- Line: 165
                                return a1 + 1
                            end)
                        end)
                    end
                end
            end

            v4.reportSize = v5
            v4.diagnostics = a1.emit
            v3.item = cachedItem(key, v4, v7)
            v3.position = n.position
            v3.size = n.size

            table.insert(v6, v3)
        end

        for m in u15 do
            if not v7[m] then
                u15[m] = nil
            end
        end

        for i5 in u14 do
            if not v8[i5] then
                u14[i5] = nil
            end
        end

        for i6 in u16 do
            if not v9[i6] then
                u16[i6] = nil
            end
        end

        return v6
    end

    return {
        run = function(a1_2, a2_2, a3_2)
            -- Line: 384
            -- upvalues: a1 (val), u11 (val), u26 (val), Reactive (upval), flatten (upval), u21 (val), u19 (val)
            -- upvalues: u20 (val), u6 (val), syncSubscriptions (val), u29 (ref), recordCallbacks (val)
            -- upvalues: Reconcile (upval), layout (upval), reportedSize (val), u22 (val), a2 (val), toSlots (val)
            -- upvalues: a3 (val)
            -- types: a2_2: number
            local v1
            local v2 = a1.elements(a1_2)
            local v3 = a1.sizing(a1_2)
            local v4 = a1.alignment(a1_2)
            local v5 = a1.padding(a1_2)

            u11(a1_2)

            local v6 = u26(a1_2)
            local u25 = {}
            local v7 = flatten(
                v2,
                function(a1) -- Line: 393; upvalues: Reactive (upval), u25 (val), a1_2 (val)
                    if Reactive.isBinding(a1) then
                        u25[a1] = true
                        return a1:getValue()
                    end

                    if Reactive.isSignal(a1) then
                        return a1(a1_2)
                    end

                    return a1
                end
            )

            table.clear(u21)

            for i, j in v7 do
                if j.type == "Leaf" then
                    u21[j.key] = j
                end
            end

            for k in u19 do
                if u21[k] == nil then
                    u19[k] = nil
                end
            end

            local v8 = u20
            local v9 = nil

            for n in v8, v9 do
                if u21[n] == nil then
                    u20[n] = nil
                end
            end

            if not v3.fit then
                v8 = u6(a1_2)
            else
                local maxWidth = v3.maxWidth

                if not Reactive.isBinding(maxWidth) then
                    v9 = if not Reactive.isSignal(maxWidth) then maxWidth else maxWidth(a1_2)
                else
                    u25[maxWidth] = true
                    v9 = maxWidth:getValue()
                end

                v8 = v9 or 0
            end

            syncSubscriptions(u25)

            if v8 <= 0 then
                return
            end

            local Offset = if not v5 then a2_2 else v5.Offset
            local fit = false

            if u29 ~= nil then
                fit = true

                if u29.width ~= v8 then
                    fit = not u29.result.wrapped

                    if fit then
                        fit = false

                        if u29.result.naturalWidth <= v8 then
                            fit = v3.fit

                            if not fit then
                                fit = true

                                if v4 ~= nil then
                                    fit = v4 == Enum.HorizontalAlignment.Left
                                end
                            end
                        end
                    end
                end
            end

            local v10 = false

            if u29 ~= nil then
                v10 = fit

                if v10 then
                    v10 = false

                    if u29.fit == v3.fit then
                        v10 = false

                        if u29.mergeText == v3.mergeText then
                            v10 = false

                            if u29.alignment == v4 then
                                v10 = false

                                if u29.padding == Offset then
                                    v10 = u29.reportVersion == v6
                                end
                            end
                        end
                    end
                end
            end

            recordCallbacks(v7)

            if v10 and Reconcile.sameContent(u29.items, v7) then
                u29.items = v7
                u29.width = v8

                return
            end

            if not v10 then
                v1 = layout(
                    v7,
                    v8,
                    {
                        HorizontalAlignment = v4,
                        VerticalPadding = Offset,
                        fitContent = v3.fit,
                        mergeText = v3.mergeText,
                    },
                    {
                        measureText = a1.latest.measureText,
                        tokens = a3_2,
                        reportedSize = reportedSize,
                    }
                )
                a1.emit({type = "layoutPass"})
                table.clear(u22)

                for m, i5 in v1.fragments do
                    u22[i5.leafKey] = i5.size
                end
            elseif v3.mergeText then
                v1 = layout(
                    v7,
                    v8,
                    {
                        HorizontalAlignment = v4,
                        VerticalPadding = Offset,
                        fitContent = v3.fit,
                        mergeText = v3.mergeText,
                    },
                    {
                        measureText = a1.latest.measureText,
                        tokens = a3_2,
                        reportedSize = reportedSize,
                    }
                )
                a1.emit({type = "layoutPass"})
                table.clear(u22)

                for i6, i7 in v1.fragments do
                    u22[i7.leafKey] = i7.size
                end
            elseif Reconcile.needsRelayout(u29.items, v7) then
                v1 = layout(
                    v7,
                    v8,
                    {
                        HorizontalAlignment = v4,
                        VerticalPadding = Offset,
                        fitContent = v3.fit,
                        mergeText = v3.mergeText,
                    },
                    {
                        measureText = a1.latest.measureText,
                        tokens = a3_2,
                        reportedSize = reportedSize,
                    }
                )
                a1.emit({type = "layoutPass"})
                table.clear(u22)

                for i8, i9 in v1.fragments do
                    u22[i9.leafKey] = i9.size
                end
            else
                v1 = Reconcile.rebind(u29.result, v7)
            end

            a2.sync((toSlots(v1)))
            a3({fit = v3.fit, width = v1.contentWidth, height = v1.height})

            u29 = {
                items = v7,
                result = v1,
                width = v8,
                fit = v3.fit,
                mergeText = v3.mergeText,
                alignment = v4,
                padding = Offset,
                reportVersion = v6,
            }
        end,
        setWidth = v1,
        destroy = function() -- Line: 489; upvalues: u13 (val)
            for i, j in u13 do
                j()
            end

            table.clear(u13)
        end,
    }
end

local function offsetWidth(a1) -- Line: 504; upvalues: uiScale (val); types: a1: userdata
    local v1 = uiScale(a1)

    if v1 == 0 then
        return 0
    end

    return a1.AbsoluteSize.X / v1
end

local u67 = React.memo(function(a1)
    -- Line: 509
    -- upvalues: Foundation (val), React (val), ViewRecyclerReact (val), createLayoutController (val), uiScale (val)
    -- upvalues: RunService (val), Signals (val)
    -- types: a1: table
    local inputs = a1.inputs
    local u5 = Foundation.Hooks.useTokens()
    local u9 = React.useRef(nil)
    local u13 = ViewRecyclerReact.useRectPlacement(u9)
    local v1, u18 = React.useBinding({fit = false, width = 0, height = 0})
    local u22 = React.useRef(nil)
    local Small = u5.Gap.Small
    local v2 = {inputs, u13, Small, u5}

    React.useLayoutEffect(
        function()
            -- Line: 518
            -- upvalues: createLayoutController (upval), inputs (val), u13 (val), u18 (val), u22 (val), u9 (val)
            -- upvalues: uiScale (upval), RunService (upval), Signals (upval), Small (val), u5 (val)
            local u4 = createLayoutController(inputs, u13, u18)
            u22.current = u4
            local current = u9.current
            local u41 = nil

            if current ~= nil then
                local v1
                local v2 = uiScale(current)

                u4.setWidth(if v2 ~= 0 then current.AbsoluteSize.X / v2 else 0)

                if v1 == 0
                    and not current:IsDescendantOf(game)
                    and not inputs.sizing(false).fit then
                    local u31 = 0
                    local u32 = nil
                    u32 = RunService.Heartbeat:Connect(function()
                        -- Line: 533
                        -- upvalues: current (val), uiScale (upval), u31 (ref), u32 (ref), u41 (ref), u4 (val)
                        local v1 = uiScale(current)
                        local v2 = if v1 ~= 0 then current.AbsoluteSize.X / v1 else 0

                        if current:IsDescendantOf(game) then
                            u31 = u31 + 1
                        end

                        if v2 > 0 or u31 > 60 then
                            u32:Disconnect()

                            u41 = nil
                            u4.setWidth(v2)
                        end
                    end)
                    u41 = u32
                end
            end

            local u46 = Signals.createEffect(function(a1) -- Line: 547; upvalues: u4 (val), Small (upval), u5 (upval)
                u4.run(a1, Small, u5)
            end)

            return function() -- Line: 550; upvalues: u41 (ref), u46 (val), u4 (val), u22 (upval)
                if u41 ~= nil then
                    u41:Disconnect()
                end

                u46()
                u4.destroy()

                u22.current = nil
            end
        end,
        v2
    )

    React.useLayoutEffect(function() -- Line: 560; upvalues: inputs (val)
        inputs.emit({type = "hostRender"})
    end)

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = v1:map(function(a1) -- Line: 573; types: a1: table
                if a1.fit then
                    return (UDim2.fromOffset(math.ceil(a1.width), a1.height))
                end

                return (UDim2.new(1, 0, 0, a1.height))
            end),
            ref = u9,
            [React.Change.AbsoluteSize] = React.useCallback(
                function(a1) -- Line: 564; upvalues: u22 (val), uiScale (upval); types: a1: userdata
                    local current = u22.current

                    if current ~= nil then
                        local setWidth = current.setWidth
                        local v1 = uiScale(a1)

                        setWidth(if v1 ~= 0 then a1.AbsoluteSize.X / v1 else 0)
                    end
                end,
                {}
            ),
        }
    )
end)

local function poolKind(a1) -- Line: 586; upvalues: ViewTypes (val)
    return ViewTypes.getName(a1) or "unknown"
end

return function(a1)
    -- Line: 592
    -- upvalues: warnOnce (val), u60 (val), React (val), Signals (val), measureText (val), ViewTypes (val)
    -- upvalues: ViewRecyclerReact (val), u67 (val)
    -- types: a1: table
    local elements = a1.elements

    if a1.Elements ~= nil then
        warnOnce("RecycledInlineLayout: InlineLayout ignores `Elements`, the old InlineLayout's prop; pass `elements`")
    elseif elements == nil then
        warnOnce("RecycledInlineLayout: InlineLayout has no `elements`, so it shows nothing")
    end

    local u13 = elements or u60
    local u19 = React.useState(function()
        -- Line: 600
        -- upvalues: Signals (upval), u13 (ref), a1 (val), measureText (upval)
        local v1, v2 = Signals.createSignal(u13)
        local v3, v4 = Signals.createSignal(a1.HorizontalAlignment)
        local v5, v6 = Signals.createSignal(a1.VerticalPadding)
        local v7, v8 = Signals.createSignal(
            {
                fit = a1.width == "fit",
                maxWidth = a1.maxWidth,
                mergeText = a1.mergeText == true,
            },
            function(a1, a2) -- Line: 606; types: a1: table, a2: table
                local v1 = false

                if a1.fit == a2.fit then
                    v1 = false

                    if a1.maxWidth == a2.maxWidth then
                        v1 = a1.mergeText == a2.mergeText
                    end
                end

                return v1
            end
        )
        local u39 = {diagnostics = a1.__diagnostics}
        local __measureText = a1.__measureText or measureText
        u39.measureText = __measureText

        return {
            elements = v1,
            setElements = v2,
            alignment = v3,
            setAlignment = v4,
            padding = v5,
            setPadding = v6,
            sizing = v7,
            setSizing = v8,
            latest = u39,
            emit = function(a1) -- Line: 621; upvalues: u39 (val); types: a1: table
                local diagnostics = u39.diagnostics

                if diagnostics ~= nil then
                    diagnostics(a1)
                end
            end,
        }
    end)
    u19.latest.diagnostics = a1.__diagnostics

    React.useLayoutEffect(function() -- Line: 631; upvalues: u19 (val), a1 (val), measureText (upval), u13 (ref)
        local latest = u19.latest
        local __measureText = a1.__measureText or measureText
        latest.measureText = __measureText

        u19.setAlignment(a1.HorizontalAlignment)
        u19.setPadding(a1.VerticalPadding)

        u19.setSizing({
            fit = a1.width == "fit",
            maxWidth = a1.maxWidth,
            mergeText = a1.mergeText == true,
        })

        u19.setElements(u13)
    end)

    local u30 = React.useCallback(
        function(a1) -- Line: 639; upvalues: u19 (val), ViewTypes (upval)
            if a1.kind == "poolChanged" then
                u19.emit({
                    type = "pool",
                    action = a1.action,
                    kind = ViewTypes.getName(a1.itemViewType) or "unknown",
                })
            end
        end,
        {}
    )
    local u32 = a1.maxPoolSize or 8

    return (React.useMemo(
        function()
            -- Line: 648
            -- upvalues: React (upval), ViewRecyclerReact (upval), u32 (val), u30 (val), u67 (upval), u19 (val)
            return React.createElement(
                ViewRecyclerReact.RecyclingScope,
                {maxPoolSize = u32, diagnostics = u30},
                {
                    Host = React.createElement(
                        u67,
                        {inputs = u19}
                    ),
                }
            )
        end,
        {u19, u32, u30}
    ))
end