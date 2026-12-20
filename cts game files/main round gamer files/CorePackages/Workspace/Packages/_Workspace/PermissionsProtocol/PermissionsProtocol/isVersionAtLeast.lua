-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PermissionsProtocol.PermissionsProtocol.isVersionAtLeast
-- Decompile time: 1.63 ms

local function parseVersion(a1) -- Line: 1; types: a1: string
    local v1 = {}

    for i, j in string.split(a1, ".") do
        if string.match(j, "^%d+$") == nil then
            return nil
        end

        table.insert(v1, (tonumber(j)))
    end

    return v1
end

return function(a1, a2) -- Line: 17; upvalues: parseVersion (val); types: a1: string, a2: string
    local v1 = parseVersion(a1)
    local v2 = parseVersion(a2)

    if v1 ~= nil and v2 ~= nil then
        local v3
        local v4 = #v1

        for i = 1, (math.max(v4, #v2)) do
            v3 = v1[i] or 0
            v4 = v2[i] or 0

            if v3 ~= v4 then
                return v4 < v3
            end
        end

        return true
    end

    return false
end