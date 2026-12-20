-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.introspectionFromSchema
-- Decompile time: 1.70 ms

local Parent = script.Parent.Parent
local Object = require(Parent.Parent.LuauPolyfill).Object
local invariant = require(Parent.jsutils.invariant).invariant

require(Parent.type.schema)

local parse = require(Parent.language.parser).parse
local executeSync = require(Parent.execution.execute).executeSync
local getIntrospectionQuery = (require(script.Parent.getIntrospectionQuery)).getIntrospectionQuery

return {
    introspectionFromSchema = function(a1, a2)
        -- Line: 37
        -- upvalues: Object (val), parse (val), getIntrospectionQuery (val), executeSync (val), invariant (val)
        local v1 = executeSync({
            schema = a1,
            document = parse(
                getIntrospectionQuery(
                    (Object.assign(
                        {
                            specifiedByUrl = true,
                            directiveIsRepeatable = true,
                            schemaDescription = true,
                            inputValueDeprecation = true,
                        },
                        a2
                    ))
                )
            ),
        })
        invariant(not v1.errors and v1.data)

        return v1.data
    end,
}