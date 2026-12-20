-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.core
-- Decompile time: 2.42 ms

local v1 = {}
local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local Object = require(Parent.LuauPolyfill).Object
local DEV = (require(Parent_2.utilities)).DEV
local ApolloClient = require(script.ApolloClient)
v1.ApolloClient = ApolloClient.ApolloClient
v1.mergeOptions = ApolloClient.mergeOptions
local ObservableQuery = require(script.ObservableQuery)
v1.applyNextFetchPolicy = ObservableQuery.applyNextFetchPolicy
v1.ObservableQuery = ObservableQuery.ObservableQuery

require(script.watchQueryOptions)

v1.NetworkStatus = require(script.networkStatus).NetworkStatus
Object.assign(v1, (require(script.types)))
require(script.LocalState)

local errors = require(script.Parent.errors)
v1.isApolloError = errors.isApolloError
v1.ApolloError = errors.ApolloError
local cache = require(script.Parent.cache)
v1.ApolloCache = cache.ApolloCache
v1.defaultDataIdFromObject = cache.defaultDataIdFromObject
v1.InMemoryCache = cache.InMemoryCache
v1.MissingFieldError = cache.MissingFieldError
v1.makeVar = cache.makeVar
v1.None = cache.None

Object.assign(v1, (require(script.Parent.cache.inmemory.types)))
Object.assign(v1, (require(script.Parent.link.core)))
Object.assign(v1, (require(script.Parent.link.http)))

local utils = require(script.Parent.link.utils)
v1.fromError = utils.fromError
v1.toPromise = utils.toPromise
v1.fromPromise = utils.fromPromise
v1.throwServerError = utils.throwServerError
local utilities_3 = require(script.Parent.utilities)
v1.Observable = utilities_3.Observable
v1.isReference = utilities_3.isReference
v1.makeReference = utilities_3.makeReference
v1.NULL = utilities_3.NULL
local setVerbosity = require(Parent_2.jsutils.invariant).setVerbosity
v1.setLogVerbosity = setVerbosity

setVerbosity(if not DEV then "silent" else "log")

local GraphQLTag = require(Parent.GraphQLTag)
v1.gql = GraphQLTag.default
v1.resetCaches = GraphQLTag.resetCaches
v1.disableFragmentWarnings = GraphQLTag.disableFragmentWarnings
v1.enableExperimentalFragmentVariables = GraphQLTag.enableExperimentalFragmentVariables
v1.disableExperimentalFragmentVariables = GraphQLTag.disableExperimentalFragmentVariables

return v1