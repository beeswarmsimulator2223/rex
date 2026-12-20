-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.graphql.transform
-- Decompile time: 24.02 ms

local isEmpty
local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object
local Boolean = LuauPolyfill.Boolean
local String = LuauPolyfill.String
local v1 = {}
local GraphQL = require(Parent.GraphQL)
local visit = GraphQL.visit
local REMOVE = GraphQL.REMOVE
local invariant = require(Parent_2.jsutils.invariant).invariant
local getFromAST = require(script.Parent.getFromAST)
local checkDocument = getFromAST.checkDocument
local getOperationDefinition = getFromAST.getOperationDefinition
local getFragmentDefinition = getFromAST.getFragmentDefinition
local getFragmentDefinitions = getFromAST.getFragmentDefinitions
local getMainDefinition = getFromAST.getMainDefinition
local filterInPlace = require(script.Parent.Parent.common.filterInPlace).filterInPlace
local storeUtils = require(script.Parent.storeUtils)
local isField = storeUtils.isField
local isInlineFragment = storeUtils.isInlineFragment

local function createFragmentMap(a1) -- Line: 58; upvalues: Array (val)
    local u1 = {}
    Array.forEach(
        a1,
        function(a1) -- Line: 60; upvalues: u1 (val)
            u1[a1.name.value] = a1
        end
    )

    return u1
end

local hasDirectivesInSelection = nil
local removeArgumentsFromDocument = nil
local removeFragmentSpreadFromDocument = nil
local getAllFragmentSpreadsFromSelectionSet = nil
local u53 = {kind = "Field", name = {kind = "Name", value = "__typename"}}

function isEmpty(a1, a2) -- Line: 90; upvalues: Array (val), isEmpty (val); types: a2: table
    return Array.every(
        a1.selectionSet.selections,
        function(a1) -- Line: 91; upvalues: isEmpty (upval), a2 (val)
            local v1 = false

            if a1.kind == "FragmentSpread" then
                v1 = isEmpty(a2[a1.name.value], a2)
            end

            return v1
        end,
        nil
    )
end

local function nullIfDocIsEmpty(a1)
    -- Line: 97
    -- upvalues: getOperationDefinition (val), getFragmentDefinition (val), getFragmentDefinitions (val), Array (val)
    -- upvalues: isEmpty (val)
    local v1 = getOperationDefinition(a1) or getFragmentDefinition(a1)
    local v2 = getFragmentDefinitions(a1)
    local u11 = {}

    Array.forEach(
        v2,
        function(a1) -- Line: 60; upvalues: u11 (val)
            u11[a1.name.value] = a1
        end
    )

    if Array.every(
        v1.selectionSet.selections,
        function(a1) -- Line: 91; upvalues: isEmpty (upval), u11 (val)
            local v1 = false

            if a1.kind == "FragmentSpread" then
                v1 = isEmpty(u11[a1.name.value], u11)
            end

            return v1
        end,
        nil
    ) then
        return nil
    end

    return a1
end

local function getDirectiveMatcher(a1) -- Line: 110; upvalues: Array (val), Boolean (val)
    return function(a1_2) -- Line: 111; upvalues: Array (upval), a1 (val), Boolean (upval)
        return Array.some(
            a1,
            function(a1) -- Line: 112; upvalues: Boolean (upval), a1_2 (val)
                local v1

                if not Boolean.toJSBoolean(a1.name) then
                    v1 = Boolean.toJSBoolean(a1.test) and a1:test(a1_2)
                else
                    v1 = true

                    if a1.name ~= a1_2.name.value then
                        v1 = Boolean.toJSBoolean(a1.test) and a1:test(a1_2)
                    end
                end

                return v1
            end
        )
    end
end

local function removeDirectivesFromDocument(a1, a2)
    -- Line: 119
    -- upvalues: visit (val), Boolean (val), Array (val), getAllFragmentSpreadsFromSelectionSet (ref), REMOVE (val)
    -- upvalues: getOperationDefinition (val), getFragmentDefinition (val), getFragmentDefinitions (val), isEmpty (val)
    -- upvalues: filterInPlace (val), removeArgumentsFromDocument (ref), removeFragmentSpreadFromDocument (ref)
    local u2 = {}
    local u3 = {}
    local u4 = {}
    local u5 = {}
    local v1 = visit(
        a2,
        {
            Variable = {
                enter = function(a1, a2, a3, a4) -- Line: 131; upvalues: u2 (val)
                    if a4.kind ~= "VariableDefinition" then
                        u2[a2.name.value] = true
                    end

                    return nil
                end,
            },
            Field = {
                enter = function(a1_2, a2)
                    -- Line: 144
                    -- upvalues: Boolean (upval), a1 (val), Array (upval), u3 (val)
                    -- upvalues: getAllFragmentSpreadsFromSelectionSet (upval), u5 (val), REMOVE (upval)
                    if Boolean.toJSBoolean(a1)
                        and Boolean.toJSBoolean(a2.directives)
                        and Array.some(
                            a1,
                            function(a1) -- Line: 148
                                return a1.remove
                            end
                        )
                        and a2.directives then
                        local some = Array.some
                        local directives = a2.directives
                        local u19 = a1

                        if some(
                            directives,
                            function(a1) -- Line: 111; upvalues: Array (upval), u19 (val), Boolean (upval)
                                return Array.some(
                                    u19,
                                    function(a1_2) -- Line: 112; upvalues: Boolean (upval), a1 (val)
                                        local v1

                                        if not Boolean.toJSBoolean(a1_2.name) then
                                            v1 = Boolean.toJSBoolean(a1_2.test)

                                            if v1 then
                                                v1 = a1_2:test(a1)
                                            end
                                        else
                                            v1 = true

                                            if a1_2.name ~= a1.name.value then
                                                v1 = Boolean.toJSBoolean(a1_2.test)

                                                if v1 then
                                                    v1 = a1_2:test(a1)
                                                end
                                            end
                                        end

                                        return v1
                                    end
                                )
                            end
                        ) then
                            if a2.arguments then
                                Array.forEach(
                                    a2.arguments,
                                    function(a1) -- Line: 160; upvalues: u3 (upval)
                                        if a1.value.kind == "Variable" then
                                            table.insert(
                                                u3,
                                                {name = a1.value.name.value}
                                            )
                                        end
                                    end
                                )
                            end

                            if a2.selectionSet then
                                Array.forEach(
                                    getAllFragmentSpreadsFromSelectionSet(a2.selectionSet),
                                    function(a1) -- Line: 175; upvalues: u5 (upval)
                                        table.insert(
                                            u5,
                                            {name = a1.name.value}
                                        )
                                    end
                                )
                            end

                            return REMOVE
                        end
                    end

                    return nil
                end,
            },
            FragmentSpread = {
                enter = function(a1, a2) -- Line: 190; upvalues: u4 (val)
                    u4[a2.name.value] = true
                end,
            },
            Directive = {
                enter = function(a1_2, a2) -- Line: 197; upvalues: Boolean (upval), a1 (val), Array (upval), REMOVE (upval)
                    local toJSBoolean = Boolean.toJSBoolean
                    local u4 = a1

                    if toJSBoolean(
                        (function(a1) -- Line: 111; upvalues: Array (upval), u4 (val), Boolean (upval)
                            return Array.some(
                                u4,
                                function(a1_2) -- Line: 112; upvalues: Boolean (upval), a1 (val)
                                    local v1

                                    if not Boolean.toJSBoolean(a1_2.name) then
                                        v1 = Boolean.toJSBoolean(a1_2.test)

                                        if v1 then
                                            v1 = a1_2:test(a1)
                                        end
                                    else
                                        v1 = true

                                        if a1_2.name ~= a1.name.value then
                                            v1 = Boolean.toJSBoolean(a1_2.test)

                                            if v1 then
                                                v1 = a1_2:test(a1)
                                            end
                                        end
                                    end

                                    return v1
                                end
                            )
                        end)(a2)
                    ) then
                        return REMOVE
                    end

                    return nil
                end,
            },
        }
    )
    local v2 = getOperationDefinition(v1) or getFragmentDefinition(v1)
    local v3 = getFragmentDefinitions(v1)
    local u28 = {}

    Array.forEach(
        v3,
        function(a1) -- Line: 60; upvalues: u28 (val)
            u28[a1.name.value] = a1
        end
    )

    local v4 = if not Array.every(
        v2.selectionSet.selections,
        function(a1) -- Line: 91; upvalues: isEmpty (upval), u28 (val)
            local v1 = false

            if a1.kind == "FragmentSpread" then
                v1 = isEmpty(u28[a1.name.value], u28)
            end

            return v1
        end,
        nil
    ) then
        v1
    else
        nil

    if Boolean.toJSBoolean(v4)
        and Boolean.toJSBoolean(
            #filterInPlace(
                u3,
                function(a1) -- Line: 213; upvalues: Boolean (upval), u2 (val)
                    local v1 = not not Boolean.toJSBoolean(a1.name)

                    if v1 then
                        v1 = not u2[a1.name]
                    end

                    return v1
                end
            )
        ) then
        v4 = removeArgumentsFromDocument(u3, v4)
    end

    if Boolean.toJSBoolean(v4)
        and Boolean.toJSBoolean(
            #filterInPlace(
                u5,
                function(a1) -- Line: 225; upvalues: Boolean (upval), u4 (val)
                    local v1 = not not Boolean.toJSBoolean(a1.name)

                    if v1 then
                        v1 = not u4[a1.name]
                    end

                    return v1
                end
            )
        ) then
        v4 = removeFragmentSpreadFromDocument(u5, v4)
    end

    return v4
end

v1.removeDirectivesFromDocument = removeDirectivesFromDocument
local assign = Object.assign
local v2 = {
    __call = function(a1, a2)
        -- Line: 238
        -- upvalues: visit (val), checkDocument (val), Boolean (val), Array (val), isField (val), String (val)
        -- upvalues: Object (val), u53 (val)
        return visit(
            checkDocument(a2),
            {
                SelectionSet = {
                    enter = function(a1, a2, a3, a4)
                        -- Line: 241
                        -- upvalues: Boolean (upval), Array (upval), isField (upval), String (upval), Object (upval)
                        -- upvalues: u53 (upval)
                        if Boolean.toJSBoolean(a4) and a4.kind == "OperationDefinition" then
                            return
                        end

                        local selections = a2.selections

                        if not Boolean.toJSBoolean(selections)
                            or Array.some(
                                selections,
                                function(a1) -- Line: 258; upvalues: isField (upval), String (upval)
                                    local v1 = isField(a1)

                                    if v1 then
                                        v1 = true

                                        if a1.name.value ~= "__typename" then
                                            if String.lastIndexOf(a1.name.value, "__", 1) == 1 then
                                                v1 = true
                                            else
                                                v1 = false
                                            end
                                        end
                                    end

                                    return v1
                                end
                            ) then
                            return
                        end

                        if isField(a4)
                            and Boolean.toJSBoolean(a4.directives)
                            and Boolean.toJSBoolean(
                                Array.some(
                                    a4.directives,
                                    function(a1) -- Line: 275
                                        local v1

                                        if a1.name.value == "export" then
                                            v1 = true
                                        else
                                            v1 = false
                                        end

                                        return v1
                                    end
                                )
                            ) then
                            return
                        end

                        return Object.assign(
                            {},
                            a2,
                            {
                                selections = Array.concat(
                                    {},
                                    selections,
                                    {u53}
                                ),
                            }
                        )
                    end,
                },
            }
        )
    end,
}
v1.addTypenameToDocument = assign(
    setmetatable(
        {},
        v2
    ),
    {
        added = function(a1, a2) -- Line: 294; upvalues: u53 (val)
            return a2 == u53
        end,
    }
)
local u68 = {}

function u68.test(a1, a2) -- Line: 302; upvalues: Boolean (val), Array (val), invariant (val); types: a1: table
    local v1

    if a2.name.value == "connection" then
        if not Boolean.toJSBoolean(a2.arguments)
            or Array.some(
                a2.arguments,
                function(a1) -- Line: 307
                    local v1

                    if a1.name.value == "key" then
                        v1 = true
                    else
                        v1 = false
                    end

                    return v1
                end
            ) then
            invariant.warn("Removing an @connection directive even though it does not have a key. You may want to use the key parameter to specify a store key.")
        end
    end

    return v1
end

function v1.removeConnectionDirectiveFromDocument(a1)
    -- Line: 322
    -- upvalues: removeDirectivesFromDocument (val), u68 (val), checkDocument (val)
    return (removeDirectivesFromDocument(
        {u68},
        checkDocument(a1)
    ))
end

local function hasDirectivesInSelectionSet(a1, a2, a3)
    -- Line: 327
    -- upvalues: Array (val), hasDirectivesInSelection (ref)
    -- types: a3: boolean?
    if a3 == nil then
        a3 = true
    end

    return a2
        and a2.selections
            and Array.some(
                a2.selections,
                function(a1_2) -- Line: 338; upvalues: hasDirectivesInSelection (upval), a1 (val), a3 (ref)
                    return hasDirectivesInSelection(a1, a1_2, a3)
                end
            )
        or false
end

function hasDirectivesInSelection(a1, a2, a3)
    -- Line: 346
    -- upvalues: isField (val), Array (val), Boolean (val), hasDirectivesInSelection (ref)
    -- types: a3: boolean?
    if a3 == nil then
        a3 = true
    end

    if not isField(a2) then
        return true
    end

    if not a2.directives then
        return false
    end

    local v1 = Array.some(
        a2.directives,
        function(a1_2) -- Line: 111; upvalues: Array (upval), a1 (val), Boolean (upval)
            return Array.some(
                a1,
                function(a1) -- Line: 112; upvalues: Boolean (upval), a1_2 (val)
                    local v1

                    if not Boolean.toJSBoolean(a1.name) then
                        v1 = Boolean.toJSBoolean(a1.test) and a1:test(a1_2)
                    else
                        v1 = true

                        if a1.name ~= a1_2.name.value then
                            v1 = Boolean.toJSBoolean(a1.test) and a1:test(a1_2)
                        end
                    end

                    return v1
                end
            )
        end
    )

    if not v1 then
        if not a3 then
            v1 = false
        else
            local selectionSet = a2.selectionSet
            local u20 = a3

            if u20 == nil then
                u20 = true
            end

            v1 = selectionSet
                and selectionSet.selections
                    and Array.some(
                        selectionSet.selections,
                        function(a1_2) -- Line: 338; upvalues: hasDirectivesInSelection (upval), a1 (val), u20 (ref)
                            return hasDirectivesInSelection(a1, a1_2, u20)
                        end
                    )
                or false
                or false
        end
    end

    return v1
end

local function getArgumentMatcher(a1) -- Line: 375; upvalues: Array (val)
    return function(a1_2) -- Line: 376; upvalues: Array (upval), a1 (val)
        return Array.some(
            a1,
            function(a1) -- Line: 377; upvalues: a1_2 (val); types: a1: table
                local v1

                if not a1_2.value
                    or a1_2.value.kind ~= "Variable"
                    or not a1_2.value.name then
                    v1 = false
                else
                    v1 = true

                    if a1.name ~= a1_2.value.name.value then
                        v1 = a1.test and a1.test(a1, a1_2) or false
                    end
                end

                return v1
            end
        )
    end
end

function removeArgumentsFromDocument(a1, a2)
    -- Line: 398
    -- upvalues: Array (val), visit (val), Object (val), REMOVE (val), Boolean (val), getOperationDefinition (val)
    -- upvalues: getFragmentDefinition (val), getFragmentDefinitions (val), isEmpty (val)
    local function u2(a1_2) -- Line: 376; upvalues: Array (upval), a1 (val)
        return Array.some(
            a1,
            function(a1) -- Line: 377; upvalues: a1_2 (val); types: a1: table
                local v1

                if not a1_2.value
                    or a1_2.value.kind ~= "Variable"
                    or not a1_2.value.name then
                    v1 = false
                else
                    v1 = true

                    if a1.name ~= a1_2.value.name.value then
                        v1 = a1.test and a1.test(a1, a1_2) or false
                    end
                end

                return v1
            end
        )
    end

    local v1 = visit(
        a2,
        {
            OperationDefinition = {
                enter = function(a1_2, a2) -- Line: 403; upvalues: Object (upval), Array (upval), a1 (val)
                    local assign = Object.assign
                    local v1 = {}
                    local v2 = a2.variableDefinitions
                        and Array.filter(
                            a2.variableDefinitions,
                            function(a1_2) -- Line: 407; upvalues: Array (upval), a1 (upval)
                                local v1 = a1
                                return not Array.some(
                                    v1,
                                    function(a1) -- Line: 408; upvalues: a1_2 (val)
                                        return a1.name == a1_2.variable.name.value
                                    end
                                )
                            end
                        )
                        or {}
                    v1.variableDefinitions = v2

                    return assign(
                        {},
                        a2,
                        v1
                    )
                end,
            },
            Field = {
                enter = function(a1_2, a2) -- Line: 418; upvalues: Array (upval), a1 (val), u2 (val), REMOVE (upval)
                    if Array.some(
                        a1,
                        function(a1) -- Line: 421
                            return a1.remove
                        end
                    ) then
                        local u7 = 0

                        if a2.arguments then
                            Array.forEach(
                                a2.arguments,
                                function(a1) -- Line: 428; upvalues: u2 (upval), u7 (ref)
                                    if u2(a1) then
                                        u7 = u7 + 1
                                    end
                                end
                            )
                        end

                        if u7 == 1 then
                            return REMOVE
                        end
                    end

                    return nil
                end,
            },
            Argument = {
                enter = function(a1, a2) -- Line: 444; upvalues: Boolean (upval), u2 (val), REMOVE (upval)
                    if Boolean.toJSBoolean(u2(a2)) then
                        return REMOVE
                    end

                    return nil
                end,
            },
        }
    )
    local v2 = getOperationDefinition(v1) or getFragmentDefinition(v1)
    local v3 = getFragmentDefinitions(v1)
    local u23 = {}

    Array.forEach(
        v3,
        function(a1) -- Line: 60; upvalues: u23 (val)
            u23[a1.name.value] = a1
        end
    )

    if Array.every(
        v2.selectionSet.selections,
        function(a1) -- Line: 91; upvalues: isEmpty (upval), u23 (val)
            local v1 = false

            if a1.kind == "FragmentSpread" then
                v1 = isEmpty(u23[a1.name.value], u23)
            end

            return v1
        end,
        nil
    ) then
        return nil
    end

    return v1
end

v1.removeArgumentsFromDocument = removeArgumentsFromDocument

function removeFragmentSpreadFromDocument(a1, a2)
    -- Line: 456
    -- upvalues: Array (val), REMOVE (val), visit (val), getOperationDefinition (val), getFragmentDefinition (val)
    -- upvalues: getFragmentDefinitions (val), isEmpty (val)
    local function enter(a1_2, a2) -- Line: 460; upvalues: Array (upval), a1 (val), REMOVE (upval)
        if Array.some(
            a1,
            function(a1) -- Line: 461; upvalues: a2 (val)
                local v1

                if a1.name == a2.name.value then
                    v1 = true
                else
                    v1 = false
                end

                return v1
            end
        ) then
            return REMOVE
        end

        return nil
    end

    local v1 = visit(
        a2,
        {FragmentSpread = {enter = enter}, FragmentDefinition = {enter = enter}}
    )
    local v2 = getOperationDefinition(v1) or getFragmentDefinition(v1)
    local v3 = getFragmentDefinitions(v1)
    local u19 = {}

    Array.forEach(
        v3,
        function(a1) -- Line: 60; upvalues: u19 (val)
            u19[a1.name.value] = a1
        end
    )

    if Array.every(
        v2.selectionSet.selections,
        function(a1) -- Line: 91; upvalues: isEmpty (upval), u19 (val)
            local v1 = false

            if a1.kind == "FragmentSpread" then
                v1 = isEmpty(u19[a1.name.value], u19)
            end

            return v1
        end,
        nil
    ) then
        return nil
    end

    return v1
end

v1.removeFragmentSpreadFromDocument = removeFragmentSpreadFromDocument

function getAllFragmentSpreadsFromSelectionSet(a1)
    -- Line: 473
    -- upvalues: Array (val), isField (val), isInlineFragment (val), getAllFragmentSpreadsFromSelectionSet (ref)
    local u1 = {}
    Array.forEach(
        a1.selections,
        function(a1)
            -- Line: 475
            -- upvalues: isField (upval), isInlineFragment (upval), Array (upval)
            -- upvalues: getAllFragmentSpreadsFromSelectionSet (upval), u1 (val)
            if not isField(a1) and not isInlineFragment(a1) then
                if a1.kind == "FragmentSpread" then
                    table.insert(u1, a1)
                end

                return
            end

            if a1.selectionSet then
                Array.forEach(
                    getAllFragmentSpreadsFromSelectionSet(a1.selectionSet),
                    function(a1) -- Line: 486; upvalues: u1 (upval)
                        table.insert(u1, a1)
                    end
                )
                return
            end

            if a1.kind == "FragmentSpread" then
                table.insert(u1, a1)
            end
        end
    )

    return u1
end

function v1.buildQueryFromSelectionSet(a1) -- Line: 501; upvalues: getMainDefinition (val), visit (val), Object (val)
    if getMainDefinition(a1).operation == "query" then
        return a1
    end

    return (visit(
        a1,
        {
            OperationDefinition = {
                enter = function(a1, a2) -- Line: 513; upvalues: Object (upval)
                    return Object.assign(
                        {},
                        a2,
                        {operation = "query"}
                    )
                end,
            },
        }
    ))
end

function v1.removeClientSetsFromDocument(a1)
    -- Line: 523
    -- upvalues: checkDocument (val), removeDirectivesFromDocument (val), Boolean (val), visit (val), Array (val)
    -- upvalues: isField (val), REMOVE (val)
    checkDocument(a1)

    local v1 = removeDirectivesFromDocument(
        {
            {
                remove = true,
                test = function(a1, a2) -- Line: 528; types: a1: table
                    return a2.name.value == "client"
                end,
            },
        },
        a1
    )

    if Boolean.toJSBoolean(v1) then
        v1 = visit(
            v1,
            {
                FragmentDefinition = {
                    enter = function(a1, a2)
                        -- Line: 542
                        -- upvalues: Array (upval), isField (upval), Boolean (upval), REMOVE (upval)
                        if a2.selectionSet then
                            local v1 = Array.every(
                                a2.selectionSet.selections,
                                function(a1) -- Line: 544; upvalues: isField (upval)
                                    return isField(a1) and a1.name.value == "__typename"
                                end
                            )

                            if Boolean.toJSBoolean(v1) then
                                return REMOVE
                            end
                        end

                        return nil
                    end,
                },
            }
        )
    end

    return v1
end

return v1