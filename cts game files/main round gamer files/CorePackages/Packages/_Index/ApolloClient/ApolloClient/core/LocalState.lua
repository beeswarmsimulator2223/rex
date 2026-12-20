-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.core.LocalState
-- Decompile time: 17.75 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local Boolean = LuauPolyfill.Boolean
local String = LuauPolyfill.String
local Promise = require(Parent.Promise)
local NULL = require(Parent_2.utilities.globals.null).NULL
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local visit = GraphQL.visit
local BREAK = GraphQL.BREAK
local invariant = require(Parent_2.jsutils.invariant).invariant

require(script.Parent.Parent.cache)

local utilities = require(script.Parent.Parent.utilities)
local argumentsObjectFromField = utilities.argumentsObjectFromField
local buildQueryFromSelectionSet = utilities.buildQueryFromSelectionSet
local createFragmentMap = utilities.createFragmentMap
local getFragmentDefinitions = utilities.getFragmentDefinitions
local getMainDefinition = utilities.getMainDefinition
local hasDirectives = utilities.hasDirectives
local isField = utilities.isField
local isInlineFragment = utilities.isInlineFragment
local mergeDeep = utilities.mergeDeep
local mergeDeepArray = utilities.mergeDeepArray
local removeClientSetsFromDocument = utilities.removeClientSetsFromDocument
local resultKeyNameFromField = utilities.resultKeyNameFromField
local shouldInclude = utilities.shouldInclude

require(script.Parent.ApolloClient_types)
require(script.Parent.types)
require(script.Parent.Parent.link.core)

local cacheSlot = (require(script.Parent.Parent.cache)).cacheSlot
local u80 = {}
u80.__index = u80

function u80.new(a1) -- Line: 185; upvalues: u80 (val); types: a1: table
    local v1 = setmetatable(
        {},
        u80
    )
    local cache = a1.cache
    local client = a1.client
    local resolvers = a1.resolvers
    local fragmentMatcher = a1.fragmentMatcher
    v1.cache = cache

    if client ~= nil then
        v1.client = client
    end

    if resolvers ~= nil then
        v1:addResolvers(resolvers)
    end

    if fragmentMatcher ~= nil then
        v1:setFragmentMatcher(fragmentMatcher)
    end

    return v1
end

function u80:addResolvers(a2) -- Line: 206; upvalues: Boolean (val), Array (val), mergeDeep (val)
    self.resolvers = Boolean.toJSBoolean(self.resolvers) and self.resolvers or {}

    if Array.isArray(a2) then
        Array.forEach(
            a2,
            function(a1) -- Line: 209; upvalues: self (val), mergeDeep (upval)
                self.resolvers = mergeDeep(self.resolvers, a1)
            end
        )
        return
    end

    self.resolvers = mergeDeep(self.resolvers, a2)
end

function u80.setResolvers(a1, a2) -- Line: 217
    a1.resolvers = {}
    a1:addResolvers(a2)
end

function u80.getResolvers(a1) -- Line: 222; upvalues: Boolean (val)
    return Boolean.toJSBoolean(a1.resolvers) and a1.resolvers or {}
end

function u80.runResolvers(a1, a2)
    -- Line: 230
    -- upvalues: Boolean (val), Object (val), Promise (val)
    -- types: a1: table, a2: table
    local document = a2.document
    local remoteResult = a2.remoteResult
    local context = a2.context
    local variables = a2.variables
    local onlyRunForcedResolvers = a2.onlyRunForcedResolvers

    if a2.onlyRunForcedResolvers == nil then
        onlyRunForcedResolvers = false
    end

    if Boolean.toJSBoolean(document) then
        return (a1:resolveDocument(document, remoteResult.data, context, variables, a1.fragmentMatcher, onlyRunForcedResolvers)):andThen(function(a1)
            -- Line: 251
            -- upvalues: Object (upval), remoteResult (val)
            return Object.assign(
                {},
                remoteResult,
                {data = a1.result}
            )
        end)
    end

    return Promise.resolve(remoteResult)
end

function u80:setFragmentMatcher(a2) -- Line: 259; types: self: table, a2: function
    self.fragmentMatcher = a2
end

function u80.getFragmentMatcher(a1) -- Line: 263
    return a1.fragmentMatcher
end

function u80.clientQuery(a1, a2) -- Line: 269; upvalues: hasDirectives (val), Boolean (val), NULL (val)
    if hasDirectives(
            {"client"},
            a2
        )
        and Boolean.toJSBoolean(a1.resolvers) then
        return a2
    end

    return NULL
end

function u80.serverQuery(a1, a2) -- Line: 279; upvalues: removeClientSetsFromDocument (val)
    return removeClientSetsFromDocument(a2)
end

function u80:prepareContext(a2) -- Line: 283; upvalues: Object (val); types: self: table, a2: table?
    local cache = self.cache
    return Object.assign(
        {},
        a2,
        {
            cache = cache,
            getCacheKey = function(a1, a2) -- Line: 291; upvalues: cache (val)
                return cache:identify(a2)
            end,
        }
    )
end

function u80.addExportedVariables(a1, a2, a3, a4) -- Line: 300; upvalues: Boolean (val), Object (val), Promise (val)
    if a3 == nil then
        a3 = {}
    end

    local v1 = if a4 ~= nil then a4 else {}

    if not Boolean.toJSBoolean(a2) then
        return (Promise.resolve(
            (Object.assign(
                {},
                a3
            ))
        ))
    end

    local v2 = a1:buildRootValueFromCache(a2, a3)
    local v3 = Boolean.toJSBoolean(v2) and v2 or {}
    local v4 = a3

    return ((a1:resolveDocument(a2, v3, a1:prepareContext(v1), v4)):andThen(function(a1)
        -- Line: 319
        -- upvalues: Object (upval), a3 (ref)
        return Object.assign(
            {},
            a3,
            a1.exportedVariables
        )
    end))
end

function u80.shouldForceResolvers(a1, a2) -- Line: 327; upvalues: visit (val), Boolean (val), Array (val), BREAK (val)
    local u2 = false
    visit(
        a2,
        {
            Directive = {
                enter = function(a1, a2) -- Line: 331; upvalues: Boolean (upval), u2 (ref), Array (upval), BREAK (upval)
                    if a2.name.value == "client" and Boolean.toJSBoolean(a2.arguments) then
                        u2 = Array.some(
                            a2.arguments,
                            function(a1) -- Line: 333
                                local v1 = false

                                if a1.name.value == "always" then
                                    v1 = false

                                    if a1.value.kind == "BooleanValue" then
                                        v1 = a1.value.value == true
                                    end
                                end

                                return v1
                            end
                        )

                        if u2 then
                            return BREAK
                        end
                    end

                    return nil
                end,
            },
        }
    )

    return u2
end

function u80:buildRootValueFromCache(a2, a3)
    -- Line: 350
    -- upvalues: buildQueryFromSelectionSet (val)
    -- types: self: table, a3: table?
    return self.cache:diff({
        returnPartialData = true,
        optimistic = false,
        query = buildQueryFromSelectionSet(a2),
        variables = a3,
    }).result
end

function u80:resolveDocument(a2, a3, a4, a5, a6, a7)
    -- Line: 359
    -- upvalues: getMainDefinition (val), getFragmentDefinitions (val), createFragmentMap (val), Boolean (val)
    -- upvalues: String (val), Object (val)
    -- types: self: table, a5: table?, a6: function?, a7: boolean?
    if a4 == nil then
        a4 = {}
    end

    local v1 = if a5 ~= nil then a5 else {}
    local v2 = if a6 ~= nil then
        a6
    else
        function() -- Line: 377
            return true
        end
    local v3 = if a7 ~= nil then a7 else false
    local v4 = getMainDefinition(a2)
    local v5 = createFragmentMap((getFragmentDefinitions(a2)))
    local operation = v4.operation
    local v6 = if not Boolean.toJSBoolean(operation) then
        "Query"
    else
        (string.upper((string.sub(operation, 1, 1)))) .. String.slice(operation, 2)
    local cache = self.cache
    local client = self.client
    local u57 = {fragmentMap = v5}
    u57.context = Object.assign(
        {},
        a4,
        {cache = cache, client = client}
    )
    u57.variables = v1
    u57.fragmentMatcher = v2
    u57.defaultOperationType = v6
    u57.exportedVariables = {}
    u57.onlyRunForcedResolvers = v3

    return (self:resolveSelectionSet(v4.selectionSet, a3, u57)):andThen(function(a1) -- Line: 413; upvalues: u57 (val)
        return {result = a1, exportedVariables = u57.exportedVariables}
    end)
end

function u80.resolveSelectionSet(a1, a2, a3, a4)
    -- Line: 418
    -- upvalues: Boolean (val), shouldInclude (val), Promise (val), isField (val), resultKeyNameFromField (val)
    -- upvalues: isInlineFragment (val), invariant (val), Array (val), mergeDeepArray (val)
    -- types: a1: table, a4: table
    local fragmentMap = a4.fragmentMap
    local context = a4.context
    local variables = a4.variables
    local u7 = {a3}

    return (Promise.all(
        (Array.map(
            a2.selections,
            function(a1_2)
                -- Line: 426
                -- upvalues: Boolean (upval), shouldInclude (upval), variables (val), Promise (upval), isField (upval)
                -- upvalues: a1 (val), a3 (val), a4 (val), u7 (val), resultKeyNameFromField (upval)
                -- upvalues: isInlineFragment (upval), fragmentMap (val), invariant (upval), context (val)
                local v1

                if not Boolean.toJSBoolean(shouldInclude(a1_2, variables)) then
                    return Promise.resolve(nil)
                end

                if isField(a1_2) then
                    return (a1:resolveField(a1_2, a3, a4)):andThen(function(a1)
                        -- Line: 433
                        -- upvalues: u7 (upval), resultKeyNameFromField (upval), a1_2 (val)
                        if typeof(a1) ~= "nil" then
                            table.insert(
                                u7,
                                {[resultKeyNameFromField(a1_2)] = a1}
                            )
                        end
                    end)
                end

                if not isInlineFragment(a1_2) then
                    v1 = fragmentMap[a1_2.name.value]
                    invariant(v1, ("No fragment named %s"):format(a1_2.name.value))
                else
                    v1 = a1_2
                end

                if v1 and v1.typeCondition ~= nil then
                    local value_2 = v1.typeCondition.name.value

                    if Boolean.toJSBoolean(a4:fragmentMatcher(a3, value_2, context)) then
                        return (a1:resolveSelectionSet(v1.selectionSet, a3, a4)):andThen(function(a1)
                            -- Line: 454
                            -- upvalues: u7 (upval)
                            table.insert(u7, a1)
                        end)
                    end
                end

                return Promise.resolve(nil)
            end
        ))
    )):andThen(function() -- Line: 462; upvalues: mergeDeepArray (upval), u7 (val)
        return mergeDeepArray(u7)
    end)
end

function u80:resolveField(a2, a3, a4)
    -- Line: 467
    -- upvalues: resultKeyNameFromField (val), Boolean (val), Promise (val), cacheSlot (val)
    -- upvalues: argumentsObjectFromField (val), Array (val), NULL (val)
    -- types: self: table, a4: table
    local u22
    local variables = a4.variables
    local value = a2.name.value
    local v1 = resultKeyNameFromField(a2)
    local v2 = value ~= v1

    if not Boolean.toJSBoolean(a3[v1]) then
        u22 = a3[value]
    else
        u22 = a3[v1]

        if not u22 then
            u22 = a3[value]
        end
    end

    local v3 = Promise.resolve(u22)

    if not a4.onlyRunForcedResolvers or self:shouldForceResolvers(a2) then
        local __typename = Boolean.toJSBoolean(a3.__typename) and a3.__typename
            or a4.defaultOperationType
        local resolvers_2 = if not Boolean.toJSBoolean(self.resolvers) then
            self.resolvers
        else
            self.resolvers[tostring(__typename)]

        if Boolean.toJSBoolean(resolvers_2) then
            local v4 = resolvers_2[if not v2 then v1 else value]

            if Boolean.toJSBoolean(v4) then
                local resolve = Promise.resolve
                local cache = self.cache
                local v5 = {}
                local v6 = argumentsObjectFromField(a2, variables)
                local context = a4.context
                local v7 = {field = a2, fragmentMap = a4.fragmentMap}
                v5[1] = a3
                v5[2] = v6
                v5[3] = context
                v5[4] = v7
                v3 = resolve(cacheSlot:withValue(cache, v4, v5))
            end
        end
    end

    return v3:andThen(function(a1)
        -- Line: 512
        -- upvalues: u22 (val), a2 (val), Array (upval), Boolean (upval), a4 (val), NULL (upval), self (val)
        if a1 == nil then
            a1 = u22
        end

        if a2.directives ~= nil then
            Array.forEach(
                a2.directives,
                function(a1_2) -- Line: 519; upvalues: Boolean (upval), Array (upval), a4 (upval), a1 (ref)
                    if a1_2.name.value == "export" and Boolean.toJSBoolean(a1_2.arguments) then
                        Array.forEach(
                            a1_2.arguments,
                            function(a1_2) -- Line: 521; upvalues: a4 (upval), a1 (upval)
                                if a1_2.name.value == "as"
                                    and a1_2.value.kind == "StringValue" then
                                    a4.exportedVariables[a1_2.value.value] = a1
                                end
                            end
                        )
                    end
                end
            )
        end

        if not Boolean.toJSBoolean(a2.selectionSet) then
            return a1
        end

        if a1 ~= nil and a1 ~= NULL then
            if Array.isArray(a1) then
                return (self:resolveSubSelectedArray(a2, a1, a4))
            end

            if not Boolean.toJSBoolean(a2.selectionSet) then
                return nil
            end

            local v1 = a1

            return (self:resolveSelectionSet(a2.selectionSet, v1, a4))
        end

        return a1
    end)
end

function u80.resolveSubSelectedArray(a1, a2, a3, a4)
    -- Line: 554
    -- upvalues: Promise (val), Array (val), NULL (val), Boolean (val)
    -- types: a1: table, a4: table
    return Promise.all(
        Array.map(
            a3,
            function(a1_2)
                -- Line: 555
                -- upvalues: NULL (upval), Array (upval), a1 (val), a2 (val), a4 (val), Boolean (upval)
                if a1_2 == NULL then
                    return NULL
                end

                if Array.isArray(a1_2) then
                    return a1:resolveSubSelectedArray(a2, a1_2, a4)
                end

                if Boolean.toJSBoolean(a2.selectionSet) then
                    return a1:resolveSelectionSet(a2.selectionSet, a1_2, a4)
                end

                return nil
            end
        )
    )
end

v1.LocalState = u80

return v1