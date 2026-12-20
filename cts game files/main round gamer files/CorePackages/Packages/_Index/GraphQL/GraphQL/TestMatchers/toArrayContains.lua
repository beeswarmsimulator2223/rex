-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.TestMatchers.toArrayContains
-- Decompile time: 0.87 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local inspect = require(Parent.LuauPolyfill).util.inspect
local arrayContains = require(Parent_2.luaUtils.arrayContains)

return function(a1, a2, a3) -- Line: 20; upvalues: arrayContains (val), inspect (val)
    local v1 = arrayContains(a1, a2, a3)
    local v2 = ""

    if not v1 then
        v2 = "received tbl: " .. (inspect(a2)) .. " expected item to be in table: " .. inspect(a1)
    end

    return {pass = v1, message = v2}
end