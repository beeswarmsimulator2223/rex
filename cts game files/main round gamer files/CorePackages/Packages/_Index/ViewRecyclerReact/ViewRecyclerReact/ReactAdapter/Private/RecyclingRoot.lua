-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.Private.RecyclingRoot
-- Decompile time: 22.24 ms

local v1, v2
local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact08
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local ViewRecycler = require(ViewRecyclerReact.Parent.ViewRecycler)
local CompositionPlacement = require(script.Parent.CompositionPlacement)
local React = require(ViewRecyclerReact.Parent.React)
local RecyclableView = require(script.Parent.RecyclableView)
local RecyclableViewHost = require(ViewRecyclerReact.ReactAdapter.RecyclableViewHost)
local RecyclableViewRegistry = require(script.Parent.RecyclableViewRegistry)
local SignalsExperimental = require(ViewRecyclerReact.Parent.SignalsExperimental)
local VacantHosts = nil

if FFlagViewRecyclerReact084 then
    VacantHosts = require(ViewRecyclerReact.Parent.ViewRecyclerRoblox).Internal.VacantHosts
end

local createElement = React.createElement
local v3 = {}

if FFlagViewRecyclerReact084 then
    function v3.new(a1, a2)
        -- Line: 54
        -- upvalues: ViewRecycler (val), VacantHosts (ref), RecyclableViewRegistry (val), RecyclableView (val)
        -- upvalues: createElement (val), RecyclableViewHost (val), SignalsExperimental (val)
        -- upvalues: CompositionPlacement (val)
        -- types: a1: function, a2: number?
        local u2 = {}
        local u3 = 1
        local u4 = false
        local u5 = nil
        local u6 = a2
        local u7 = {}
        local u8 = {}
        local u10 = {}

        function u10.onPoolChanged(a1) -- Line: 63; upvalues: u7 (val), ViewRecycler (upval)
            if #u7 == 0 then
                return
            end

            local v1 = {
                kind = ViewRecycler.Diagnostics.EventKind.PoolChanged,
                action = a1.action,
                itemViewType = a1.viewType,
                occupiedDelta = a1.occupiedDelta,
                vacantDelta = a1.vacantDelta,
                totalDelta = a1.totalDelta,
            }

            for i, j in table.clone(u7) do
                j(v1)
            end
        end

        local u11 = nil
        local u14 = VacantHosts.new()

        local function notifyChanged() -- Line: 87; upvalues: u4 (ref), a1 (val)
            if not u4 then
                a1()
            end
        end

        local u21 = {
            allocateId = function() -- Line: 95; upvalues: u4 (ref), u3 (ref)
                assert(not u4, "RecyclingRoot: cannot allocate after destroy")

                local v1 = u3
                u3 = u3 + 1

                return v1
            end,
            addHosts = function(a1_2, a2, a3) -- Line: 101; upvalues: u4 (ref), u2 (val), a1 (val)
                local v1
                assert(not u4, "RecyclingRoot: cannot add hosts after destroy")

                local v2 = false
                local v3 = nil
                local v4 = nil

                for i, j in a1_2, v3, v4 do
                    assert(u2[j] == nil, "RecyclingRoot: resource host is already registered")

                    v1 = {key = v5(j), render = v6(j)}
                    u2[j] = v1
                    v2 = true
                end

                if v2 and not u4 then
                    a1()
                end
            end,
            removeHosts = function(a1_2) -- Line: 116; upvalues: u2 (val), u4 (ref), a1 (val)
                local v1 = false

                for i, j in a1_2 do
                    if u2[j] ~= nil then
                        u2[j] = nil
                        v1 = true
                    end
                end

                if v1 and not u4 then
                    a1()
                end
            end,
        }

        return {
            getScope = function()
                -- Line: 130
                -- upvalues: u4 (ref), u5 (ref), u10 (val), RecyclableViewRegistry (upval), RecyclableView (upval)
                -- upvalues: u21 (ref), u11 (ref), createElement (upval), RecyclableViewHost (upval)
                -- upvalues: SignalsExperimental (upval), ViewRecycler (upval), u6 (ref), VacantHosts (upval), u14 (val)
                -- upvalues: CompositionPlacement (upval)
                assert(not u4, "RecyclingRoot: cannot get a Recycling scope after destroy")

                if u5 ~= nil then
                    return u5
                end

                u10.adapter = {
                    create = function(a1)
                        -- Line: 137
                        -- upvalues: RecyclableViewRegistry (upval), RecyclableView (upval), u21 (upval), u11 (upval)
                        assert(RecyclableViewRegistry.isRegistered(a1), "RecyclingScope: cannot create an unregistered Recyclable view type")
                        return RecyclableView(u21.allocateId(), a1, nil, u11)
                    end,
                    destroy = function(a1) -- Line: 144
                        a1.destroy()
                    end,
                    onCreated = function(a1)
                        -- Line: 147
                        -- upvalues: u21 (upval), createElement (upval), RecyclableViewHost (upval)
                        u21.addHosts(
                            a1,
                            function(a1) -- Line: 148
                                return (("RecyclableView%*"):format(a1.id))
                            end,
                            function(a1) -- Line: 150; upvalues: createElement (upval), RecyclableViewHost (upval)
                                return function(a1_2)
                                    -- Line: 151
                                    -- upvalues: createElement (upval), RecyclableViewHost (upval), a1 (val)
                                    return createElement(
                                        RecyclableViewHost,
                                        {itemView = a1, createPortal = a1_2}
                                    )
                                end
                            end
                        )
                    end,
                    onEvicted = function(a1) -- Line: 159; upvalues: u21 (upval)
                        u21.removeHosts(a1)
                    end,
                    batch = SignalsExperimental.batch,
                    isDestroyed = function(a1) -- Line: 163
                        return a1.isHostDestroyed()
                    end,
                }
                local u20 = ViewRecycler.Adapter.createRecyclingScope(u10)
                local v1 = {
                    bind = function(a1) -- Line: 169; upvalues: u6 (upval), u20 (val)
                        local v1 = table.clone(a1)
                        v1.capacity = u6

                        return u20.bind(v1)
                    end,
                    dispose = u20.dispose,
                }

                VacantHosts.register(v1, u14)

                u11 = CompositionPlacement.new(v1)

                return v1
            end,
            setMaxPoolSize = function(a1) -- Line: 185; upvalues: u6 (ref), u5 (ref)
                if a1 == u6 then
                    return
                end

                u6 = a1

                if u5 ~= nil then
                    u5.bind({releases = {}, requests = {}})
                end
            end,
            observePool = function(a1) -- Line: 197; upvalues: u8 (val), u7 (val)
                local v1 = u8[a1]

                if v1 == nil then
                    table.insert(u7, a1)
                end

                u8[a1] = (v1 or 0) + 1
                local u12 = true

                return function() -- Line: 204; upvalues: u12 (ref), u8 (upval), a1 (val), u7 (upval)
                    if not u12 then
                        return
                    end

                    u12 = false
                    local v1 = u8[a1] - 1

                    if v1 > 0 then
                        u8[a1] = v1
                        return
                    end

                    u8[a1] = nil
                    table.remove(u7, (table.find(u7, a1)))
                end
            end,
            getPortalChildren = function(a1) -- Line: 218; upvalues: u2 (val)
                local v1 = {}

                for i, j in u2 do
                    v1[j.key] = (j.render(a1))
                end

                return v1
            end,
            setVacantHostParent = function(a1) -- Line: 225; upvalues: u4 (ref), u14 (val)
                if not u4 then
                    u14.setParent(a1)
                end
            end,
            destroy = function() -- Line: 230; upvalues: u4 (ref), u11 (ref), u5 (ref), u14 (val), u2 (val)
                if u4 then
                    return
                end

                u4 = true

                if u11 ~= nil then
                    u11.destroy()
                end

                u11 = nil

                if u5 ~= nil then
                    u5.dispose()
                end

                u5 = nil
                u14.destroy()
                table.clear(u2)
            end,
        }
    end
elseif not FFlagViewRecyclerReact08 then
    function v3.new(a1, a2)
        -- Line: 437
        -- upvalues: ViewRecycler (val), RecyclableViewRegistry (val), RecyclableView (val), createElement (val)
        -- upvalues: RecyclableViewHost (val), SignalsExperimental (val)
        -- types: a1: function, a2: number?
        local u2 = {}
        local u3 = 1
        local u4 = false
        local u5 = nil

        local function notifyChanged() -- Line: 443; upvalues: u4 (ref), a1 (val)
            if not u4 then
                a1()
            end
        end

        local u12 = {
            allocateId = function() -- Line: 451; upvalues: u4 (ref), u3 (ref)
                assert(not u4, "RecyclingRoot: cannot allocate after destroy")

                local v1 = u3
                u3 = u3 + 1

                return v1
            end,
            addHosts = function(a1_2, a2, a3) -- Line: 457; upvalues: u4 (ref), u2 (val), a1 (val)
                local v1
                assert(not u4, "RecyclingRoot: cannot add hosts after destroy")

                local v2 = false
                local v3 = nil
                local v4 = nil

                for i, j in a1_2, v3, v4 do
                    assert(u2[j] == nil, "RecyclingRoot: resource host is already registered")

                    v1 = {key = v5(j), render = v6(j)}
                    u2[j] = v1
                    v2 = true
                end

                if v2 and not u4 then
                    a1()
                end
            end,
            removeHosts = function(a1_2) -- Line: 472; upvalues: u2 (val), u4 (ref), a1 (val)
                local v1 = false

                for i, j in a1_2 do
                    if u2[j] ~= nil then
                        u2[j] = nil
                        v1 = true
                    end
                end

                if v1 and not u4 then
                    a1()
                end
            end,
        }

        return {
            getScope = function(a1)
                -- Line: 486
                -- upvalues: u4 (ref), u5 (ref), ViewRecycler (upval), RecyclableViewRegistry (upval)
                -- upvalues: RecyclableView (upval), u12 (ref), createElement (upval), RecyclableViewHost (upval)
                -- upvalues: SignalsExperimental (upval)
                -- types: a1: table
                assert(not u4, "RecyclingRoot: cannot get a Recycling scope after destroy")

                if u5 ~= nil then
                    return u5
                end

                local maxPoolSize = a1.maxPoolSize
                local u26 = ViewRecycler.Adapter.createRecyclingScope({
                    onPoolChanged = if a1.diagnostics ~= nil then
                        function(a1_2) -- Line: 496; upvalues: a1 (val), ViewRecycler (upval)
                            a1.diagnostics({
                                kind = ViewRecycler.Diagnostics.EventKind.PoolChanged,
                                action = a1_2.action,
                                itemViewType = a1_2.viewType,
                                occupiedDelta = a1_2.occupiedDelta,
                                vacantDelta = a1_2.vacantDelta,
                                totalDelta = a1_2.totalDelta,
                            })
                        end
                    else
                        nil,
                    adapter = {
                        create = function(a1)
                            -- Line: 507
                            -- upvalues: RecyclableViewRegistry (upval), RecyclableView (upval), u12 (upval)
                            local v1 = RecyclableViewRegistry.getMetadata(a1)
                            assert(v1 ~= nil, "RecyclingScope: cannot create an unregistered Recyclable view type")

                            return RecyclableView(u12.allocateId(), a1, nil, v1.readiness, v1.hideWhilePending)
                        end,
                        destroy = function(a1) -- Line: 521
                            a1.destroy()
                        end,
                        onCreated = function(a1)
                            -- Line: 524
                            -- upvalues: u12 (upval), createElement (upval), RecyclableViewHost (upval)
                            u12.addHosts(
                                a1,
                                function(a1) -- Line: 525
                                    return (("RecyclableView%*"):format(a1.id))
                                end,
                                function(a1) -- Line: 527; upvalues: createElement (upval), RecyclableViewHost (upval)
                                    return function(a1_2)
                                        -- Line: 528
                                        -- upvalues: createElement (upval), RecyclableViewHost (upval), a1 (val)
                                        return createElement(
                                            RecyclableViewHost,
                                            {itemView = a1, createPortal = a1_2}
                                        )
                                    end
                                end
                            )
                        end,
                        onEvicted = function(a1) -- Line: 536; upvalues: u12 (upval)
                            u12.removeHosts(a1)
                        end,
                        batch = SignalsExperimental.batch,
                    },
                })
                u5 = {
                    bind = function(a1) -- Line: 543; upvalues: maxPoolSize (ref), u26 (val)
                        local v1 = table.clone(a1)

                        if v1.updateCapacity then
                            maxPoolSize = v1.capacity
                            v1.updateCapacity = nil
                        elseif v1.capacity ~= nil then
                            maxPoolSize = v1.capacity
                        else
                            v1.capacity = maxPoolSize
                        end

                        return u26.bind(v1)
                    end,
                    dispose = u26.dispose,
                }

                return u5
            end,
            getPortalChildren = function(a1) -- Line: 564; upvalues: u2 (val)
                local v1 = {}

                for i, j in u2 do
                    v1[j.key] = (j.render(a1))
                end

                return v1
            end,
            destroy = function() -- Line: 571; upvalues: u4 (ref), u5 (ref), u2 (val)
                if u4 then
                    return
                end

                u4 = true

                if u5 ~= nil then
                    u5.dispose()
                end

                u5 = nil
                table.clear(u2)
            end,
        }
    end
else
    function v3.new(a1, a2)
        -- Line: 250
        -- upvalues: ViewRecycler (val), RecyclableViewRegistry (val), RecyclableView (val), createElement (val)
        -- upvalues: RecyclableViewHost (val), SignalsExperimental (val), CompositionPlacement (val)
        -- types: a1: function, a2: number?
        local u2 = {}
        local u3 = 1
        local u4 = false
        local u5 = nil
        local u6 = a2
        local u7 = {}
        local u8 = {}
        local u10 = {}

        function u10.onPoolChanged(a1) -- Line: 259; upvalues: u7 (val), ViewRecycler (upval)
            if #u7 == 0 then
                return
            end

            local v1 = {
                kind = ViewRecycler.Diagnostics.EventKind.PoolChanged,
                action = a1.action,
                itemViewType = a1.viewType,
                occupiedDelta = a1.occupiedDelta,
                vacantDelta = a1.vacantDelta,
                totalDelta = a1.totalDelta,
            }

            for i, j in table.clone(u7) do
                j(v1)
            end
        end

        local u11 = nil

        local function notifyChanged() -- Line: 282; upvalues: u4 (ref), a1 (val)
            if not u4 then
                a1()
            end
        end

        local u18 = {
            allocateId = function() -- Line: 290; upvalues: u4 (ref), u3 (ref)
                assert(not u4, "RecyclingRoot: cannot allocate after destroy")

                local v1 = u3
                u3 = u3 + 1

                return v1
            end,
            addHosts = function(a1_2, a2, a3) -- Line: 296; upvalues: u4 (ref), u2 (val), a1 (val)
                local v1
                assert(not u4, "RecyclingRoot: cannot add hosts after destroy")

                local v2 = false
                local v3 = nil
                local v4 = nil

                for i, j in a1_2, v3, v4 do
                    assert(u2[j] == nil, "RecyclingRoot: resource host is already registered")

                    v1 = {key = v5(j), render = v6(j)}
                    u2[j] = v1
                    v2 = true
                end

                if v2 and not u4 then
                    a1()
                end
            end,
            removeHosts = function(a1_2) -- Line: 311; upvalues: u2 (val), u4 (ref), a1 (val)
                local v1 = false

                for i, j in a1_2 do
                    if u2[j] ~= nil then
                        u2[j] = nil
                        v1 = true
                    end
                end

                if v1 and not u4 then
                    a1()
                end
            end,
        }

        return {
            getScope = function()
                -- Line: 325
                -- upvalues: u4 (ref), u5 (ref), u10 (val), RecyclableViewRegistry (upval), RecyclableView (upval)
                -- upvalues: u18 (ref), u11 (ref), createElement (upval), RecyclableViewHost (upval)
                -- upvalues: SignalsExperimental (upval), ViewRecycler (upval), u6 (ref), CompositionPlacement (upval)
                assert(not u4, "RecyclingRoot: cannot get a Recycling scope after destroy")

                if u5 ~= nil then
                    return u5
                end

                u10.adapter = {
                    create = function(a1)
                        -- Line: 332
                        -- upvalues: RecyclableViewRegistry (upval), RecyclableView (upval), u18 (upval), u11 (upval)
                        assert(RecyclableViewRegistry.isRegistered(a1), "RecyclingScope: cannot create an unregistered Recyclable view type")
                        return RecyclableView(u18.allocateId(), a1, nil, u11)
                    end,
                    destroy = function(a1) -- Line: 339
                        a1.destroy()
                    end,
                    onCreated = function(a1)
                        -- Line: 342
                        -- upvalues: u18 (upval), createElement (upval), RecyclableViewHost (upval)
                        u18.addHosts(
                            a1,
                            function(a1) -- Line: 343
                                return (("RecyclableView%*"):format(a1.id))
                            end,
                            function(a1) -- Line: 345; upvalues: createElement (upval), RecyclableViewHost (upval)
                                return function(a1_2)
                                    -- Line: 346
                                    -- upvalues: createElement (upval), RecyclableViewHost (upval), a1 (val)
                                    return createElement(
                                        RecyclableViewHost,
                                        {itemView = a1, createPortal = a1_2}
                                    )
                                end
                            end
                        )
                    end,
                    onEvicted = function(a1) -- Line: 354; upvalues: u18 (upval)
                        u18.removeHosts(a1)
                    end,
                    batch = SignalsExperimental.batch,
                    isDestroyed = function(a1) -- Line: 358
                        return a1.isHostDestroyed()
                    end,
                }
                local u20 = ViewRecycler.Adapter.createRecyclingScope(u10)
                local v1 = {
                    bind = function(a1) -- Line: 364; upvalues: u6 (upval), u20 (val)
                        local v1 = table.clone(a1)
                        v1.capacity = u6

                        return u20.bind(v1)
                    end,
                    dispose = u20.dispose,
                }
                u11 = CompositionPlacement.new(v1)

                return v1
            end,
            setMaxPoolSize = function(a1) -- Line: 379; upvalues: u6 (ref), u5 (ref)
                if a1 == u6 then
                    return
                end

                u6 = a1

                if u5 ~= nil then
                    u5.bind({releases = {}, requests = {}})
                end
            end,
            observePool = function(a1) -- Line: 391; upvalues: u8 (val), u7 (val)
                local v1 = u8[a1]

                if v1 == nil then
                    table.insert(u7, a1)
                end

                u8[a1] = (v1 or 0) + 1
                local u12 = true

                return function() -- Line: 398; upvalues: u12 (ref), u8 (upval), a1 (val), u7 (upval)
                    if not u12 then
                        return
                    end

                    u12 = false
                    local v1 = u8[a1] - 1

                    if v1 > 0 then
                        u8[a1] = v1
                        return
                    end

                    u8[a1] = nil
                    table.remove(u7, (table.find(u7, a1)))
                end
            end,
            getPortalChildren = function(a1) -- Line: 412; upvalues: u2 (val)
                local v1 = {}

                for i, j in u2 do
                    v1[j.key] = (j.render(a1))
                end

                return v1
            end,
            destroy = function() -- Line: 419; upvalues: u4 (ref), u11 (ref), u5 (ref), u2 (val)
                if u4 then
                    return
                end

                u4 = true

                if u11 ~= nil then
                    u11.destroy()
                end

                u11 = nil

                if u5 ~= nil then
                    u5.dispose()
                end

                u5 = nil
                table.clear(u2)
            end,
        }
    end
end

return v3