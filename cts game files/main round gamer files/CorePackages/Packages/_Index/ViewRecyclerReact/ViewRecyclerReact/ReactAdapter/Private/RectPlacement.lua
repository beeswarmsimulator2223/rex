-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerReact.ViewRecyclerReact.ReactAdapter.Private.RectPlacement
-- Decompile time: 4.04 ms

local FFlagViewRecyclerReact084 = require(script:FindFirstAncestor("ViewRecyclerReact").Flags).FFlagViewRecyclerReact084
local ViewRecyclerReact = script:FindFirstAncestor("ViewRecyclerReact")

require(ViewRecyclerReact.Parent.ViewRecycler)

local Destination = require(script.Parent.Destination)
local Placement = require(script.Parent.Placement)

require(script.Parent.RecyclableView)
require(script.Parent.RecyclableViewRegistry)

local VacantHosts = nil

if FFlagViewRecyclerReact084 then
    VacantHosts = require(ViewRecyclerReact.Parent.ViewRecyclerRoblox).Internal.VacantHosts
end

local v1 = {}
local u46 = 1

function v1.new(a1, a2)
    -- Line: 46
    -- upvalues: u46 (ref), Placement (val), FFlagViewRecyclerReact084 (val), VacantHosts (ref), Destination (val)
    -- types: a2: function
    local v1 = u46
    u46 = u46 + 1
    local u14 = Placement.new(
        a1,
        {name = "RectPlacement", namespace = ("rect:%*"):format(v1)}
    )
    local u15 = {}
    local u16 = nil
    local u24 = nil
    local evacuate = nil

    if FFlagViewRecyclerReact084 then
        u24 = VacantHosts.forScope(a1)

        function evacuate() -- Line: 62; upvalues: u16 (ref), u24 (ref)
            local u0 = u16

            if u0 ~= nil then
                u24.evacuate(function(a1) -- Line: 65; upvalues: u0 (val)
                    return a1 == u0.container
                end)
            end
        end
    end

    return {
        sync = function(a1)
            -- Line: 73
            -- upvalues: a2 (val), u16 (ref), u14 (val), FFlagViewRecyclerReact084 (upval), evacuate (ref)
            -- upvalues: Destination (upval), u15 (val), u24 (ref)
            local v1
            local current = a2().current

            assert(current ~= nil, "RectPlacement: cannot sync without a container")

            if u16 == nil or u16.container ~= current then
                if u16 ~= nil and u14.hasDestroyedView() then
                    u14.releaseAll()
                end

                if FFlagViewRecyclerReact084 then
                    evacuate()
                end

                u16 = table.freeze({
                    kind = Destination.Kind.Rect,
                    rectPlacement = u15,
                    container = current,
                    vacantHosts = if not FFlagViewRecyclerReact084 then nil else u24,
                })
            end

            local v2 = table.create(#a1)
            local v3 = nil
            local v4 = nil

            for i, j in a1, v3, v4 do
                assert(typeof(j.position) == "Vector2", "RectPlacement: slot position must be a Vector2")
                assert(typeof(j.size) == "Vector2", "RectPlacement: slot size must be a Vector2")

                v1 = {
                    key = j.key,
                    viewType = j.viewType,
                    value = j.item,
                    destination = u16,
                    geometry = {
                        position = j.position,
                        size = j.size,
                        zIndex = j.zIndex or 1,
                    },
                }
                v2[i] = v1
            end

            u14.sync(v2)
        end,
        releaseAll = if not FFlagViewRecyclerReact084 then
            u14.releaseAll
        else
            function() -- Line: 112; upvalues: u14 (val), evacuate (ref)
                u14.releaseAll()
                evacuate()
            end,
    }
end

return v1