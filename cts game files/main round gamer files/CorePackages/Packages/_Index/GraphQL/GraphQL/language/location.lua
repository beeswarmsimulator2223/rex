-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.language.location
-- Decompile time: 0.88 ms

local Parent_3 = script.Parent.Parent.Parent
local String = require(Parent_3.LuauPolyfill).String

require(script.Parent.source)

return {
    getLocation = function(a1, a2) -- Line: 27; upvalues: String (val); types: a2: number
        local v1
        local v2 = {"\r\n", "\r", "\n"}
        local v3 = 1
        local v4 = a2
        local v5 = String.findOr(a1.body, v2)

        while v5 ~= nil do
            if not (v5.index < a2) then
                break
            end

            v1 = v5.index + string.len(v5.match)
            v3 = v3 + 1
            v4 = a2 + 1 - v1
            v5 = String.findOr(a1.body, v2, v1)
        end

        return {line = v3, column = v4}
    end,
}