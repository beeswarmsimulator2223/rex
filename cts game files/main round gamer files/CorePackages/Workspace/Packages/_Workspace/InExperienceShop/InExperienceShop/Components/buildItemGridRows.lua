-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.buildItemGridRows
-- Decompile time: 2.58 ms

require(script.Parent.Parent.Types)

local function getItemSlotCost(a1, a2, a3) -- Line: 8; types: a2: number, a3: function
    if a3(a1, a2) then
        return 2
    end

    return 1
end

local function buildUniformRows(a1, a2) -- Line: 19; types: a1: table, a2: number
    local move, v1, v2
    local v3 = {}
    local v4 = #a1

    for i = 1, v4, a2 do
        v2 = {}
        move = table.move
        v1 = math.min(i + a2 - 1, #a1)

        move(a1, i, v1, 1, v2)
        table.insert(v3, v2)
    end

    return v3
end

return {
    ROBUX_TILE_SLOT_COST = 2,
    buildItemGridRows = function(a1, a2, a3) -- Line: 33; upvalues: buildUniformRows (val); types: a1: table, a2: number, a3: function?
        local v1, v2, v3, v4, v5

        if a3 == nil then
            return (buildUniformRows(a1, a2))
        end

        local v6 = {}
        local v7 = 1
        local v8, v9, v10 = a1, a2, a3

        while v7 <= #v8 do
            v1 = {}
            v2 = 0
            v3 = 1

            while v7 <= #v8 do
                v4 = v8[v7]

                if v9 < v2 + (if not v10(v4, v3) then 1 else 2) and #v1 > 0 then
                    break
                end

                table.insert(v1, v4)

                v2 = v2 + v5
                v7 = v7 + 1
                v3 = v3 + 1

                if v9 <= v2 then
                    break
                end
            end

            table.insert(v6, v1)
        end

        return v6
    end,
}