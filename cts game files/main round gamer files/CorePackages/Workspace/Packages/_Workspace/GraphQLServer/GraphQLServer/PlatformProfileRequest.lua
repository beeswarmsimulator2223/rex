-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.PlatformProfileRequest
-- Decompile time: 2.04 ms

return {
    hasPlatformFields = function(a1) -- Line: 2; types: a1: table
        local v1 = true

        if table.find(a1, "names.platformName") == nil then
            v1 = table.find(a1, "platformProfileId") ~= nil
        end

        return v1
    end,
    normalizeProfiles = function(a1, a2) -- Line: 6; types: a1: table, a2: table
        local v1, v2
        local v3 = table.find(a2, "names.platformName") ~= nil
        local v4 = table.find(a2, "platformProfileId") ~= nil

        if not v3 and not v4 then
            return a1
        end

        local v5 = {}
        local v6 = nil
        local v7 = nil

        for i, j in a1, v6, v7 do
            v1 = table.clone(j)

            if v3 then
                if type(
                    (if type(j.names) ~= "table" then {} else table.clone(j.names)).platformName
                )
                    ~= "string" then
                    v2.platformName = ""
                end

                v1.names = v2
            end

            if v4 and type(v1.platformProfileId) ~= "string" then
                v1.platformProfileId = ""
            end

            table.insert(v5, v1)
        end

        return v5
    end,
}