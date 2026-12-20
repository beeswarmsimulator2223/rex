-- Script path: game:GetService("CorePackages").Packages._Index.MomentsCommon.MomentsCommon.Utils.Immutable
-- Decompile time: 4.16 ms

return {
    JoinDictionaries = function(...) -- Line: 4
        local v1 = {}

        for i = 1, (select("#", ...)) do
            for k, v in pairs((select(i, ...))) do
                v1[k] = v
            end
        end

        return v1
    end,
    JoinLists = function(...) -- Line: 18
        local v1, v2, v3
        local v4 = {}

        for i = 1, (select("#", ...)) do
            v1 = select(i, ...)
            v2 = #v4
            v3 = #v1

            for j = 1, v3 do
                v4[v2 + j] = v1[j]
            end
        end

        return v4
    end,
    Set = function(a1, a2, a3) -- Line: 33
        local v1 = table.clone(a1)
        v1[a2] = a3

        return v1
    end,
    Append = function(a1, ...) -- Line: 39
        local v1 = {}
        local v2 = #a1

        for i = 1, v2 do
            v1[i] = a1[i]
        end

        for j = 1, (select("#", ...)) do
            v1[v2 + j] = (select(j, ...))
        end

        return v1
    end,
    RemoveFromDictionary = function(a1, ...) -- Line: 54
        local v1
        local v2 = {}

        for k, v in pairs(a1) do
            v1 = false

            for i = 1, (select("#", ...)) do
                if k == select(i, ...) then
                    v1 = true
                    break
                end
            end

            if not v1 then
                v2[k] = v
            end
        end

        return v2
    end,
    RemoveFromList = function(a1, a2) -- Line: 73
        local v1 = {}
        local v2 = #a1
        local v3, v4 = a2, a1

        for i = 1, v2 do
            if i ~= v3 then
                table.insert(v1, v4[i])
            end
        end

        return v1
    end,
    RemoveRangeFromList = function(a1, a2, a3) -- Line: 85
        local v1 = {}
        local v2 = #a1
        local v3, v4, v5 = a2, a3, a1

        for i = 1, v2 do
            if i < v3 or v3 + v4 <= i then
                table.insert(v1, v5[i])
            end
        end

        return v1
    end,
    RemoveValueFromList = function(a1, a2) -- Line: 97
        local v1 = {}
        local v2 = #a1
        local v3, v4 = a1, a2

        for i = 1, v2 do
            if v3[i] ~= v4 then
                table.insert(v1, v3[i])
            end
        end

        return v1
    end,
}