-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.error
-- Decompile time: 0.60 ms

local GraphQLError = require(script.GraphQLError)
local formatError = require(script.formatError)

return {
    GraphQLError = GraphQLError.GraphQLError,
    printError = GraphQLError.printError,
    syntaxError = require(script.syntaxError).syntaxError,
    locatedError = require(script.locatedError).locatedError,
    formatError = formatError.formatError,
}