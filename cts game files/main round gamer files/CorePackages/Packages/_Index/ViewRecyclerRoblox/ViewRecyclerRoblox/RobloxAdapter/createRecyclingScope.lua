-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.createRecyclingScope
-- Decompile time: 7.60 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact084
local FFlagViewRecyclerReact08 = require(script:FindFirstAncestor("ViewRecyclerRoblox").Flags).FFlagViewRecyclerReact08
local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
local ViewRecycler = require(ViewRecyclerRoblox.Parent.ViewRecycler)
local VacantHosts = require(ViewRecyclerRoblox.RobloxAdapter.VacantHosts)

return {
    create = function(a1)
        -- Line: 30
        -- upvalues: FFlagViewRecyclerReact084 (val), FFlagViewRecyclerReact08 (val), ViewRecycler (val)
        -- upvalues: VacantHosts (val)
        -- types: a1: table
        local u23

        if FFlagViewRecyclerReact084 then
            assert(typeof(a1.vacantHostParent) == "Instance", "createRecyclingScope: vacantHostParent must be an Instance")
        end

        local itemViewAdapter = a1.itemViewAdapter
        local maxPoolSize = a1.maxPoolSize

        local function getInstance(a1_2) -- Line: 40; upvalues: a1 (val); types: a1_2: userdata
            local v1 = if a1.getInstance == nil then a1_2 else a1.getInstance(a1_2)
            local v2 = false

            if typeof(v1) == "Instance" then
                v2 = v1:IsA("GuiObject")
            end

            assert(v2, "createRecyclingScope: ItemView host must be a GuiObject")

            return v1
        end

        local batch = itemViewAdapter.batch
            or function(a1) -- Line: 49
                a1()
            end

        if not FFlagViewRecyclerReact084 then
            u23 = nil

            if FFlagViewRecyclerReact08 then
                u23 = {}
            end
        else
            u23 = {}
        end

        local u59 = ViewRecycler.Adapter.createRecyclingScope({
            onPoolChanged = if a1.diagnostics ~= nil then
                function(a1_2) -- Line: 67; upvalues: a1 (val), ViewRecycler (upval)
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
                create = function(a1_2)
                    -- Line: 78
                    -- upvalues: itemViewAdapter (val), FFlagViewRecyclerReact084 (upval), u23 (ref), a1 (val)
                    -- upvalues: FFlagViewRecyclerReact08 (upval)
                    local v1, v2, v3
                    local v4 = itemViewAdapter.create(a1_2)

                    if FFlagViewRecyclerReact084 then
                        v1 = u23
                        v2 = if a1.getInstance == nil then v4 else a1.getInstance(v4)
                        v3 = false

                        if typeof(v2) == "Instance" then
                            v3 = v2:IsA("GuiObject")
                        end

                        assert(v3, "createRecyclingScope: ItemView host must be a GuiObject")

                        v1[v4] = (v2.Destroying:Connect(function() -- Line: 82
                        end))

                        return v4
                    end

                    if not FFlagViewRecyclerReact08 then
                        v1 = if a1.getInstance == nil then v4 else a1.getInstance(v4)
                        local v5 = false

                        if typeof(v1) == "Instance" then
                            v5 = v1:IsA("GuiObject")
                        end

                        assert(v5, "createRecyclingScope: ItemView host must be a GuiObject")

                        return v4
                    end

                    v1 = u23
                    v2 = if a1.getInstance == nil then v4 else a1.getInstance(v4)
                    v3 = false

                    if typeof(v2) == "Instance" then
                        v3 = v2:IsA("GuiObject")
                    end

                    assert(v3, "createRecyclingScope: ItemView host must be a GuiObject")

                    v1[v4] = (v2.Destroying:Connect(function() -- Line: 85
                    end))

                    return v4
                end,
                destroy = function(a1_2)
                    -- Line: 92
                    -- upvalues: FFlagViewRecyclerReact084 (upval), u23 (ref), FFlagViewRecyclerReact08 (upval)
                    -- upvalues: a1 (val)
                    local v1 = if not FFlagViewRecyclerReact084 then nil else u23[a1_2]

                    if if not FFlagViewRecyclerReact084 then FFlagViewRecyclerReact08 else v1 ~= nil then
                        if not FFlagViewRecyclerReact084 then
                            v1 = u23[a1_2]

                            if v1 ~= nil then
                                v1:Disconnect()

                                u23[a1_2] = nil
                            end
                        else
                            v1:Disconnect()

                            u23[a1_2] = nil
                        end
                    end

                    if a1.destroyItemView ~= nil then
                        a1.destroyItemView(a1_2)
                        return
                    end

                    local v2 = if a1.getInstance == nil then a1_2 else a1.getInstance(a1_2)
                    local v3 = false

                    if typeof(v2) == "Instance" then
                        v3 = v2:IsA("GuiObject")
                    end

                    assert(v3, "createRecyclingScope: ItemView host must be a GuiObject")
                    v2:Destroy()
                end,
                onCreated = itemViewAdapter.onCreated,
                onEvicted = itemViewAdapter.onEvicted,
                batch = batch,
                isDestroyed = if not FFlagViewRecyclerReact084 then
                    if not FFlagViewRecyclerReact08 then
                        nil
                    else
                        function(a1) -- Line: 126; upvalues: u23 (ref)
                            local v1 = u23[a1]
                            local v2 = false

                            if v1 ~= nil then
                                v2 = not v1.Connected
                            end

                            return v2
                        end
                else
                    function(a1) -- Line: 121; upvalues: u23 (ref)
                        local v1 = u23[a1]
                        local v2 = false

                        if v1 ~= nil then
                            v2 = not v1.Connected
                        end

                        return v2
                    end,
            },
        })

        if FFlagViewRecyclerReact084 then
            local u66 = VacantHosts.new()
            u66.setParent(a1.vacantHostParent)

            VacantHosts.register(
                {
                    bind = function(a1) -- Line: 140; upvalues: maxPoolSize (val), u59 (val)
                        local v1 = table.clone(a1)

                        if v1.capacity == nil then
                            v1.capacity = maxPoolSize
                        end

                        return u59.bind(v1)
                    end,
                    dispose = function() -- Line: 147; upvalues: u59 (val), u66 (ref)
                        u59.dispose()
                        u66.destroy()
                    end,
                },
                u66
            )
        end

        return if not FFlagViewRecyclerReact084 then
            {
                bind = function(a1) -- Line: 158; upvalues: maxPoolSize (val), u59 (val)
                    local v1 = table.clone(a1)

                    if v1.capacity == nil then
                        v1.capacity = maxPoolSize
                    end

                    return u59.bind(v1)
                end,
                dispose = u59.dispose,
            }
        else
            nil
    end,
}