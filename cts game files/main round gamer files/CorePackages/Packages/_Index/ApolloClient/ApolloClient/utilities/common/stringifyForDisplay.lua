-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.common.stringifyForDisplay
-- Decompile time: 1.78 ms

local v1 = {}
local Parent = script.Parent.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local String = LuauPolyfill.String
local HttpService = game:GetService("HttpService")
local makeUniqueId = (require(script.Parent.makeUniqueId)).makeUniqueId

function replaceUndefined(a1, a2) -- Line: 20; upvalues: Array (val)
    if not Array.isArray(a1) then
        return a1
    end

    local v1 = {}
    local v2 = #a1
    local v3, v4 = a1, a2

    for i = 1, v2 do
        if v3[i] ~= nil then
            table.insert(v1, v3[i])
        else
            table.insert(v1, v4)
        end
    end

    return v1
end

function v1.stringifyForDisplay(a1)
    -- Line: 35
    -- upvalues: makeUniqueId (val), Array (val), String (val), HttpService (val)
    local stringifyForDisplay = makeUniqueId("stringifyForDisplay")
    return Array.join(String.split(HttpService:JSONEncode((replaceUndefined(a1, stringifyForDisplay))), HttpService:JSONEncode(stringifyForDisplay)), "<undefined>")
end

return v1