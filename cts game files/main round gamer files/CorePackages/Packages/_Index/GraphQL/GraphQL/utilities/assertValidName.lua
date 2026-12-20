-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.assertValidName
-- Decompile time: 2.28 ms

local Parent = script.Parent.Parent
local devAssert = require(Parent.jsutils.devAssert).devAssert
local GraphQLError = (require(Parent.error.GraphQLError)).GraphQLError
local isValidNameError = nil

function isValidNameError(a1) -- Line: 34; upvalues: devAssert (val), GraphQLError (val); types: a1: string
    devAssert(type(a1) == "string", "Expected name to be a string.")

    if 1 < (string.len(a1)) and a1:sub(1, 1) == "_" and a1:sub(2, 2) == "_" then
        return GraphQLError.new("Name \"" .. a1 .. "\" must not begin with \"__\", which is reserved by GraphQL introspection.")
    end

    local v1, v2 = string.find(a1, "[_%a][_%a%d]*")
    local v3 = false

    if v1 == 1 then
        v3 = string.len(a1) == v2
    end

    if not v3 then
        return GraphQLError.new("Names must match [_%a][_%a%d]* but \"" .. a1 .. "\" does not.")
    end

    return nil
end

return {
    assertValidName = function(a1) -- Line: 23; upvalues: isValidNameError (ref); types: a1: string
        local v1 = isValidNameError(a1)

        if v1 then
            error(v1)
        end

        return a1
    end,
    isValidNameError = isValidNameError,
}