-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.error.syntaxError
-- Decompile time: 0.50 ms

local Parent = script.Parent
local GraphQLError = require(Parent.GraphQLError).GraphQLError

return {
    syntaxError = function(a1, a2, a3) -- Line: 16; upvalues: GraphQLError (val); types: a2: number, a3: string
        return GraphQLError.new(
            "Syntax Error: " .. a3,
            nil,
            a1,
            {a2}
        )
    end,
}