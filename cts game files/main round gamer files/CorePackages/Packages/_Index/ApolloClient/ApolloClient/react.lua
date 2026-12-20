-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.react
-- Decompile time: 1.23 ms

local v1 = {}
local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Object = require(Parent.LuauPolyfill).Object
local invariant_3 = (require(Parent_2.jsutils.invariant)).invariant
local DEV = require(Parent_2.utilities).DEV

invariant_3(typeof(DEV) == "boolean", (tostring(DEV)))

local context = require(script.context)
v1.ApolloProvider = context.ApolloProvider
v1.ApolloConsumer = context.ApolloConsumer
v1.getApolloContext = context.getApolloContext
v1.resetApolloContext = context.resetApolloContext

Object.assign(v1, (require(script.hooks)))

local parser = require(script.parser)
v1.DocumentType = parser.DocumentType
v1.operationName = parser.operationName
v1.parser = parser.parser

Object.assign(v1, (require(script.types.types)))

return v1