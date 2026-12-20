-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils["parse-graphql-json"]
-- Decompile time: 1.77 ms

local Parent = script.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Error = LuauPolyfill.Error
local v1 = {}
local buildClientSchema = (require(Parent.GraphQL)).buildClientSchema

require(script.Parent.loaders)
require(script.Parent.types)

local String = LuauPolyfill.String
local json = require(script.Parent.json)

local function stripBOM(a1) -- Line: 26; upvalues: String (val); types: a1: string
    local v1 = tostring(a1)

    if String.charCodeAt(v1, 1) == 65279 then
        v1 = String.slice(v1, 2)
    end

    return v1
end

local function parseBOM(a1) -- Line: 41; upvalues: json (val), String (val); types: a1: string
    local parse = json.parse
    local v1 = tostring(a1)

    if String.charCodeAt(v1, 1) == 65279 then
        v1 = String.slice(v1, 2)
    end

    return parse(v1)
end

function v1.parseGraphQLJSON(a1, a2, a3)
    -- Line: 44
    -- upvalues: json (val), String (val), Boolean (val), buildClientSchema (val), Error (val)
    -- types: a1: string, a2: string
    local parse = json.parse
    local v1 = tostring(a2)

    if String.charCodeAt(v1, 1) == 65279 then
        v1 = String.slice(v1, 2)
    end

    local data = parse(v1)

    if Boolean.toJSBoolean(data.data) then
        data = data.data
    end

    if data.kind == "Document" then
        return {location = a1, document = data}
    end

    if Boolean.toJSBoolean(data.__schema) then
        return {location = a1, schema = buildClientSchema(data, a3)}
    end

    if typeof(data) == "string" then
        return {location = a1, rawSDL = data}
    end

    error(Error.new("Not valid JSON content"))
end

return v1