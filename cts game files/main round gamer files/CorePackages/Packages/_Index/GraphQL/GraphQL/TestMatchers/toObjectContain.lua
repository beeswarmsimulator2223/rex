-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.TestMatchers.toObjectContain
-- Decompile time: 1.27 ms

local Parent = script.Parent.Parent.Parent
local inspect = require(Parent.LuauPolyfill).util.inspect
local deepContains = require(script.Parent.Parent.luaUtils.deepContains)

return function(a1, a2) -- Line: 20; upvalues: deepContains (val), inspect (val)
    local v1 = deepContains(a1, a2)
    local v2 = ""

    if not v1 then
        v2 = "received tbl: " .. (inspect(a2)) .. " expected item to be in table: " .. inspect(a1)
    end

    return {pass = v1, message = v2}
end