-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Components.SearchResultsPage.searchMatchers
-- Decompile time: 30.99 ms

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")
require(InExperienceShop.Types)

local function tokenize(a1) -- Line: 41; types: a1: string
    local v1 = {}

    for i in string.gmatch(a1, "%S+") do
        table.insert(v1, i)
    end

    return v1
end

local function trim(a1) -- Line: 49; types: a1: string
    return string.match(a1, "^%s*(.-)%s*$") or ""
end

local function startsWith(a1, a2) -- Line: 53; types: a1: string, a2: string
    local v1 = #a2

    if #a1 < v1 then
        return false
    end

    return string.sub(a1, 1, #a2) == a2
end

local function anyWordEquals(a1, a2) -- Line: 60; types: a1: table, a2: string
    for i, j in a1 do
        if j == a2 then
            return true
        end
    end

    return false
end

local function anyWordStartsWith(a1, a2) -- Line: 69; types: a1: table, a2: string
    local v1, v2, v3
    local v4 = nil
    local v5 = nil
    local v6 = a2

    for i, j in a1, v4, v5 do
        v3 = #v6

        if not (#j < v3) then
            v1 = #v6
            v2 = string.sub(j, 1, v1) == v6
        else
            v2 = false
        end

        if v2 then
            return true
        end
    end

    return false
end

local function anyWordIncludes(a1, a2) -- Line: 78; types: a1: table, a2: string
    for i, j in a1 do
        if string.find(j, a2, 1, true) ~= nil then
            return true
        end
    end

    return false
end

local function maxEditsFor(a1) -- Line: 87; types: a1: number
    if a1 >= 8 then
        return 2
    end

    return 1
end

local function editDistanceWithin(a1, a2, a3) -- Line: 95; types: a1: string, a2: string, a3: number
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13

    if a1 == a2 then
        return true
    end

    local v14 = #a1
    local v15 = #a2

    if a3 < math.abs(v14 - v15) then
        return false
    end

    if v14 < v15 then
        v13 = a2
        a2 = a1
        a1 = v13
        v13 = v15
        v15 = v14
        v14 = v13
    end

    if v15 == 0 then
        return v14 <= a3
    end

    v13 = table.create(v15 + 1)
    local v16 = table.create(v15 + 1)
    local v17 = table.create(v15 + 1)

    for i = 0, v15 do
        v16[i + 1] = i
    end

    for j = 1, v14 do
        v17[1] = j
        v1 = j
        v2 = string.byte(a1, j)
        v3 = if j < 2 then 0 else string.byte(a1, j - 1)

        for k = 1, v15 do
            v5 = string.byte(a2, k)
            v6 = if v2 ~= v5 then 1 else 0
            v7 = v16[k + 1] + 1
            v9 = v17[k] + 1
            v10 = v16[k] + v6
            v11 = v7

            if v9 < v11 then
                v11 = v9
            end

            if v10 < v11 then
                v11 = v10
            end

            if j >= 2 and k >= 2 and v2 == string.byte(a2, k - 1) and v3 == v5 then
                v12 = v13[k - 1] + 1

                if v12 < v11 then
                    v11 = v12
                end
            end

            v17[k + 1] = v11

            if v11 < v1 then
                v1 = v11
            end
        end

        if v8 < v1 then
            return false
        end

        v4 = v16
        v16 = v17
        v17 = v13
        v13 = v4
    end

    return v16[v15 + 1] <= v8
end

local function anyWordWithinEditDistance(a1, a2, a3)
    -- Line: 164
    -- upvalues: editDistanceWithin (val)
    -- types: a1: table, a2: string, a3: number
    for i, j in a1 do
        if editDistanceWithin(a2, j, a3) then
            return true
        end
    end

    return false
end

local function anyWordHasFuzzyPrefix(a1, a2, a3)
    -- Line: 176
    -- upvalues: editDistanceWithin (val)
    -- types: a1: table, a2: string, a3: number
    local v1 = #a2

    for i, j in a1 do
        if v1 <= #j and editDistanceWithin(a2, string.sub(j, 1, v1), a3) then
            return true
        end
    end

    return false
end

local function scoreToken(a1, a2, a3, a4)
    -- Line: 215
    -- upvalues: anyWordHasFuzzyPrefix (val), anyWordIncludes (val), editDistanceWithin (val)
    -- types: a1: string, a2: table, a3: string, a4: number
    local v1, v2, v3, v4, v5, v6, v7

    if a1 == a3 then
        return 100
    end

    local v8 = a2
    local v9 = nil
    local v10 = nil

    for i, j in v8, v9, v10 do
        if j == a3 then
            if true then
                return 50
            end

            v8 = a2
            v9 = nil
            v10 = nil
            v6, v2, v1, v7 = a3, a2, a1, a4

            for k, n in v8, v9, v10 do
                v4 = #v6

                if not (#n < v4) then
                    v5 = #v6
                    v3 = string.sub(n, 1, v5) == v6
                else
                    v3 = false
                end

                if v3 then
                    if true then
                        return 20
                    end

                    if #v6 >= 5 and anyWordHasFuzzyPrefix(v2, v6, if not (#v6 >= 8) then 1 else 2) then
                        return 8
                    end

                    if #v6 > 1 and string.find(v1, v6, 1, true) ~= nil then
                        return 5
                    end

                    if #v6 == 1 and v7 > 1 and anyWordIncludes(v2, v6) then
                        return 5
                    end

                    if #v6 >= 4 then
                        v8 = if not (#v6 >= 8) then 1 else 2

                        for m, i5 in v2 do
                            if editDistanceWithin(v6, i5, v8) then
                                if true then
                                    return 12
                                end

                                return 0
                            end
                        end

                        if false then
                            return 12
                        end
                    end

                    return 0
                end
            end

            if false then
                return 20
            end

            if #v6 >= 5 and anyWordHasFuzzyPrefix(v2, v6, if not (#v6 >= 8) then 1 else 2) then
                return 8
            end

            if #v6 > 1 and string.find(v1, v6, 1, true) ~= nil then
                return 5
            end

            if #v6 == 1 and v7 > 1 and anyWordIncludes(v2, v6) then
                return 5
            end

            if #v6 >= 4 then
                v8 = if not (#v6 >= 8) then 1 else 2

                for i6, i7 in v2 do
                    if editDistanceWithin(v6, i7, v8) then
                        if true then
                            return 12
                        end

                        return 0
                    end
                end

                if false then
                    return 12
                end
            end

            return 0
        end
    end

    if false then
        return 50
    end

    v8 = a2
    v9 = nil
    v10 = nil
    v6, v2, v1, v7 = a3, a2, a1, a4

    for i8, i9 in v8, v9, v10 do
        v4 = #v6

        if not (#i9 < v4) then
            v5 = #v6
            v3 = string.sub(i9, 1, v5) == v6
        else
            v3 = false
        end

        if v3 then
            if true then
                return 20
            end

            if #v6 >= 5 and anyWordHasFuzzyPrefix(v2, v6, if not (#v6 >= 8) then 1 else 2) then
                return 8
            end

            if #v6 > 1 and string.find(v1, v6, 1, true) ~= nil then
                return 5
            end

            if #v6 == 1 and v7 > 1 and anyWordIncludes(v2, v6) then
                return 5
            end

            if #v6 >= 4 then
                v8 = if not (#v6 >= 8) then 1 else 2

                for i10, i11 in v2 do
                    if editDistanceWithin(v6, i11, v8) then
                        if true then
                            return 12
                        end

                        return 0
                    end
                end

                if false then
                    return 12
                end
            end

            return 0
        end
    end

    if false then
        return 20
    end

    if #v6 >= 5 and anyWordHasFuzzyPrefix(v2, v6, if not (#v6 >= 8) then 1 else 2) then
        return 8
    end

    if #v6 > 1 and string.find(v1, v6, 1, true) ~= nil then
        return 5
    end

    if #v6 == 1 and v7 > 1 and anyWordIncludes(v2, v6) then
        return 5
    end

    if #v6 >= 4 then
        v8 = if not (#v6 >= 8) then 1 else 2

        for i12, i13 in v2 do
            if editDistanceWithin(v6, i13, v8) then
                if true then
                    return 12
                end

                return 0
            end
        end

        if false then
            return 12
        end
    end

    return 0
end

return {
    substringMatch = function(a1, a2, a3) -- Line: 191; types: a1: table, a2: string, a3: number
        if a3 <= 0 or a2 == "" then
            return {}
        end

        local v1 = string.lower(a2)
        local v2 = {}

        for i, j in a1 do
            if string.find(string.lower(j.name), v1, 1, true) ~= nil then
                table.insert(v2, j)

                if a3 <= #v2 then
                    break
                end
            end
        end

        return v2
    end,
    fuzzyMatch = function(a1, a2, a3) -- Line: 256; upvalues: scoreToken (val); types: a1: table, a2: string, a3: number
        local v1, v2, v3, v4, v5

        if a3 <= 0 then
            return {}
        end

        local v6 = string.lower(string.match(a2, "^%s*(.-)%s*$") or "")

        if v6 == "" then
            return a1
        end

        local v7 = {}

        for i in string.gmatch(v6, "%S+") do
            table.insert(v7, i)
        end

        local v8 = #v7
        local v9 = {}
        local v10 = nil
        local v11 = nil

        for j, k in a1, v10, v11 do
            v1 = string.lower(k.name)
            v2 = {}

            for n in string.gmatch(v1, "%S+") do
                table.insert(v2, n)
            end

            v3 = 0
            v4 = false

            for m, i5 in v7 do
                v5 = scoreToken(v1, v2, i5, v8)

                if v5 == 0 then
                    v4 = true
                    break
                end

                v3 = v3 + v5
            end

            if not v4 then
                table.insert(
                    v9,
                    {item = k, score = v3, index = j}
                )
            end
        end

        table.sort(
            v9,
            function(a1, a2) -- Line: 294
                if a1.score ~= a2.score then
                    return a2.score < a1.score
                end

                return a1.index < a2.index
            end
        )

        local v12 = math.min(a3, #v9)
        v10 = table.create(v12)

        for i6 = 1, v12 do
            v10[i6] = v9[i6].item
        end

        return v10
    end,
}