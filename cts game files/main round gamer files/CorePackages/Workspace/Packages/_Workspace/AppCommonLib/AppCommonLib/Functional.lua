-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.Functional
-- Decompile time: 4.68 ms

return {
    Filter = function(a1, a2) -- Line: 11
        local v1
        local v2 = {}
        local v3 = #a1
        local v4, v5 = a1, a2

        for i = 1, v3 do
            v1 = v4[i]

            if v5(v1, i) then
                table.insert(v2, v1)
            end
        end

        return v2
    end,
    Map = function(a1, a2) -- Line: 27
        local v1 = {}
        local v2 = #a1

        for i = 1, v2 do
            v1[i] = (a2(a1[i], i))
        end

        return v1
    end,
    MapReverse = function(a1, a2) -- Line: 40
        local v1 = {}

        for i = #a1, 1, -1 do
            v1[i] = (a2(a1[i], i))
        end

        return v1
    end,
    FilterMap = function(a1, a2) -- Line: 56
        local v1
        local v2 = {}
        local v3 = #a1
        local v4, v5 = a1, a2

        for i = 1, v3 do
            v1 = v5(v4[i], i)

            if v1 ~= nil then
                table.insert(v2, v1)
            end
        end

        return v2
    end,
    Fold = function(a1, a2, a3) -- Line: 74
        local v1 = a2
        local v2 = #a1

        for i = 1, v2 do
            v1 = a3(v1, a1[i], i)
        end

        return v1
    end,
    FoldDictionary = function(a1, a2, a3) -- Line: 87
        local v1 = a2

        for k, v in pairs(a1) do
            v1 = a3(v1, k, v)
        end

        return v1
    end,
    Take = function(a1, a2, a3) -- Line: 100
        local v1
        local v2 = a3 or 1
        local v3 = a2 + (v2 - 1)

        if #a1 < v3 then
            v3 = #a1
        end

        local v4 = {}

        for i = v2, v3 do
            v1 = a1[i]
            v4[i - (v2 - 1)] = v1
        end

        return v4
    end,
    Find = function(a1, a2) -- Line: 122
        for i, v in ipairs(a1) do
            if v == a2 then
                return i
            end
        end

        return nil
    end,
}