-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.SduiPoolStoreLayout
-- Decompile time: 6.00 ms

local SduiCoreSystem = script:FindFirstAncestor("SduiCoreSystem")
local Parent = SduiCoreSystem.Parent

require(Parent.CollectionViews)

local tutils = require(Parent.tutils)
require(SduiCoreSystem.ClientBinding.SduiPoolStoreTypes)

local u18 = table.freeze({})

local function getSpanConfigAt(a1, a2) -- Line: 19; types: a1: table, a2: number
    local v1 = a1[a2]

    if v1 == nil then
        return nil
    end

    local v2 = v1.colSpan or 1
    local v3 = v1.rowSpan or 1
    local alignmentType = v1.alignmentType
    local v4 = v1.minRowPadding or 0

    if v2 == 1 and v3 == 1 and alignmentType == nil and v4 == 0 then
        return nil
    end

    return {colSpan = v2, rowSpan = v3, alignmentType = alignmentType, minRowPadding = v4}
end

return {
    EMPTY_CELLS = u18,
    getSpanConfigAt = getSpanConfigAt,
    makePoolGetSpanConfig = function(a1) -- Line: 40; upvalues: getSpanConfigAt (val); types: a1: table
        return function(a1_2, a2) -- Line: 41; upvalues: getSpanConfigAt (upval), a1 (val); types: a2: number
            return (getSpanConfigAt(a1, a2))
        end
    end,
    layoutToCells = function(a1, a2, a3, a4)
        -- Line: 47
        -- upvalues: u18 (val), getSpanConfigAt (val)
        -- types: a1: table?, a2: number, a3: table, a4: table?
        local v1, v2, v3, v4, v5

        if a1 == nil then
            return u18, 0
        end

        local v6 = 0

        for i in a1 do
            if v6 < i then
                v6 = i
            end
        end

        if v6 == 0 then
            return u18, 0
        end

        local v7 = {}

        for j = 1, v6 do
            v5 = a1[j] or {}

            for k = 1, v1 do
                v2 = v5[k]

                if v2 == nil or not (v2 > 0) then
                    table.insert(
                        v7,
                        {}
                    )
                else
                    table.insert(
                        v7,
                        {
                            item = v3[v2],
                            realIndex = v2,
                            spanOverride = if v4 == nil then nil else getSpanConfigAt(v4, v2),
                        }
                    )
                end
            end
        end

        return v7, v6
    end,
    cellsEqual = function(a1, a2) -- Line: 87; upvalues: tutils (val); types: a1: table?, a2: table?
        if a1 == a2 then
            return true
        end

        if a1 ~= nil and a2 ~= nil then
            if #a1 ~= #a2 then
                return false
            end

            for i, j in a1 do
                if not tutils.shallowEqual(j, a2[i]) then
                    return false
                end
            end

            return true
        end

        return false
    end,
}