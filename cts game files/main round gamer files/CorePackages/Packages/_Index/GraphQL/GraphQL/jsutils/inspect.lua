-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.jsutils.inspect
-- Decompile time: 4.04 ms

local HttpService = game:GetService("HttpService")
local Parent_3 = script.Parent
local Parent_4 = Parent_3.Parent
local Parent_2 = Parent_3.Parent.Parent
local LuauPolyfill = require(Parent_2.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local null = require(Parent_4.luaUtils.null)
local formatValue = nil
local formatObjectValue = nil
local formatArray = nil
local formatObject = nil
local getObjectTag = nil

function formatValue(a1, a2) -- Line: 37; upvalues: HttpService (val), null (val), formatObjectValue (ref)
    local v1 = typeof(a1)

    if v1 == "string" then
        return HttpService:JSONEncode(a1)
    end

    if v1 == "number" then
        if a1 ~= a1 then
            return "NaN"
        end

        if a1 == (1 / 0) then
            return "Infinity"
        end

        if a1 == (-1 / 0) then
            return "-Infinity"
        end

        return (tostring(a1))
    end

    if v1 == "function" then
        return "[function]"
    end

    if v1 ~= "table" then
        return (tostring(a1))
    end

    if a1 == null then
        return "null"
    end

    return formatObjectValue(a1, a2)
end

function formatObjectValue(a1, a2)
    -- Line: 65
    -- upvalues: formatValue (ref), Array (val), formatArray (ref), formatObject (ref)
    if table.find(a2, a1) ~= nil then
        return "[Circular]"
    end

    local v1 = {unpack(a2)}
    table.insert(v1, a1)

    if typeof(a1.toJSON) ~= "function" then
        if Array.isArray(a1) then
            return formatArray(a1, v1)
        end

        return formatObject(a1, v1)
    end

    local v2 = a1:toJSON(a1)

    if v2 == a1 then
        return formatObject(a1, v1)
    end

    if typeof(v2) == "string" then
        return v2
    end

    return formatValue(v2, v1)
end

function formatObject(a1, a2) -- Line: 90; upvalues: Object (val), getObjectTag (ref), formatValue (ref)
    local v1, v2
    local v3 = Object.keys(a1)

    if #v3 == 0 then
        return "{}"
    end

    if #a2 > 2 then
        return "[" .. (getObjectTag(a1)) .. "]"
    end

    local v4 = {}
    local v5 = #v3

    for i = 1, v5 do
        v1 = v3[i]
        v2 = formatValue(a1[v1], a2)
        v4[i] = v1 .. ": " .. v2
    end

    return "{ " .. (table.concat(v4, ", ")) .. " }"
end

function formatArray(a1, a2) -- Line: 111; upvalues: formatValue (ref)
    local v1 = #a1

    if v1 == 0 then
        return "[]"
    end

    if #a2 > 2 then
        return "[Array]"
    end

    local v2 = math.min(10, v1)
    local v3 = v1 - v2
    local v4 = {}

    for i = 1, v2 do
        v4[i] = (formatValue(a1[i], a2))
    end

    if v3 == 1 then
        table.insert(v4, "... 1 more item")
    elseif v3 > 1 then
        table.insert(v4, (("... %d more items"):format(v3)))
    end

    return "[" .. (table.concat(v4, ", ")) .. "]"
end

function getObjectTag(a1) -- Line: 137
    return "Object"
end

return {
    inspect = function(a1) -- Line: 33; upvalues: formatValue (ref)
        return formatValue(
            a1,
            {}
        )
    end,
}