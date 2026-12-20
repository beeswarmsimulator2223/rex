-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.helpers
-- Decompile time: 4.16 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Error = LuauPolyfill.Error
local Object = LuauPolyfill.Object
local v1 = {}
local parse = (require(Parent.GraphQL)).parse
local LuauRegExp = require(Parent.LuauRegExp)

function v1.asArray(a1) -- Line: 23; upvalues: Boolean (val), Array (val)
    if Boolean.toJSBoolean(Array.isArray(a1)) then
        return a1
    end

    if Boolean.toJSBoolean(a1) then
        return {a1}
    end

    return {}
end

local u21 = LuauRegExp("\\.[a-zA-Z0-9]+$")

function v1.isDocumentString(a1) -- Line: 31; upvalues: Boolean (val), u21 (val), parse (val)
    if typeof(a1) ~= "string" or Boolean.toJSBoolean(u21:test(a1)) then
        return false
    end

    local success, err = pcall(function() -- Line: 53; upvalues: parse (upval), a1 (val)
        parse(a1)
        return true
    end)

    if not success then
        return false
    end

    return err
end

local u25 = LuauRegExp("[‘“!%^<=>`]")

function v1.isValidPath(a1) -- Line: 68; upvalues: Boolean (val), u25 (val)
    local v1 = false

    if typeof(a1) == "string" then
        v1 = not Boolean.toJSBoolean(u25:test(a1))
    end

    return v1
end

function v1.compareStrings(a1, a2) -- Line: 72
    if (tostring(a1)) < tostring(a2) then
        return -1
    end

    local v1 = tostring(a1)

    if tostring(a2) < v1 then
        return 1
    end

    return 0
end

local function nodeToString(a1) -- Line: 96; upvalues: Array (val), Object (val)
    local value = nil

    if Array.indexOf(Object.keys(a1), "alias") ~= -1 then
        value = if typeof(a1.alias) ~= "table" then nil else a1.alias.value
    end

    if value == nil and Array.indexOf(Object.keys(a1), "name") ~= -1 then
        value = if typeof(a1.name) ~= "table" then nil else a1.name.value
    end

    if value == nil then
        value = a1.kind
    end

    return value
end

v1.nodeToString = nodeToString

function v1.compareNodes(a1, a2, a3) -- Line: 122; upvalues: nodeToString (val); types: a3: function?
    local v1 = nodeToString(a1)
    local v2 = nodeToString(a2)

    if typeof(a3) == "function" then
        return a3(v1, v2)
    end

    if (tostring(v1)) < tostring(v2) then
        return -1
    end

    local v3 = tostring(v1)

    if tostring(v2) < v3 then
        return 1
    end

    return 0
end

function v1.isSome(a1) -- Line: 131; upvalues: Object (val)
    local v1 = false

    if a1 ~= nil then
        v1 = a1 ~= Object.None
    end

    return v1
end

function v1.assertSome(a1, a2) -- Line: 140; upvalues: Error (val); types: a2: string?
    local v1 = if a2 == nil then "Value should be something" else a2

    if a1 == nil then
        error(Error.new(v1))
    end

    return true
end

return v1