-- Script path: game:GetService("CorePackages").Packages._Index.Merge.Merge["typedefs-mergers"].enum
-- Decompile time: 1.44 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local v1 = {}
local Kind = (require(Parent.GraphQL)).Kind
local mergeDirectives = require(script.Parent.directives).mergeDirectives
local mergeEnumValues = require(script.Parent["enum-values"]).mergeEnumValues

require(script.Parent["merge-typedefs_types"])

function v1.mergeEnum(a1, a2, a3)
    -- Line: 26
    -- upvalues: Boolean (val), mergeDirectives (val), mergeEnumValues (val), Object (val), Kind (val)
    if not Boolean.toJSBoolean(a2) then
        if a3 and Boolean.toJSBoolean(a3.convertExtensions) then
            return (Object.assign(
                {},
                a1,
                {kind = Kind.ENUM_TYPE_DEFINITION}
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
    v1.kind = if not a3 then
        if a1.kind == "EnumTypeDefinition" then
            "EnumTypeDefinition"
        else
            if a2.kind ~= "EnumTypeDefinition" then "EnumTypeExtension" else "EnumTypeDefinition"
    else
        if Boolean.toJSBoolean(a3.convertExtensions) then
            "EnumTypeDefinition"
        else
            if a1.kind == "EnumTypeDefinition" then
                "EnumTypeDefinition"
            else
                if a2.kind ~= "EnumTypeDefinition" then "EnumTypeExtension" else "EnumTypeDefinition"
    v1.loc = a1.loc
    v1.directives = mergeDirectives(a1.directives, a2.directives, a3)
    v1.values = mergeEnumValues(a1.values, a2.values, a3)

    return v1
end

return v1