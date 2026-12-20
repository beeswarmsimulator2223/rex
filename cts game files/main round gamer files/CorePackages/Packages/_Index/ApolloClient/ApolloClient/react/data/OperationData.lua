-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.react.data.OperationData
-- Decompile time: 3.97 ms

local v1 = {}
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Boolean = require(Parent.LuauPolyfill).Boolean

require(Parent.GraphQL)

local equal = require(Parent_2.jsutils.equal)
local invariant = require(Parent_2.jsutils.invariant).invariant

require(script.Parent.Parent.Parent.core)

local parser_2 = require(script.Parent.Parent.parser)
local parser = parser_2.parser
local operationName = parser_2.operationName

require(script.Parent.Parent.types.types)

local u44 = {}
u44.__index = u44

function u44.new(a1, a2) -- Line: 39; upvalues: Boolean (val), u44 (val)
    local v1 = {options = Boolean.toJSBoolean(a1) and a1 or {}}
    v1.context = Boolean.toJSBoolean(a2) and a2 or {}

    return (setmetatable(v1, u44))
end

function u44.getOptions(a1) -- Line: 46
    return a1.options
end

function u44.setOptions(a1, a2, a3) -- Line: 50; upvalues: equal (val); types: a1: table, a3: boolean?
    if a3 == nil then
        a3 = false
    end

    if a3 and not equal(a1.options, a2) then
        a1.previousOptions = a1.options
    end

    a1.options = a2
end

function u44.unmount(a1) -- Line: 60
    a1.isMounted = false
end

function u44.refreshClient(a1) -- Line: 64; upvalues: Boolean (val), invariant (val)
    local client_2
    invariant(Boolean.toJSBoolean(Boolean.toJSBoolean(if not Boolean.toJSBoolean(a1.options) then a1.options else a1.options.client) and (if not Boolean.toJSBoolean(a1.options) then a1.options else a1.options.client) or (if not Boolean.toJSBoolean(a1.context) then a1.context else a1.context.client)), "Could not find \"client\" in the context or passed in as an option. Wrap the root component in an <ApolloProvider>, or pass an ApolloClient instance in via options.")

    local v1 = false

    if client_2 ~= a1.client then
        v1 = true
        a1.client = client_2

        a1:cleanup()
    end

    return {client = a1.client, isNew = v1}
end

function u44.verifyDocumentType(a1, a2, a3) -- Line: 99; upvalues: parser (val), operationName (val), invariant (val)
    local v1 = parser(a2)
    local v2 = operationName(a3)
    local v3 = operationName(v1.type)

    invariant(v1.type == a3, (("Running a %s requires a graphql "):format(v2)) .. ("%s, but a %s was used instead."):format(v2, v3))
end

v1.OperationData = u44

return v1