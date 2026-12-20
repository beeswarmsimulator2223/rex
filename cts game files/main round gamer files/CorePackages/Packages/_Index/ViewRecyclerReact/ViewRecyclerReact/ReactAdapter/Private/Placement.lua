-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.Private.Placement
-- Decompile time: 10.90 ms

local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")
local ViewRecycler = require(ViewRecyclerReact.Parent.ViewRecycler)
local Destination = require(script.Parent.Destination)

require(script.Parent.RecyclableView)
require(script.Parent.RecyclableViewRegistry)

local SignalsExperimental = require(ViewRecyclerReact.Parent.SignalsExperimental)

return {
    new = function(a1, a2)
        -- Line: 66
        -- upvalues: ViewRecycler (val), Destination (val), SignalsExperimental (val)
        -- types: a2: table
        local name = a2.name
        local namespace = a2.namespace
        local u9 = ViewRecycler.Adapter.createSlotBinder({
            recyclingScope = a1,
            name = name,
            prepareDesiredAssignment = function(a1) -- Line: 72; upvalues: namespace (val)
                local v1 = {}
                local assignmentKey = a1.assignmentKey or namespace .. ":" .. a1.key
                v1.key = assignmentKey
                v1.value = a1.value

                return v1
            end,
        })
        local u10 = {}
        local u11 = false
        local u12 = false
        local u13 = false

        local function publish(a1, a2)
            -- Line: 84
            -- upvalues: u9 (val), u10 (val), Destination (upval)
            -- types: a1: table, a2: table
            local geometry, key, position, size, v1, v2, v3, v4, view

            for i, j in a1 do
                j.transition(nil)
            end

            local v5 = nil
            local v6 = nil

            for k, n in a2, v5, v6 do
                key = n.key
                v4 = u9.get(key)
                view = v4.view
                v1 = u10[key]

                if v1 == nil
                    or v1.view ~= view
                    or v1.assignment ~= v4.assignment
                    or v1.destination ~= n.destination then
                    u10[key] = {
                        view = view,
                        assignment = v4.assignment,
                        destination = n.destination,
                    }
                    view.transition(
                        table.freeze({assignment = v4.assignment, destination = n.destination})
                    )
                end

                geometry = n.geometry
                v2 = view.portalFrame(false)

                if geometry ~= nil and v2 ~= nil then
                    assert(n.destination.kind == Destination.Kind.Rect, "Placement: geometry requires a Rect Destination")

                    v3 = v1
                    position = geometry.position
                    size = geometry.size

                    if v3.position ~= position then
                        v3.position = position
                        v2.Position = UDim2.fromOffset(position.X, position.Y)
                    end

                    if v3.size ~= size then
                        v3.size = size
                        v2.Size = UDim2.fromOffset(size.X, size.Y)
                    end

                    if v3.zIndex ~= geometry.zIndex then
                        v3.zIndex = geometry.zIndex
                        v2.ZIndex = geometry.zIndex
                    end
                end
            end
        end

        local function apply(a1, a2)
            -- Line: 138
            -- upvalues: u10 (val), u9 (val), u12 (ref), SignalsExperimental (upval), publish (val)
            -- types: a1: table?, a2: table
            local assignmentKey, key, u43, v1, v2, v3
            local v4 = table.create(#a2)
            local v5 = nil
            local v6 = nil
            local v7 = a1

            for i, j in a2, v5, v6 do
                key = j.key
                assignmentKey = j.assignmentKey
                v1 = j.changed == true

                if assignmentKey ~= nil then
                    v2 = u10[key]
                    v3 = v1

                    if not v3 then
                        v3 = false

                        if v2 ~= nil then
                            v3 = v2.assignment.key ~= assignmentKey
                        end
                    end

                    v1 = v3
                end

                v2 = {
                    key = key,
                    value = j.value,
                    viewType = j.viewType,
                    changed = v1,
                    assignmentKey = assignmentKey,
                }
                v4[i] = v2
            end

            if v7 ~= nil then
                u43 = u9.apply(v7, v4)

                for k, n in v7 do
                    if u9.get(n) == nil then
                        u10[n] = nil
                    end
                end
            else
                u43 = u9.sync(v4)

                for m in u10 do
                    if u9.get(m) == nil then
                        u10[m] = nil
                    end
                end
            end

            u12 = true

            if 1 < #u43.departed + #a2 then
                SignalsExperimental.batch(function() -- Line: 176; upvalues: publish (upval), u43 (ref), a2 (val)
                    publish(u43.departed, a2)
                end)
            elseif a2[1] == nil or a2[1].geometry == nil then
                publish(u43.departed, a2)
            else
                SignalsExperimental.batch(function() -- Line: 176; upvalues: publish (upval), u43 (ref), a2 (val)
                    publish(u43.departed, a2)
                end)
            end

            u12 = false
        end

        local function exchange(a1, a2)
            -- Line: 185
            -- upvalues: u13 (ref), name (val), u11 (ref), u12 (ref), apply (val)
            -- types: a1: table?, a2: table
            if u13 then
                error((("%*: cannot place views after destruction"):format(name)))
            elseif u11 then
                error((("%*: cannot place views reentrantly"):format(name)))
            elseif u12 then
                error((("%*: cannot place views after a publication failure"):format(name)))
            end

            u11 = true
            local success, err = pcall(apply, a1, a2)
            u11 = false

            if not success then
                error(err, 0)
            end
        end

        local function releaseAll()
            -- Line: 202
            -- upvalues: u11 (ref), name (val), u10 (val), u9 (val), SignalsExperimental (upval)
            local v1 = ("%*: cannot release views during placement"):format(name)
            assert(not u11, v1)
            table.clear(u10)

            local u14 = u9.releaseAll()
            SignalsExperimental.batch(function() -- Line: 206; upvalues: u14 (val)
                for i, j in u14 do
                    j.transition(nil)
                end
            end)
        end

        return {
            exchange = exchange,
            sync = function(a1) -- Line: 215; upvalues: exchange (val)
                exchange(nil, a1)
            end,
            releaseAll = function() -- Line: 218; upvalues: u13 (ref), releaseAll (val)
                if not u13 then
                    releaseAll()
                end
            end,
            hasDestroyedView = function() -- Line: 223; upvalues: u10 (val)
                for i, j in u10 do
                    if j.view.isHostDestroyed() then
                        return true
                    end
                end

                return false
            end,
            destroy = function() -- Line: 231; upvalues: u13 (ref), releaseAll (val), u9 (val)
                if u13 then
                    return
                end

                releaseAll()
                u9.destroy()

                u13 = true
            end,
        }
    end,
}