-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSearch.AvatarExperienceSearch.Api.GetTrendingSearchQueries.getTrendingSearchQueries
-- Decompile time: 1.87 ms

local Parent = script:FindFirstAncestor("AvatarExperienceSearch").Parent
local Http = require(Parent.Http)

require(Parent.LuauPolyfill)

local Url = Http.Url

local function normalizeQueries(a1) -- Line: 22
    if a1 ~= nil and a1.error == nil and type(a1.queries) == "table" then
        local v1 = {}

        for i, j in a1.queries do
            if type(j) == "string" and j ~= "" then
                table.insert(v1, j)
            end
        end

        return v1
    end

    return {}
end

return function(a1) -- Line: 41; upvalues: Url (val), normalizeQueries (val); types: a1: function
    local v1, v2 = a1(
        ("%*v1/topic/get-topics"):format(Url.CATALOG_URL),
        "POST",
        {postBody = "{}"}
    )
    return (v1:andThen(function(a1) -- Line: 45; upvalues: normalizeQueries (upval)
        return (normalizeQueries(a1.responseBody))
    end)), v2
end