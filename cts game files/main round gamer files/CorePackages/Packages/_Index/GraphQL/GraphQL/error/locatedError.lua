-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.error.locatedError
-- Decompile time: 2.41 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local LuauPolyfill = require(Parent_2.LuauPolyfill)
local Array = LuauPolyfill.Array
local Error = LuauPolyfill.Error
local instanceof = LuauPolyfill.instanceof
local inspect = require(Parent.jsutils.inspect).inspect

require(Parent.language.ast)

local GraphQLError = (require(Parent_3.GraphQLError)).GraphQLError

return {
    locatedError = function(a1, a2, a3)
        -- Line: 30
        -- upvalues: instanceof (val), Error (val), inspect (val), Array (val), GraphQLError (val)
        local v1 = if instanceof(a1, Error) then
            a1
        else
            if typeof(a1) ~= "table" or typeof(a1.message) ~= "string" then
                if typeof(a1) ~= "table" then
                    Error.new("Unexpected error value: " .. inspect(a1))
                else
                    if typeof(a1.error) ~= "string" then
                        Error.new("Unexpected error value: " .. inspect(a1))
                    else
                        Error.new("Unexpected error value: " .. inspect(a1.error))
            else
                if a1.stack ~= nil then
                    Error.new(a1.message)
                else
                    if typeof(a1) ~= "table" then
                        Error.new("Unexpected error value: " .. inspect(a1))
                    else
                        if typeof(a1.error) ~= "string" then
                            Error.new("Unexpected error value: " .. inspect(a1))
                        else
                            Error.new("Unexpected error value: " .. inspect(a1.error))

        if Array.isArray(v1.path) then
            return v1
        end

        return (GraphQLError.new(v1.message, v1.nodes or a2, v1.source, v1.positions, a3, v1))
    end,
}