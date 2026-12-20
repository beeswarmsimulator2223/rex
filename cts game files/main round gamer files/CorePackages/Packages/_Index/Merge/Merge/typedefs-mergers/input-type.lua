-- Script path: game:GetService("CorePackages").Packages._Index.Merge.Merge["typedefs-mergers"]["input-type"]
-- Decompile time: 2.91 ms

local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfill.Boolean
local Error = LuauPolyfill.Error
local Object = LuauPolyfill.Object
local v1 = {}

require(script.Parent["merge-typedefs_types"])

local Kind = (require(Parent.GraphQL)).Kind
local mergeFields = require(script.Parent.fields).mergeFields
local mergeDirectives = (require(script.Parent.directives)).mergeDirectives

function v1.mergeInputType(a1, a2, a3)
    -- Line: 29
    -- upvalues: Boolean (val), mergeFields (val), mergeDirectives (val), Error (val), Object (val), Kind (val)
    if Boolean.toJSBoolean(a2) then
        local success, err = pcall(function()
            -- Line: 37
            -- upvalues: a1 (val), Boolean (upval), a2 (val), a3 (val), mergeFields (upval), mergeDirectives (upval)
            local v1 = {name = a1.name}
            local description = if not Boolean.toJSBoolean(a1.description) then
                a2.description
            else
                a1.description
            v1.description = description
            local toJSBoolean = Boolean.toJSBoolean
            v1.kind = if toJSBoolean(a3 and a3.convertExtensions) then
                "InputObjectTypeDefinition"
            else
                if a1.kind == "InputObjectTypeDefinition" then
                    "InputObjectTypeDefinition"
                else
                    if a2.kind ~= "InputObjectTypeDefinition" then
                        "InputObjectTypeExtension"
                    else
                        "InputObjectTypeDefinition"
            v1.loc = a1.loc
            v1.fields = mergeFields(a1, a1.fields, a2.fields, a3)
            v1.directives = mergeDirectives(a1.directives, a2.directives, a3)

            return v1
        end)

        if not success then
            error(Error.new(("Unable to merge GraphQL input type \"%s\": %s"):format(tostring(a1.name.value), (tostring(err.message)))))
        end

        return err
    end

    if a3 and Boolean.toJSBoolean(a3.convertExtensions) then
        return (Object.assign(
            {},
            a1,
            {kind = Kind.INPUT_OBJECT_TYPE_DEFINITION}
        ))
    end

    return a1
end

return v1