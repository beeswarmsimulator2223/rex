-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.execution
-- Decompile time: 0.65 ms

local execute = require(script.execute)
local values = require(script.values)

return {
    responsePathAsArray = require(script.Parent.jsutils.Path).pathToArray,
    execute = execute.execute,
    executeSync = execute.executeSync,
    defaultFieldResolver = execute.defaultFieldResolver,
    defaultTypeResolver = execute.defaultTypeResolver,
    getDirectiveValues = values.getDirectiveValues,
}