-- Script path: game:GetService("CorePackages").Packages._Index.Merge.Merge["typedefs-mergers"].union
-- Decompile time: 2.32 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local v1 = {}
local Kind = (require(Parent.GraphQL)).Kind
local mergeDirectives = require(script.Parent.directives).mergeDirectives
local mergeNamedTypeArray = require(script.Parent["merge-named-type-array"]).mergeNamedTypeArray

require(script.Parent["merge-typedefs_types"])

function v1.mergeUnion(a1, a2, a3)
    -- Line: 26
    -- upvalues: Boolean (val), mergeDirectives (val), Kind (val), mergeNamedTypeArray (val), Object (val)
    if not a2 then
        if a3 and Boolean.toJSBoolean(a3.convertExtensions) then
            return (Object.assign(
                {},
                a1,
                {kind = Kind.UNION_TYPE_DEFINITION}
            ))
        end

        return a1
    end

    local v1 = {name = a1.name}
    local description = if not Boolean.toJSBoolean(a1.description) then
        a2.description
    else
        a1.description
    v1.description = description
    v1.directives = mergeDirectives(a1.directives, a2.directives, a3)
    local UNION_TYPE_EXTENSION = if not a3 then
        if a1.kind == "UnionTypeDefinition" then
            Kind.UNION_TYPE_DEFINITION
        else
            if a2.kind ~= "UnionTypeDefinition" then
                Kind.UNION_TYPE_EXTENSION
            else
                Kind.UNION_TYPE_DEFINITION
    else
        if Boolean.toJSBoolean(a3.convertExtensions) then
            Kind.UNION_TYPE_DEFINITION
        else
            if a1.kind == "UnionTypeDefinition" then
                Kind.UNION_TYPE_DEFINITION
            else
                if a2.kind ~= "UnionTypeDefinition" then
                    Kind.UNION_TYPE_EXTENSION
                else
                    Kind.UNION_TYPE_DEFINITION
    v1.kind = UNION_TYPE_EXTENSION
    v1.loc = a1.loc
    v1.types = mergeNamedTypeArray(a1.types, a2.types, a3)

    return v1
end

return v1