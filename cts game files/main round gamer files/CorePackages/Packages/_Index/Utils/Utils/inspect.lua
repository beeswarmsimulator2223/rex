-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.inspect
-- Decompile time: 5.51 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local instanceof = LuauPolyfill.instanceof
local Error = LuauPolyfill.Error
local v1 = {}
local formatValue = nil
local formatObjectValue = nil
local formatArray = nil
local isJSONable = nil
local formatObject = nil
local getObjectTag = nil
local GraphQLError = require(Parent.GraphQL).GraphQLError
local isAggregateError = (require(script.Parent.AggregateError)).isAggregateError

function v1.inspect(a1) -- Line: 40; upvalues: formatValue (ref)
    return formatValue(
        a1,
        {}
    )
end

function formatValue(a1, a2) -- Line: 46; upvalues: Boolean (val), formatObjectValue (ref)
    local v1 = typeof(a1)

    if v1 == "string" then
        return "\"" .. a1 .. "\""
    end

    if v1 ~= "function" then
        if v1 == "table" then
            return formatObjectValue(a1, a2)
        end

        return (tostring(a1))
    end

    local v2 = debug.info(a1, "n")

    if Boolean.toJSBoolean(v2) then
        return (("[function %s]"):format(v2))
    end

    return "[function]"
end

local function formatError(a1) -- Line: 75; upvalues: instanceof (val), GraphQLError (val)
    if instanceof(a1, GraphQLError) then
        return (tostring(a1))
    end

    return ("%s: %s;\n %s"):format(tostring(a1.name), tostring(a1.message), (tostring(a1.stack)))
end

function formatObjectValue(a1, a2)
    -- Line: 83
    -- upvalues: instanceof (val), Error (val), isAggregateError (val), GraphQLError (val), formatArray (ref)
    -- upvalues: formatError (val), Boolean (val), Array (val), isJSONable (ref), formatValue (ref), formatObject (ref)
    local v1

    if a1 == nil then
        return "null"
    end

    if instanceof(a1, Error) then
        if not isAggregateError(a1) then
            return formatError(a1)
        end

        v1 = if not instanceof(a1, GraphQLError) then
            ("%s: %s;\n %s"):format(tostring(a1.name), tostring(a1.message), (tostring(a1.stack)))
        else
            tostring(a1)

        return v1 .. "\n" .. formatArray(a1.errors, a2)
    end

    if Boolean.toJSBoolean(Array.includes(a2, a1)) then
        return "[Circular]"
    end

    local v2 = Array.concat(
        {},
        a2,
        {a1}
    )

    if not Boolean.toJSBoolean(isJSONable(a1)) then
        if Boolean.toJSBoolean(Array.isArray(a1)) then
            return formatArray(a1, v2)
        end

        return formatObject(a1, v2)
    end

    v1 = a1:toJSON()

    if v1 == a1 then
        return formatObject(a1, v2)
    end

    if typeof(v1) == "string" then
        return v1
    end

    return (formatValue(v1, v2))
end

function isJSONable(a1) -- Line: 139
    return typeof(a1.toJSON) == "function"
end

function formatObject(a1, a2) -- Line: 147; upvalues: Object (val), getObjectTag (ref), Array (val), formatValue (ref)
    local v1 = Object.entries(a1)

    if #v1 == 0 then
        return "{}"
    end

    if #a2 > 3 then
        return "[" .. (tostring((getObjectTag(a1)))) .. "]"
    end

    return "{ "
        .. (tostring(
            (Array.join(
                Array.map(
                    v1,
                    function(a1) -- Line: 165; upvalues: formatValue (upval), a2 (val)
                        local v1, v2 = table.unpack(a1, 1, 2)
                        return (tostring(v1)) .. ": " .. tostring((formatValue(v2, a2)))
                    end
                ),
                ", "
            ))
        ))
            .. " }"
end

function formatArray(a1, a2) -- Line: 175; upvalues: formatValue (ref), Array (val)
    if #a1 == 0 then
        return "[]"
    end

    if #a2 > 3 then
        return "[Array]"
    end

    local v1 = #a1
    local v2 = #a1
    local v3 = {}
    local v4 = 1

    while v4 <= v1 do
        table.insert(v3, (formatValue(a1[v4], a2)))

        v4 = v4 + 1
    end

    if v2 == 1 then
        table.insert(v3, "... 1 more item")
    elseif v2 > 1 then
        table.insert(v3, (("... %s more items"):format((tostring(v2)))))
    end

    return "[" .. (tostring((Array.join(v3, ", ")))) .. "]"
end

function getObjectTag(a1) -- Line: 230
    return "Object"
end

return v1