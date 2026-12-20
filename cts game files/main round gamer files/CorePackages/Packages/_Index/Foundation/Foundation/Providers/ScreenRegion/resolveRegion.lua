-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.ScreenRegion.resolveRegion
-- Decompile time: 6.48 ms

local Foundation = script:FindFirstAncestor("Foundation")
local DisplacedBehavior = require(Foundation.Providers.ScreenRegion.DisplacedBehavior)
local RegionOrder = require(Foundation.Providers.ScreenRegion.RegionOrder)

require(Foundation.Providers.ScreenRegion.ScreenRegionKind)
require(Foundation.Providers.ScreenRegion.regionPolicies)

local function ranksAbove(a1, a2, a3) -- Line: 30; upvalues: RegionOrder (val); types: a1: table, a2: table
    local v1, v2

    if a3.order == RegionOrder.Priority then
        v1 = a1.priority or 0
        v2 = a2.priority or 0

        if v1 ~= v2 then
            return v2 < v1
        end
    end

    v1 = a1.claimedAt or 0
    v2 = a2.claimedAt or 0

    if v1 ~= v2 then
        return v2 < v1
    end

    return a2.id < a1.id
end

return function(a1, a2) -- Line: 47; upvalues: RegionOrder (val), DisplacedBehavior (val); types: a1: table
    local v1, v2
    local v3 = {}

    for i, j in a1 do
        if j.isOpen and not j.isDismissed then
            table.insert(v3, j)
        end
    end

    table.sort(
        v3,
        function(a1, a2_2) -- Line: 54; upvalues: a2 (val), RegionOrder (upval)
            local v1, v2

            if a2.order == RegionOrder.Priority then
                v1 = a1.priority or 0
                v2 = a2_2.priority or 0

                if v1 ~= v2 then
                    return v2 < v1
                end
            end

            v1 = a1.claimedAt or 0
            v2 = a2_2.claimedAt or 0

            if v1 ~= v2 then
                return v2 < v1
            end

            return a2_2.id < a1.id
        end
    )

    local v4 = {}
    local v5 = {}
    local v6 = 0
    local v7 = {}
    local v8 = nil
    local v9 = nil

    for k, n in v3, v8, v9 do
        v1 = if not a2.capacityPerKind then nil else a2.capacityPerKind[n.kind]
        v2 = v7[n.kind] or 0

        if not (v6 < a2.capacity) then
            if a2.displaced[n.kind] == DisplacedBehavior.Dismiss then
                v5[n.id] = true
            end
        elseif v1 == nil or v2 < v1 then
            v4[n.id] = n
            v6 = v6 + 1
            v7[n.kind] = v2 + 1
        elseif a2.displaced[n.kind] == DisplacedBehavior.Dismiss then
            v5[n.id] = true
        end
    end

    local v10 = {}
    v9 = nil
    local v11 = nil

    for m, i5 in v4, v9, v11 do
        v2 = false

        if a2.sequential and not i5.isMounted then
            for i6, i7 in a1 do
                if i7.isMounted and v4[i7.id] == nil then
                    v2 = true
                    break
                end
            end
        end

        v10[m] = not v2
    end

    return {visible = v10, dismissed = v5}
end