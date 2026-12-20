-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GraphQLServer.GraphQLServer.fillRequestedNames
-- Decompile time: 2.99 ms

return function(a1, a2) -- Line: 4; types: a1: table?, a2: table
    local v1 = {}
    local v2 = a2
    local v3 = nil

    for i, j in v2, nil, v3 do
        if string.sub(j, 1, 6) == "names." then
            table.insert(v1, (string.sub(j, 7)))
        end
    end

    if a1 ~= nil and #v1 ~= 0 then
        local v4, v5
        v2 = {}
        v3 = nil
        local v6 = nil

        for k, n in a1, v3, v6 do
            v5 = if type(n.names) ~= "table" then {} else table.clone(n.names)

            for m, i5 in v1 do
                if type(v5[i5]) ~= "string" then
                    v5[i5] = ""
                end
            end

            v4 = table.clone(n)
            v4.names = v5

            table.insert(v2, v4)
        end

        return v2
    end

    return a1
end