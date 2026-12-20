-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities
-- Decompile time: 3.28 ms

local v1 = {}
local Parent_2 = script.Parent
local Parent = Parent_2.Parent
local invariant_3 = (require(Parent_2.jsutils.invariant)).invariant
local DEV = require(script.globals).DEV

invariant_3(typeof(DEV) == "boolean", (tostring(DEV)))

v1.DEV = DEV
local Object = require(Parent.LuauPolyfill).Object
v1.NULL = require(script.globals).NULL
local directives = require(script.graphql.directives)
v1.shouldInclude = directives.shouldInclude
v1.hasDirectives = directives.hasDirectives
v1.hasClientExports = directives.hasClientExports
v1.getDirectiveNames = directives.getDirectiveNames
v1.getInclusionDirectives = directives.getInclusionDirectives
local fragments = require(script.graphql.fragments)
v1.createFragmentMap = fragments.createFragmentMap
v1.getFragmentQueryDocument = fragments.getFragmentQueryDocument
v1.getFragmentFromSelection = fragments.getFragmentFromSelection
local getFromAST = require(script.graphql.getFromAST)
v1.checkDocument = getFromAST.checkDocument
v1.getOperationDefinition = getFromAST.getOperationDefinition
v1.getOperationName = getFromAST.getOperationName
v1.getFragmentDefinitions = getFromAST.getFragmentDefinitions
v1.getQueryDefinition = getFromAST.getQueryDefinition
v1.getFragmentDefinition = getFromAST.getFragmentDefinition
v1.getMainDefinition = getFromAST.getMainDefinition
v1.getDefaultValues = getFromAST.getDefaultValues
local storeUtils = require(script.graphql.storeUtils)
v1.makeReference = storeUtils.makeReference
v1.isDocumentNode = storeUtils.isDocumentNode
v1.isReference = storeUtils.isReference
v1.isField = storeUtils.isField
v1.isInlineFragment = storeUtils.isInlineFragment
v1.valueToObjectRepresentation = storeUtils.valueToObjectRepresentation
v1.storeKeyNameFromField = storeUtils.storeKeyNameFromField
v1.argumentsObjectFromField = storeUtils.argumentsObjectFromField
v1.resultKeyNameFromField = storeUtils.resultKeyNameFromField
v1.getStoreKeyName = storeUtils.getStoreKeyName
v1.getTypenameFromResult = storeUtils.getTypenameFromResult
local transform = require(script.graphql.transform)
v1.addTypenameToDocument = transform.addTypenameToDocument
v1.buildQueryFromSelectionSet = transform.buildQueryFromSelectionSet
v1.removeDirectivesFromDocument = transform.removeDirectivesFromDocument
v1.removeConnectionDirectiveFromDocument = transform.removeConnectionDirectiveFromDocument
v1.removeArgumentsFromDocument = transform.removeArgumentsFromDocument
v1.removeFragmentSpreadFromDocument = transform.removeFragmentSpreadFromDocument
v1.removeClientSetsFromDocument = transform.removeClientSetsFromDocument
local pagination = require(script.policies.pagination)
v1.concatPagination = pagination.concatPagination
v1.offsetLimitPagination = pagination.offsetLimitPagination
v1.relayStylePagination = pagination.relayStylePagination
v1.Observable = require(script.observables.Observable).Observable

Object.assign(v1, require(script.common.mergeDeep))
Object.assign(v1, require(script.common.cloneDeep))
Object.assign(v1, require(script.common.maybeDeepFreeze))
Object.assign(v1, require(script.common.stringifyForDisplay))
Object.assign(v1, require(script.observables.iteration))
Object.assign(v1, require(script.observables.asyncMap))
Object.assign(v1, (require(script.observables.Concast)))
Object.assign(v1, require(script.observables.subclassing))
Object.assign(v1, require(script.common.arrays))
Object.assign(v1, require(script.common.objects))
Object.assign(v1, require(script.common.errorHandling))
Object.assign(v1, require(script.common.canUse))
Object.assign(v1, require(script.common.compact))
Object.assign(v1, require(script.common.makeUniqueId))

return v1