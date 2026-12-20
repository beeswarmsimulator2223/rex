-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.LoneAnonymousOperationRule
-- Decompile time: 2.05 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Array = (require(Parent.LuauPolyfill)).Array
local GraphQLError = require(Parent_2.error.GraphQLError).GraphQLError
local language = Parent_2.language
local Kind = (require(language.kinds)).Kind

return {
    LoneAnonymousOperationRule = function(a1) -- Line: 26; upvalues: Array (val), Kind (val), GraphQLError (val)
        local u1 = 0
        return {
            Document = function(a1, a2) -- Line: 29; upvalues: u1 (ref), Array (upval), Kind (upval)
                u1 = #Array.filter(
                    a2.definitions,
                    function(a1) -- Line: 30; upvalues: Kind (upval)
                        return a1.kind == Kind.OPERATION_DEFINITION
                    end
                )
            end,
            OperationDefinition = function(a1_2, a2) -- Line: 34; upvalues: u1 (ref), a1 (val), GraphQLError (upval)
                if not a2.name and u1 > 1 then
                    a1:reportError((GraphQLError.new("This anonymous operation must be the only defined operation.", a2)))
                end
            end,
        }
    end,
}