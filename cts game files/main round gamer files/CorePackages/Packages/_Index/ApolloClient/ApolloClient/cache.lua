-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.cache
-- Decompile time: 1.93 ms

local v1 = {}
local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Object = require(Parent.LuauPolyfill).Object
local invariant_3 = (require(Parent_2.jsutils.invariant)).invariant
local DEV = require(script.Parent.utilities).DEV

invariant_3(typeof(DEV) == "boolean", DEV)

v1.ApolloCache = require(script.core.cache).ApolloCache
require(script.core.types.Cache)
require(script.core.types.DataProxy)

v1.MissingFieldError = require(script.core.types.common).MissingFieldError
local storeUtils = require(script.Parent.utilities.graphql.storeUtils)
v1.isReference = storeUtils.isReference
v1.makeReference = storeUtils.makeReference
v1.EntityStore = require(script.inmemory.entityStore).EntityStore
v1.fieldNameFromStoreName = require(script.inmemory.helpers).fieldNameFromStoreName
v1.InMemoryCache = require(script.inmemory.inMemoryCache).InMemoryCache
local reactiveVars = require(script.inmemory.reactiveVars)
v1.makeVar = reactiveVars.makeVar
v1.cacheSlot = reactiveVars.cacheSlot
local policies = require(script.inmemory.policies)
v1.defaultDataIdFromObject = policies.defaultDataIdFromObject
v1.Policies = policies.Policies
v1.None = policies.None
v1.canonicalStringify = require(script.inmemory["object-canon"]).canonicalStringify

Object.assign(v1, (require(script.inmemory.types)))

return v1