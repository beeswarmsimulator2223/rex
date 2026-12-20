-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.language.__tests__.toJSONDeep
-- Decompile time: 0.90 ms

local toJSONDeep
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Array = require(Parent.LuauPolyfill).Array
local isObjectLike = require(Parent_2.jsutils.isObjectLike).isObjectLike

function toJSONDeep(a1) -- Line: 18; upvalues: isObjectLike (val), Array (val), toJSONDeep (val)
    if not isObjectLike(a1) then
        return a1
    end

    if type(a1.toJSON) == "function" then
        return a1:toJSON()
    end

    if Array.isArray(a1) then
        return Array.map(a1, toJSONDeep)
    end

    local v1 = {}

    for k, v in pairs(a1) do
        v1[k] = (toJSONDeep(v))
    end

    return v1
end

return {toJSONDeep = toJSONDeep}