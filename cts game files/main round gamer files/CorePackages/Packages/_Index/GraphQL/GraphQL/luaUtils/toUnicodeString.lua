-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.luaUtils.toUnicodeString
-- Decompile time: 1.06 ms

local Parent_3 = script.Parent.Parent.Parent
local String = require(Parent_3.LuauPolyfill).String

return function(a1) -- Line: 6; upvalues: String (val)
    return "\"\\u" .. String.slice("0000" .. (string.format("%x", a1)), -4):upper() .. "\""
end