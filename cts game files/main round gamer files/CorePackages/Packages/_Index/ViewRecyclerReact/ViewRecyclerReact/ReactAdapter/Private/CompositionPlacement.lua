-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.Private.CompositionPlacement
-- Decompile time: 42.20 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact08
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local ViewRecycler = require(ViewRecyclerReact.Parent.ViewRecycler)
local Destination = require(script.Parent.Destination)
local Placement = require(script.Parent.Placement)
local PlacementKind = require(script.Parent.PlacementKind)

require(ViewRecyclerReact.Parent.React)
require(script.Parent.RecyclableView)
require(script.Parent.RecyclableViewRegistry)

local Signals = require(ViewRecyclerReact.Parent.Signals)
local VacantHosts = nil

if FFlagViewRecyclerReact084 then
    VacantHosts = require(ViewRecyclerReact.Parent.ViewRecyclerRoblox).Internal.VacantHosts
end

local v1 = {}

local function compositeKey(a1, a2) -- Line: 116; types: a1: string, a2: number
    return (("%*:%*:%*"):format(#a1, a1, a2))
end

function v1.new(a1)
    -- Line: 120
    -- upvalues: FFlagViewRecyclerReact084 (val), Placement (val), VacantHosts (ref), FFlagViewRecyclerReact08 (val)
    -- upvalues: ViewRecycler (val), Destination (val), PlacementKind (val), Signals (val)
    local markDirtyOnChange, slotFor, u16, u39, u40
    local u2 = nil
    local u31 = nil

    if not FFlagViewRecyclerReact084 then
        u16 = nil
        u31 = nil

        if not FFlagViewRecyclerReact08 then
            u31 = ViewRecycler.Adapter.createSlotBinder({
                recyclingScope = a1,
                prepareDesiredAssignment = function(a1) -- Line: 141
                    local value = a1.value
                    local v1 = {}
                    local key = value.parentAssignment.key
                    v1.key = ("%*:%*:%*"):format(#key, key, (tonumber(a1.key)))
                    v1.value = value.itemSignal

                    return v1
                end,
            })
        else
            u16 = Placement.new(
                a1,
                {name = "CompositionPlacement", namespace = "composition"}
            )
        end
    else
        u16 = Placement.new(
            a1,
            {name = "CompositionPlacement", namespace = "composition"}
        )
        u2 = VacantHosts.forScope(a1)
    end

    local u32 = {}
    local u45 = nil

    if not FFlagViewRecyclerReact084 then
        u39 = nil
        u40 = nil
        u45 = nil

        if not FFlagViewRecyclerReact08 then
            u45 = {}
        else
            u39 = {}
            u40 = {}
        end
    else
        u39 = {}
        u40 = {}
    end

    local u49 = setmetatable(
        {},
        {__mode = "k"}
    )
    local u50 = 1
    local u51 = {}
    local u52 = false
    local u53 = 0
    local u58 = nil

    if not FFlagViewRecyclerReact084 then
        u58 = nil

        if not FFlagViewRecyclerReact08 then
            u58 = false
        end
    end

    local u59 = false
    local u63 = nil
    local desiredFor = nil
    local makeState = nil

    if not FFlagViewRecyclerReact084 then
        slotFor = nil
        desiredFor = nil
        makeState = nil

        if not FFlagViewRecyclerReact08 then
            function desiredFor(a1) -- Line: 258; upvalues: u32 (val); types: a1: number
                local v1 = u32[a1]

                if v1 == nil then
                    return nil
                end

                local v2 = v1.parentSignal(false)
                local active = v1.active
                local v3 = true

                if active ~= nil then
                    v3 = if type(active) ~= "function" then active else active(false)
                end

                if v3 and v2 ~= nil and v1.placeholder ~= nil then
                    return {
                        placementId = a1,
                        placement = v1,
                        parentAssignment = v2,
                        placeholder = v1.placeholder,
                    }
                end

                return nil
            end

            function makeState(a1, a2)
                -- Line: 277
                -- upvalues: PlacementKind (upval), u63 (ref)
                -- types: a1: table, a2: table
                return table.freeze({
                    assignment = a2,
                    destination = table.freeze({
                        kind = PlacementKind.Composition,
                        placementId = a1.placementId,
                        placeholder = a1.placeholder,
                        automaticSize = Enum.AutomaticSize.XY,
                        compositionPlacement = u63,
                    }),
                })
            end
        else
            function slotFor(a1)
                -- Line: 225
                -- upvalues: u32 (val), u39 (ref), Destination (upval), u40 (ref)
                -- types: a1: number
                local v1 = u32[a1]

                if v1 == nil then
                    return nil
                end

                local v2 = v1.parentSignal(false)
                local v3 = v1.viewType(false)
                local placeholder = v1.placeholder

                if v3 ~= nil and v2 ~= nil and placeholder ~= nil then
                    local v4 = u39[a1]

                    if v4 == nil or v4.placeholder ~= placeholder then
                        v4 = table.freeze({
                            kind = Destination.Kind.Composition,
                            placementId = a1,
                            placeholder = placeholder,
                            automaticSize = Enum.AutomaticSize.XY,
                        })
                        u39[a1] = v4
                    end

                    local v5 = u40[a1]
                    local v6 = {key = tostring(a1), viewType = v3, value = v1.itemSignal}
                    local key = v2.key
                    v6.assignmentKey = ("%*:%*:%*"):format(#key, key, a1)
                    local v7 = false

                    if v5 ~= nil then
                        v7 = v5 ~= v2
                    end

                    v6.changed = v7
                    v6.destination = v4

                    return v6, v2
                end

                return nil
            end
        end
    else
        function slotFor(a1)
            -- Line: 189
            -- upvalues: u32 (val), u39 (ref), Destination (upval), u2 (ref), u40 (ref)
            -- types: a1: number
            local v1 = u32[a1]

            if v1 == nil then
                return nil
            end

            local v2 = v1.parentSignal(false)
            local v3 = v1.viewType(false)
            local placeholder = v1.placeholder

            if v3 ~= nil and v2 ~= nil and placeholder ~= nil then
                local v4 = u39[a1]

                if v4 == nil or v4.placeholder ~= placeholder then
                    v4 = table.freeze({
                        kind = Destination.Kind.Composition,
                        placementId = a1,
                        placeholder = placeholder,
                        automaticSize = Enum.AutomaticSize.XY,
                        vacantHosts = u2,
                    })
                    u39[a1] = v4
                end

                local v5 = u40[a1]
                local v6 = {key = tostring(a1), viewType = v3, value = v1.itemSignal}
                local key = v2.key
                v6.assignmentKey = ("%*:%*:%*"):format(#key, key, a1)
                local v7 = false

                if v5 ~= nil then
                    v7 = v5 ~= v2
                end

                v6.changed = v7
                v6.destination = v4

                return v6, v2
            end

            return nil
        end
    end

    local function reconcileDirty()
        -- Line: 294
        -- upvalues: u51 (val), FFlagViewRecyclerReact084 (upval), FFlagViewRecyclerReact08 (upval), slotFor (ref)
        -- upvalues: u39 (ref), desiredFor (ref), u45 (ref), u16 (ref), u31 (ref), u40 (ref), u58 (ref), makeState (ref)
        local source, v1, v2, v3, v4, v5, v6, v7
        local v8 = {}

        for i in u51 do
            table.insert(v8, i)
        end

        table.sort(v8)

        local v9 = nil

        if not FFlagViewRecyclerReact084 then
            v9 = nil

            if not FFlagViewRecyclerReact08 then
                v9 = {}
            end
        end

        local v10 = {}
        local v11 = {}

        if not FFlagViewRecyclerReact084 then
            v7 = nil

            if FFlagViewRecyclerReact08 then
                v7 = {}
            end
        else
            v7 = {}
        end

        local v12 = v8
        local v13 = nil
        local v14 = nil

        for j, k in v12, v13, v14 do
            if not FFlagViewRecyclerReact084 then
                v1 = nil
                v2 = nil
            else
                v5, v6 = slotFor(k)
                v1 = v5
                v2 = v6
            end

            v5 = if not FFlagViewRecyclerReact084 then FFlagViewRecyclerReact08 else v1 ~= nil

            if not v5 then
                if not FFlagViewRecyclerReact084 then
                    v3 = desiredFor(k)
                    v4 = u45[k]

                    if v3 ~= nil then
                        v9[k] = v3
                        source = if v4 == nil
                            or v4.source.parentAssignment ~= v3.parentAssignment
                                or v4.source.itemSignal ~= v3.placement.itemSignal then
                            table.freeze({
                                parentAssignment = v3.parentAssignment,
                                itemSignal = v3.placement.itemSignal,
                            })
                        else
                            v4.source

                        table.insert(
                            v11,
                            {
                                key = tostring(k),
                                value = source,
                                viewType = v3.placement.viewType,
                                placementId = k,
                            }
                        )
                    elseif v4 ~= nil then
                        table.insert(v10, (tostring(k)))
                    end
                else
                    u39[k] = nil
                    table.insert(v10, (tostring(k)))
                end
            elseif not FFlagViewRecyclerReact084 then
                v5, v6 = slotFor(k)
                v1 = v5

                if v1 == nil then
                    u39[k] = nil
                    table.insert(v10, (tostring(k)))
                else
                    table.insert(v11, v1)

                    v7[k] = v6
                end
            else
                table.insert(v11, v1)

                v7[k] = v2
            end
        end

        table.clear(u51)

        v14 = nil
        local v15 = nil

        if not FFlagViewRecyclerReact084 then
            v12 = nil
            v13 = nil
            v14 = nil
            v15 = nil

            if not FFlagViewRecyclerReact08 then
                local success_3, err_3 = pcall(u31.apply, v10, v11)
                v14 = success_3
                v15 = err_3
            else
                local success_2, err_2 = pcall(u16.exchange, v10, v11)
                v12 = success_2
                v13 = err_2
            end
        else
            local success, err = pcall(u16.exchange, v10, v11)
            v12 = success
            v13 = err
        end

        if not (if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then v14 else v12
        else
            v12) then
            for n, m in v8 do
                u51[m] = true
            end

            error(if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then v15 else v13 else v13, 0)
        end

        local v16 = v8
        v2 = nil

        for i5, i6 in v16, nil, v2 do
            if FFlagViewRecyclerReact084 or FFlagViewRecyclerReact08 then
                u40[i6] = v7[i6]
            elseif v9[i6] == nil then
                u45[i6] = nil
            end
        end

        if not FFlagViewRecyclerReact084 and not FFlagViewRecyclerReact08 then
            local assignment, state, v17, v18
            v16 = {}

            for i7, i8 in v15.entered do
                u45[i8.placementId] = {view = i8.view, source = i8.value}
                v16[i8.view] = true
            end

            for i9, i10 in v15.updated do
                v6 = u45[i10.placementId]
                v6.source = i10.value
            end

            u58 = true

            for i11, i12 in v15.departed do
                i12.transition(nil)
            end

            v2 = nil
            v3 = nil

            for i13, i14 in v8, v2, v3 do
                v6 = v9[i14]
                v17 = u45[i14]

                if v6 ~= nil and v17 ~= nil then
                    assignment = u31.get((tostring(i14))).assignment
                    state = v17.state

                    if v16[v17.view]
                        or state == nil
                        or state.assignment ~= assignment
                        or state.destination.placeholder ~= v6.placeholder then
                        v18 = makeState(v6, assignment)
                        v17.state = v18

                        v17.view.transition(v18)
                    end
                end
            end

            u58 = false
        end
    end

    local function u106()
        -- Line: 453
        -- upvalues: u59 (ref), u52 (ref), FFlagViewRecyclerReact084 (upval), FFlagViewRecyclerReact08 (upval)
        -- upvalues: u58 (ref), u51 (val), reconcileDirty (val)
        if not u59 and not u52 then
            if not FFlagViewRecyclerReact084 and not FFlagViewRecyclerReact08 then
                assert(not u58, "CompositionPlacement: cannot flush after a publication failure")
            end

            u52 = true
            local success, err = pcall(function() -- Line: 464; upvalues: u51 (upval), reconcileDirty (upval)
                while next(u51) ~= nil do
                    reconcileDirty()
                end
            end)
            u52 = false

            if not success then
                error(err, 0)
            end
        end
    end

    local function u110() -- Line: 475; upvalues: u59 (ref), u51 (val), u53 (ref), u52 (ref), u106 (ref)
        if not u59 and next(u51) ~= nil and u53 == 0 and not u52 then
            u106()
        end
    end

    local function markDirty(a1) -- Line: 481; upvalues: u59 (ref), u51 (val), u110 (ref); types: a1: number
        if not u59 then
            u51[a1] = true
            u110()
        end
    end

    if not FFlagViewRecyclerReact084 then
        markDirtyOnChange = nil

        if FFlagViewRecyclerReact08 then
            function markDirtyOnChange(a1, a2)
                -- Line: 505
                -- upvalues: Signals (upval), u59 (ref), u51 (val), u110 (ref)
                -- types: a1: number
                local u2 = nil
                local u3 = false

                return (Signals.createEffect(function(a1_2)
                    -- Line: 508
                    -- upvalues: a2 (val), u3 (ref), u2 (ref), a1 (val), u59 (upval), u51 (upval), u110 (upval)
                    local v1 = a2(a1_2)

                    if not u3 or u2 ~= v1 then
                        u3 = true
                        u2 = v1

                        if not u59 then
                            u51[a1] = true
                            u110()
                        end
                    end
                end))
            end
        end
    else
        function markDirtyOnChange(a1, a2)
            -- Line: 490
            -- upvalues: Signals (upval), u59 (ref), u51 (val), u110 (ref)
            -- types: a1: number
            local u2 = nil
            local u3 = false

            return (Signals.createEffect(function(a1_2)
                -- Line: 493
                -- upvalues: a2 (val), u3 (ref), u2 (ref), a1 (val), u59 (upval), u51 (upval), u110 (upval)
                local v1 = a2(a1_2)

                if not u3 or u2 ~= v1 then
                    u3 = true
                    u2 = v1

                    if not u59 then
                        u51[a1] = true
                        u110()
                    end
                end
            end))
        end
    end

    local function u120(a1) -- Line: 520; upvalues: u53 (ref), u110 (ref)
        u53 = u53 + 1
        local v1 = table.pack(pcall(a1))
        u53 = u53 - 1

        if not v1[1] then
            error(v1[2], 0)
        end

        u110()

        return table.unpack(v1, 2, v1.n)
    end

    u63 = {
        register = if not FFlagViewRecyclerReact084 then
            if not FFlagViewRecyclerReact08 then
                function(a1, a2, a3, a4, a5, a6)
                    -- Line: 697
                    -- upvalues: u120 (ref), u59 (ref), u49 (val), u50 (ref), u32 (val), Signals (upval), u51 (val)
                    -- upvalues: u110 (ref)
                    return u120(function()
                        -- Line: 698
                        -- upvalues: u59 (upval), u49 (upval), a2 (val), u50 (upval), u32 (upval), a1 (val), a3 (val)
                        -- upvalues: a4 (val), a5 (val), a6 (val), Signals (upval), u51 (upval), u110 (upval)
                        -- upvalues: u120 (upval)
                        assert(not u59, "CompositionPlacement: cannot register after destroy")

                        local u8 = u49[a2]

                        if u8 == nil then
                            u8 = u50
                            u50 = u50 + 1
                            u49[a2] = u8
                        end

                        assert(u32[u8] == nil, "CompositionPlacement: placement is already registered")

                        local u22 = {
                            viewType = a1,
                            parentSignal = a3,
                            itemSignal = a4,
                            placeholder = a5,
                            active = a6,
                        }
                        u32[u8] = u22

                        local function subscribeActive()
                            -- Line: 720
                            -- upvalues: u22 (val), Signals (upval), u8 (ref), u59 (upval), u51 (upval), u110 (upval)
                            if type(u22.active) == "function" then
                                u22.disposeActiveEffect = Signals.createEffect(function(a1)
                                    -- Line: 722
                                    -- upvalues: u22 (upval), u8 (upval), u59 (upval), u51 (upval), u110 (upval)
                                    u22.active(a1)

                                    local v1 = u8

                                    if not u59 then
                                        u51[v1] = true
                                        u110()
                                    end
                                end)
                            end
                        end

                        if type(u22.active) == "function" then
                            u22.disposeActiveEffect = Signals.createEffect(function(a1)
                                -- Line: 722
                                -- upvalues: u22 (val), u8 (ref), u59 (upval), u51 (upval), u110 (upval)
                                u22.active(a1)

                                local v1 = u8

                                if not u59 then
                                    u51[v1] = true
                                    u110()
                                end
                            end)
                        end

                        local u38 = nil
                        local u39 = false
                        u22.disposeParentAssignmentEffect = Signals.createEffect(function(a1)
                            -- Line: 731
                            -- upvalues: a3 (upval), u39 (ref), u38 (ref), u8 (ref), u59 (upval), u51 (upval)
                            -- upvalues: u110 (upval)
                            local v1 = a3(a1)

                            if not u39 or u38 ~= v1 then
                                u39 = true
                                u38 = v1
                                local v2 = u8

                                if not u59 then
                                    u51[v2] = true
                                    u110()
                                end
                            end
                        end)
                        local v1 = u8

                        if not u59 then
                            u51[v1] = true
                            u110()
                        end

                        local u52 = true

                        return {
                            setActive = function(a1)
                                -- Line: 743
                                -- upvalues: u120 (upval), u52 (ref), u59 (upval), u22 (val), Signals (upval), u8 (ref)
                                -- upvalues: u51 (upval), u110 (upval)
                                u120(function()
                                    -- Line: 744
                                    -- upvalues: u52 (upval), u59 (upval), u22 (upval), a1 (val), Signals (upval)
                                    -- upvalues: u8 (upval), u51 (upval), u110 (upval)
                                    if u52 and not u59 and u22.active ~= a1 then
                                        if u22.disposeActiveEffect ~= nil then
                                            u22.disposeActiveEffect()

                                            u22.disposeActiveEffect = nil
                                        end

                                        u22.active = a1

                                        if type(u22.active) == "function" then
                                            u22.disposeActiveEffect = Signals.createEffect(function(a1)
                                                -- Line: 722
                                                -- upvalues: u22 (upval), u8 (upval), u59 (upval), u51 (upval)
                                                -- upvalues: u110 (upval)
                                                u22.active(a1)

                                                local v1 = u8

                                                if not u59 then
                                                    u51[v1] = true
                                                    u110()
                                                end
                                            end)
                                        end

                                        local v1 = u8

                                        if not u59 then
                                            u51[v1] = true
                                            u110()
                                        end
                                    end
                                end)
                            end,
                            setPlaceholder = function(a1)
                                -- Line: 757
                                -- upvalues: u120 (upval), u52 (ref), u59 (upval), u22 (val), u8 (ref), u51 (upval)
                                -- upvalues: u110 (upval)
                                u120(function()
                                    -- Line: 758
                                    -- upvalues: u52 (upval), u59 (upval), u22 (upval), a1 (val), u8 (upval)
                                    -- upvalues: u51 (upval), u110 (upval)
                                    if u52 and not u59 and u22.placeholder ~= a1 then
                                        u22.placeholder = a1
                                        local v1 = u8

                                        if not u59 then
                                            u51[v1] = true
                                            u110()
                                        end
                                    end
                                end)
                            end,
                            setItemSignal = function(a1)
                                -- Line: 769
                                -- upvalues: u120 (upval), u52 (ref), u59 (upval), u22 (val), u8 (ref), u51 (upval)
                                -- upvalues: u110 (upval)
                                u120(function()
                                    -- Line: 770
                                    -- upvalues: u52 (upval), u59 (upval), u22 (upval), a1 (val), u8 (upval)
                                    -- upvalues: u51 (upval), u110 (upval)
                                    if u52 and not u59 and u22.itemSignal ~= a1 then
                                        u22.itemSignal = a1
                                        local v1 = u8

                                        if not u59 then
                                            u51[v1] = true
                                            u110()
                                        end
                                    end
                                end)
                            end,
                            unregister = function()
                                -- Line: 777
                                -- upvalues: u120 (upval), u52 (ref), u59 (upval), u22 (val), u32 (upval), u8 (ref)
                                -- upvalues: u51 (upval), u110 (upval)
                                u120(function()
                                    -- Line: 778
                                    -- upvalues: u52 (upval), u59 (upval), u22 (upval), u32 (upval), u8 (upval)
                                    -- upvalues: u51 (upval), u110 (upval)
                                    if not u52 then
                                        return
                                    end

                                    u52 = false

                                    if u59 then
                                        return
                                    end

                                    if u22.disposeActiveEffect ~= nil then
                                        u22.disposeActiveEffect()
                                    end

                                    if u22.disposeParentAssignmentEffect ~= nil then
                                        u22.disposeParentAssignmentEffect()
                                    end

                                    u32[u8] = nil
                                    local v1 = u8

                                    if not u59 then
                                        u51[v1] = true
                                        u110()
                                    end
                                end)
                            end,
                        }
                    end)
                end
            else
                function(a1, a2, a3, a4, a5)
                    -- Line: 610
                    -- upvalues: u120 (ref), u59 (ref), u49 (val), u50 (ref), u32 (val), markDirtyOnChange (ref)
                    -- upvalues: u51 (val), u110 (ref)
                    return u120(function()
                        -- Line: 611
                        -- upvalues: u59 (upval), u49 (upval), a2 (val), u50 (upval), u32 (upval), a1 (val), a3 (val)
                        -- upvalues: a4 (val), a5 (val), markDirtyOnChange (upval), u51 (upval), u110 (upval)
                        -- upvalues: u120 (upval)
                        assert(not u59, "CompositionPlacement: cannot register after destroy")

                        local u8 = u49[a2]

                        if u8 == nil then
                            u8 = u50
                            u50 = u50 + 1
                            u49[a2] = u8
                        end

                        assert(u32[u8] == nil, "CompositionPlacement: placement is already registered")

                        local u22 = {viewType = a1, parentSignal = a3, itemSignal = a4, placeholder = a5}
                        u32[u8] = u22
                        u22.disposeViewTypeEffect = markDirtyOnChange(u8, a1)
                        u22.disposeParentAssignmentEffect = markDirtyOnChange(u8, a3)
                        local v1 = u8

                        if not u59 then
                            u51[v1] = true
                            u110()
                        end

                        local u43 = true

                        return {
                            setViewType = function(a1)
                                -- Line: 638
                                -- upvalues: u120 (upval), u43 (ref), u59 (upval), u22 (val), markDirtyOnChange (upval)
                                -- upvalues: u8 (ref)
                                u120(function()
                                    -- Line: 639
                                    -- upvalues: u43 (upval), u59 (upval), u22 (upval), a1 (val)
                                    -- upvalues: markDirtyOnChange (upval), u8 (upval)
                                    if u43 and not u59 and u22.viewType ~= a1 then
                                        if u22.disposeViewTypeEffect ~= nil then
                                            u22.disposeViewTypeEffect()
                                        end

                                        u22.viewType = a1
                                        u22.disposeViewTypeEffect = markDirtyOnChange(u8, a1)
                                    end
                                end)
                            end,
                            setPlaceholder = function(a1)
                                -- Line: 651
                                -- upvalues: u120 (upval), u43 (ref), u59 (upval), u22 (val), u8 (ref), u51 (upval)
                                -- upvalues: u110 (upval)
                                u120(function()
                                    -- Line: 652
                                    -- upvalues: u43 (upval), u59 (upval), u22 (upval), a1 (val), u8 (upval)
                                    -- upvalues: u51 (upval), u110 (upval)
                                    if u43 and not u59 and u22.placeholder ~= a1 then
                                        u22.placeholder = a1
                                        local v1 = u8

                                        if not u59 then
                                            u51[v1] = true
                                            u110()
                                        end
                                    end
                                end)
                            end,
                            setItemSignal = function(a1)
                                -- Line: 663
                                -- upvalues: u120 (upval), u43 (ref), u59 (upval), u22 (val), u8 (ref), u51 (upval)
                                -- upvalues: u110 (upval)
                                u120(function()
                                    -- Line: 664
                                    -- upvalues: u43 (upval), u59 (upval), u22 (upval), a1 (val), u8 (upval)
                                    -- upvalues: u51 (upval), u110 (upval)
                                    if u43 and not u59 and u22.itemSignal ~= a1 then
                                        u22.itemSignal = a1
                                        local v1 = u8

                                        if not u59 then
                                            u51[v1] = true
                                            u110()
                                        end
                                    end
                                end)
                            end,
                            unregister = function()
                                -- Line: 675
                                -- upvalues: u120 (upval), u43 (ref), u59 (upval), u22 (val), u32 (upval), u8 (ref)
                                -- upvalues: u51 (upval), u110 (upval)
                                u120(function()
                                    -- Line: 676
                                    -- upvalues: u43 (upval), u59 (upval), u22 (upval), u32 (upval), u8 (upval)
                                    -- upvalues: u51 (upval), u110 (upval)
                                    if not u43 then
                                        return
                                    end

                                    u43 = false

                                    if u59 then
                                        return
                                    end

                                    if u22.disposeViewTypeEffect ~= nil then
                                        u22.disposeViewTypeEffect()
                                    end

                                    if u22.disposeParentAssignmentEffect ~= nil then
                                        u22.disposeParentAssignmentEffect()
                                    end

                                    u32[u8] = nil
                                    local v1 = u8

                                    if not u59 then
                                        u51[v1] = true
                                        u110()
                                    end
                                end)
                            end,
                        }
                    end)
                end
        else
            function(a1, a2, a3, a4, a5)
                -- Line: 534
                -- upvalues: u120 (ref), u59 (ref), u49 (val), u50 (ref), u32 (val), markDirtyOnChange (ref), u51 (val)
                -- upvalues: u110 (ref)
                return u120(function()
                    -- Line: 535
                    -- upvalues: u59 (upval), u49 (upval), a2 (val), u50 (upval), u32 (upval), a1 (val), a3 (val)
                    -- upvalues: a4 (val), a5 (val), markDirtyOnChange (upval), u51 (upval), u110 (upval), u120 (upval)
                    assert(not u59, "CompositionPlacement: cannot register after destroy")

                    local u8 = u49[a2]

                    if u8 == nil then
                        u8 = u50
                        u50 = u50 + 1
                        u49[a2] = u8
                    end

                    assert(u32[u8] == nil, "CompositionPlacement: placement is already registered")

                    local u22 = {viewType = a1, parentSignal = a3, itemSignal = a4, placeholder = a5}
                    u32[u8] = u22
                    u22.disposeViewTypeEffect = markDirtyOnChange(u8, a1)
                    u22.disposeParentAssignmentEffect = markDirtyOnChange(u8, a3)
                    local v1 = u8

                    if not u59 then
                        u51[v1] = true
                        u110()
                    end

                    local u43 = true

                    return {
                        setViewType = function(a1)
                            -- Line: 559
                            -- upvalues: u120 (upval), u43 (ref), u59 (upval), u22 (val), markDirtyOnChange (upval)
                            -- upvalues: u8 (ref)
                            u120(function()
                                -- Line: 560
                                -- upvalues: u43 (upval), u59 (upval), u22 (upval), a1 (val), markDirtyOnChange (upval)
                                -- upvalues: u8 (upval)
                                if u43 and not u59 and u22.viewType ~= a1 then
                                    if u22.disposeViewTypeEffect ~= nil then
                                        u22.disposeViewTypeEffect()
                                    end

                                    u22.viewType = a1
                                    u22.disposeViewTypeEffect = markDirtyOnChange(u8, a1)
                                end
                            end)
                        end,
                        setPlaceholder = function(a1)
                            -- Line: 571
                            -- upvalues: u120 (upval), u43 (ref), u59 (upval), u22 (val), u8 (ref), u51 (upval)
                            -- upvalues: u110 (upval)
                            u120(function()
                                -- Line: 572
                                -- upvalues: u43 (upval), u59 (upval), u22 (upval), a1 (val), u8 (upval), u51 (upval)
                                -- upvalues: u110 (upval)
                                if u43 and not u59 and u22.placeholder ~= a1 then
                                    u22.placeholder = a1
                                    local v1 = u8

                                    if not u59 then
                                        u51[v1] = true
                                        u110()
                                    end
                                end
                            end)
                        end,
                        setItemSignal = function(a1)
                            -- Line: 579
                            -- upvalues: u120 (upval), u43 (ref), u59 (upval), u22 (val), u8 (ref), u51 (upval)
                            -- upvalues: u110 (upval)
                            u120(function()
                                -- Line: 580
                                -- upvalues: u43 (upval), u59 (upval), u22 (upval), a1 (val), u8 (upval), u51 (upval)
                                -- upvalues: u110 (upval)
                                if u43 and not u59 and u22.itemSignal ~= a1 then
                                    u22.itemSignal = a1
                                    local v1 = u8

                                    if not u59 then
                                        u51[v1] = true
                                        u110()
                                    end
                                end
                            end)
                        end,
                        unregister = function()
                            -- Line: 587
                            -- upvalues: u120 (upval), u43 (ref), u59 (upval), u22 (val), u32 (upval), u8 (ref)
                            -- upvalues: u51 (upval), u110 (upval)
                            u120(function()
                                -- Line: 588
                                -- upvalues: u43 (upval), u59 (upval), u22 (upval), u32 (upval), u8 (upval), u51 (upval)
                                -- upvalues: u110 (upval)
                                if not u43 then
                                    return
                                end

                                u43 = false

                                if u59 then
                                    return
                                end

                                if u22.disposeViewTypeEffect ~= nil then
                                    u22.disposeViewTypeEffect()
                                end

                                if u22.disposeParentAssignmentEffect ~= nil then
                                    u22.disposeParentAssignmentEffect()
                                end

                                u32[u8] = nil
                                local v1 = u8

                                if not u59 then
                                    u51[v1] = true
                                    u110()
                                end
                            end)
                        end,
                    }
                end)
            end,
        destroy = function()
            -- Line: 800
            -- upvalues: u59 (ref), u51 (val), FFlagViewRecyclerReact084 (upval), u32 (val), u16 (ref)
            -- upvalues: FFlagViewRecyclerReact08 (upval), u45 (ref), u31 (ref), u39 (ref), u40 (ref)
            local v1, v2

            if u59 then
                return
            end

            u59 = true
            table.clear(u51)

            if FFlagViewRecyclerReact084 then
                v1 = nil
                v2 = nil

                for i6, i7 in u32, v1, v2 do
                    if i7.disposeViewTypeEffect ~= nil then
                        i7.disposeViewTypeEffect()
                    end

                    if i7.disposeParentAssignmentEffect ~= nil then
                        i7.disposeParentAssignmentEffect()
                    end
                end

                u16.destroy()
            elseif not FFlagViewRecyclerReact08 then
                v1 = nil
                v2 = nil

                for i, j in u32, v1, v2 do
                    if j.disposeActiveEffect ~= nil then
                        j.disposeActiveEffect()
                    end

                    if j.disposeParentAssignmentEffect ~= nil then
                        j.disposeParentAssignmentEffect()
                    end
                end

                for k, n in u45 do
                    n.view.transition(nil)
                end

                u31.destroy()
            else
                v1 = nil
                v2 = nil

                for m, i5 in u32, v1, v2 do
                    if i5.disposeViewTypeEffect ~= nil then
                        i5.disposeViewTypeEffect()
                    end

                    if i5.disposeParentAssignmentEffect ~= nil then
                        i5.disposeParentAssignmentEffect()
                    end
                end

                u16.destroy()
            end

            table.clear(u32)
            table.clear(if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then u45 else u39 else u39)

            if FFlagViewRecyclerReact084 then
                table.clear(u40)
                return
            end

            if FFlagViewRecyclerReact08 then
                table.clear(u40)
            end
        end,
        flush = if not FFlagViewRecyclerReact084 then if not FFlagViewRecyclerReact08 then u106 else nil else nil,
    }

    return u63
end

return v1