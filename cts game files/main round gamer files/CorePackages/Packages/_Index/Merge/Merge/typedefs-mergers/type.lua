-- Script path: game:GetService("CorePackages").Packages._Index.Merge.Merge["typedefs-mergers"].type
-- Decompile time: 2.62 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Error = LuauPolyfill.Error
local Object = LuauPolyfill.Object
local v1 = {}

require(script.Parent["merge-typedefs_types"])

local Kind = (require(Parent.GraphQL)).Kind
local mergeFields = require(script.Parent.fields).mergeFields
local mergeDirectives = require(script.Parent.directives).mergeDirectives
local mergeNamedTypeArray = (require(script.Parent["merge-named-type-array"])).mergeNamedTypeArray

function v1.mergeType(a1, a2, a3)
    -- Line: 29
    -- upvalues: Boolean (val), mergeFields (val), mergeDirectives (val), mergeNamedTypeArray (val), Error (val)
    -- upvalues: Object (val), Kind (val)
    if a2 then
        local success, err = pcall(function()
            -- Line: 41
            -- upvalues: a1 (val), Boolean (upval), a2 (val), a3 (val), mergeFields (upval), mergeDirectives (upval)
            -- upvalues: mergeNamedTypeArray (upval)
            local v1 = {name = a1.name}
            local description = if not Boolean.toJSBoolean(a1.description) then
                a2.description
            else
                a1.description
            v1.description = description
            v1.kind = if not a3 then
                if a1.kind == "ObjectTypeDefinition" then
                    "ObjectTypeDefinition"
                else
                    if a2.kind ~= "ObjectTypeDefinition" then
                        "ObjectTypeExtension"
                    else
                        "ObjectTypeDefinition"
            else
                if Boolean.toJSBoolean(a3.convertExtensions) then
                    "ObjectTypeDefinition"
                else
                    if a1.kind == "ObjectTypeDefinition" then
                        "ObjectTypeDefinition"
                    else
                        if a2.kind ~= "ObjectTypeDefinition" then
                            "ObjectTypeExtension"
                        else
                            "ObjectTypeDefinition"
            v1.loc = a1.loc
            v1.fields = mergeFields(a1, a1.fields, a2.fields, a3)
            v1.directives = mergeDirectives(a1.directives, a2.directives, a3)
            v1.interfaces = mergeNamedTypeArray(a1.interfaces, a2.interfaces, a3)

            return v1
        end)

        if not success then
            error(Error.new(("Unable to merge GraphQL type \"%s\": %s"):format(tostring(a1.name.value), (tostring(err.message)))))
        end

        return err
    end

    if a3 and Boolean.toJSBoolean(a3.convertExtensions) then
        return (Object.assign(
            {},
            a1,
            {kind = Kind.OBJECT_TYPE_DEFINITION}
        ))
    end

    return a1
end

return v1