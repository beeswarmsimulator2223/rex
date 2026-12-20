-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.TestMatchers.devPrint
-- Decompile time: 0.90 ms

local Parent = script.Parent.Parent.Parent
local inspect = require(Parent.LuauPolyfill).util.inspect

return function(...) -- Line: 19; upvalues: inspect (val)
    local v1
    local v2 = {}

    for i = 1, (select("#", ...)) do
        v1 = select(i, ...)
        v2[i] = (inspect(v1))
    end

    print(table.unpack(v2))
end