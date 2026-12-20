-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppCommonLib.AppCommonLib.Immutable
-- Decompile time: 8.95 ms

local u5 = game:DefineFastFlag("ImmutableJoinDictionariesUseTableClone", false)
return {
    JoinDictionaries = function(...) -- Line: 12; upvalues: u5 (val)
        local v1
        local v2 = select("#", ...)

        if u5 and v2 > 0 then
            v1 = table.clone(select(1, ...))

            for i = 2, v2 do
                for j, k in (select(i, ...)) do
                    v1[j] = k
                end
            end

            return v1
        end

        v1 = {}

        for n = 1, v2 do
            for k2, v in pairs((select(n, ...))) do
                v1[k2] = v
            end
        end

        return v1
    end,
    JoinLists = function(...) -- Line: 44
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
    Set = function(a1, a2, a3) -- Line: 62
        local v1 = table.clone(a1)
        v1[a2] = a3

        return v1
    end,
    Append = function(a1, ...) -- Line: 71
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
    RemoveFromDictionary = function(a1, ...) -- Line: 89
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
    RemoveFromList = function(a1, a2) -- Line: 111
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
    RemoveRangeFromList = function(a1, a2, a3) -- Line: 126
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
    RemoveValueFromList = function(a1, a2) -- Line: 141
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