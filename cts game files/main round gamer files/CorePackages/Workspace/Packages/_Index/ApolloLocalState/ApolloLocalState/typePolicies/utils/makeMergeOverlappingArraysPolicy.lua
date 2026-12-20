-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ApolloLocalState.ApolloLocalState.typePolicies.utils.makeMergeOverlappingArraysPolicy
-- Decompile time: 1.57 ms

return function(a1) -- Line: 1; types: a1: string
    return function(a1_2, a2, a3, a4) -- Line: 2; upvalues: a1 (val)
        local v1, v2
        local v3 = a2 or {}
        local v4 = a3 or {}

        if #v4 == 0 then
            return v3
        end

        if #v3 == 0 then
            return v4
        end

        local v5 = {}
        local v6 = table.clone(v3)

        for i, j in v6 do
            v1 = a4:readField(a1, j)

            if v1 then
                v5[v1] = i
            end
        end

        local v7 = nil
        local v8 = nil
        local v9 = a4

        for k, n in v4, v7, v8 do
            v1 = v9:readField(a1, n)

            if not v1 or not v5[v1] then
                table.insert(v6, n)
            else
                v2 = v5[v1]
                v6[v2] = (v9:mergeObjects(v6[v2], n))
            end
        end

        return v6
    end
end