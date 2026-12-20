-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Util.resolveEmoteId
-- Decompile time: 2.33 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
require(Parent.MomentsTypes)

local isCanonicalNonzeroUuid = require(script.Parent.isCanonicalNonzeroUuid)

return {
    resolveEmoteIdForReaction = function(a1, a2) -- Line: 23; types: a1: table
        local v1
        local v2 = string.gsub(string.lower(a2), "%-", "")
        local v3 = if v2 ~= "crying" then v2 else "cry"
        local v4 = nil
        local v5 = nil
        local v6 = a2

        for i, j in a1, v4, v5 do
            if j.id == v6 then
                return j.id
            end

            v1 = string.gsub(string.lower(j.name), "%-", "")

            if (if v1 ~= "crying" then v1 else "cry") == v3 then
                return j.id
            end
        end

        return v6
    end,
    resolveOptionalEmoteIdForReaction = function(a1, a2) -- Line: 37; upvalues: isCanonicalNonzeroUuid (val); types: a1: table
        local v1
        local v2 = string.gsub(string.lower(a2), "%-", "")
        local v3 = if v2 ~= "crying" then v2 else "cry"
        local v4 = nil
        local v5 = nil

        for i, j in a1, v4, v5 do
            v1 = string.gsub(string.lower(j.name), "%-", "")

            if (if v1 ~= "crying" then v1 else "cry") == v3 and isCanonicalNonzeroUuid(j.id) then
                return j.id
            end
        end

        return nil
    end,
    reactionTypeForEmoteId = function(a1, a2) -- Line: 47; types: a1: table, a2: string
        local v1

        for i, j in a1 do
            if j.id == a2 then
                v1 = string.gsub(string.lower(j.name), "%-", "")

                if v1 == "crying" then
                    return "cry"
                end

                return v1
            end
        end

        return a2
    end,
    normalizeName = function(a1) -- Line: 13; types: a1: string
        local v1 = string.gsub(string.lower(a1), "%-", "")

        if v1 == "crying" then
            return "cry"
        end

        return v1
    end,
}