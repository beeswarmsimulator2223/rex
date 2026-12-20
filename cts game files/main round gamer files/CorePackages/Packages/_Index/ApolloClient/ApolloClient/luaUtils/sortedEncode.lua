-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.luaUtils.sortedEncode
-- Decompile time: 1.51 ms

local Parent_3 = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent_3.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local HttpService = game:GetService("HttpService")

function sortedEncode(a1) -- Line: 14; upvalues: Array (val), Object (val), HttpService (val)
    if not Array.isArray(a1) and typeof(a1) == "table" then
        return "{"
            .. (Array.join(
                Array.map(
                    Array.sort(Object.keys(a1)),
                    function(a1_2) -- Line: 16; upvalues: HttpService (upval), a1 (val)
                        return (HttpService:JSONEncode(a1_2)) .. ":" .. sortedEncode(a1[a1_2])
                    end
                ),
                ","
            ))
                .. "}"
    end

    return HttpService:JSONEncode(a1)
end

return {sortedEncode = sortedEncode}