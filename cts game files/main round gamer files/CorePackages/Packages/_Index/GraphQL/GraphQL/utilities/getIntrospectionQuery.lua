-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.getIntrospectionQuery
-- Decompile time: 2.04 ms

local Parent_3 = script.Parent.Parent.Parent
local Object = (require(Parent_3.LuauPolyfill)).Object

require(script.Parent.Parent.language.directiveLocation)

function getIntrospectionQuery(a1) -- Line: 39; upvalues: Object (val); types: a1: table?
    local u5 = Object.assign(
        {
            descriptions = true,
            specifiedByUrl = false,
            directiveIsRepeatable = false,
            schemaDescription = false,
            inputValueDeprecation = false,
        },
        a1
    )
    local v1 = if not u5.descriptions then "" else "description"
    local v2 = if not u5.specifiedByUrl then "" else "specifiedByUrl"
    local v3 = if not u5.directiveIsRepeatable then "" else "isRepeatable"
    local v4 = if not u5.schemaDescription then "" else v1

    local function inputDeprecation(a1) -- Line: 55; upvalues: u5 (val)
        if u5.inputValueDeprecation then
            return a1
        end

        return ""
    end

    return ("\n    query IntrospectionQuery {\n      __schema {\n        %s\n        queryType { name }\n        mutationType { name }\n        subscriptionType { name }\n        types {\n          ...FullType\n        }\n        directives {\n          name\n          %s\n          %s\n          locations\n          args%s {\n            ...InputValue\n          }\n        }\n      }\n    }\n\n    fragment FullType on __Type {\n      kind\n      name\n      %s\n      %s\n      fields(includeDeprecated: true) {\n        name\n        %s\n        args%s {\n          ...InputValue\n        }\n        type {\n          ...TypeRef\n        }\n        isDeprecated\n        deprecationReason\n      }\n      inputFields%s {\n        ...InputValue\n      }\n      interfaces {\n        ...TypeRef\n      }\n      enumValues(includeDeprecated: true) {\n        name\n        %s\n        isDeprecated\n        deprecationReason\n      }\n      possibleTypes {\n        ...TypeRef\n      }\n    }\n\n    fragment InputValue on __InputValue {\n      name\n      %s\n      type { ...TypeRef }\n      defaultValue\n      %s\n      %s\n    }\n\n    fragment TypeRef on __Type {\n      kind\n      name\n      ofType {\n        kind\n        name\n        ofType {\n          kind\n          name\n          ofType {\n            kind\n            name\n            ofType {\n              kind\n              name\n              ofType {\n                kind\n                name\n                ofType {\n                  kind\n                  name\n                  ofType {\n                    kind\n                    name\n                  }\n                }\n              }\n            }\n          }\n        }\n      }\n    }\n  "):format(v4, v1, v3, if not u5.inputValueDeprecation then "" else "(includeDeprecated: true)", v1, v2, v1, if not u5.inputValueDeprecation then "" else "(includeDeprecated: true)", if not u5.inputValueDeprecation then "" else "(includeDeprecated: true)", v1, v1, if not u5.inputValueDeprecation then "" else "isDeprecated", if not u5.inputValueDeprecation then "" else "deprecationReason")
end

return {getIntrospectionQuery = getIntrospectionQuery}