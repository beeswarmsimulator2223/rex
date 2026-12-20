-- Script path: game:GetService("CorePackages").Packages._Index.Collections.Collections.Object.entries
-- Decompile time: 1.47 ms

local Parent_3 = script.Parent.Parent.Parent
require(Parent_3.ES7Types)

return function(a1) -- Line: 24
    assert(a1 ~= nil, "cannot get entries from a nil value")

    local v1 = typeof(a1)
    local v2 = {}

    if v1 == "table" then
        for k, v in pairs(a1) do
            table.insert(
                v2,
                {k, v}
            )
        end

        return v2
    end

    if v1 == "string" then
        local v3

        for i = 1, (string.len(a1)) do
            v3 = {tostring(i), (string.sub(a1, i, i))}
            v2[i] = v3
        end
    end

    return v2
end