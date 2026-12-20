-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.subscription.subscribe
-- Decompile time: 0.82 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent

require(Parent.LuauPolyfill)
require(Parent_2.language.ast)
require(Parent_2.execution.execute)
require(Parent_2.type.schema)
require(Parent_2.type.definition)

return {
    subscribe = function(a1) -- Line: 35; types: a1: table
        error("graphql-lua does not currently implement subscriptions")
    end,
    createSourceEventStream = function(a1, a2, a3, a4, a5, a6, a7) -- Line: 39; types: a5: table?, a6: string?
        error("graphql-lua does not currently implement subscriptions")
    end,
}