-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Immutable
-- Decompile time: 3.44 ms

return {
    JoinDictionaries = function(...) -- Line: 10
        local v1 = {}

        for i = 1, (select("#", ...)) do
            for k, v in pairs((select(i, ...))) do
                v1[k] = v
            end
        end

        return v1
    end,
    JoinLists = function(...) -- Line: 26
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
    Set = function(a1, a2, a3) -- Line: 44
        local v1 = {}

        for k, v in pairs(a1) do
            v1[k] = v
        end

        v1[a2] = a3

        return v1
    end,
    Append = function(a1, ...) -- Line: 59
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
    RemoveFromDictionary = function(a1, ...) -- Line: 77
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
    RemoveFromList = function(a1, a2) -- Line: 99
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
    RemoveRangeFromList = function(a1, a2, a3) -- Line: 114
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
    RemoveValueFromList = function(a1, a2) -- Line: 129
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