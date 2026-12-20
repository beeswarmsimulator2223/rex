-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.utilities.graphql.fragments
-- Decompile time: 2.65 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Boolean = LuauPolyfill.Boolean
local Object = LuauPolyfill.Object
local v1 = {}

require(Parent.GraphQL)

local invariant = require(Parent_2.jsutils.invariant).invariant
local Error = LuauPolyfill.Error

function v1.getFragmentQueryDocument(a1, a2)
    -- Line: 49
    -- upvalues: Array (val), Error (val), Boolean (val), invariant (val), Object (val)
    -- types: a2: string?
    local value = a2
    local u3 = {}

    Array.forEach(
        a1.definitions,
        function(a1) -- Line: 55; upvalues: Error (upval), Boolean (upval), u3 (val)
            if a1.kind == "OperationDefinition" then
                error(Error.new((("Found a %s operation%s. "):format(tostring(a1.operation), if not Boolean.toJSBoolean(a1.name) then "" else (" named '%s'"):format((tostring(a1.name.value))))) .. "No operations are allowed when using a fragment as a query. Only fragments are allowed."))
            end

            if a1.kind == "FragmentDefinition" then
                table.insert(u3, a1)
            end
        end
    )

    if typeof(value) == "nil" then
        invariant(#u3 == 1, string.format("Found %s fragments. `fragmentName` must be provided when there is not exactly 1 fragment.", (tostring(#u3))))

        value = u3[1].name.value
    end

    return (Object.assign(
        {},
        a1,
        {
            definitions = Array.concat(
                {},
                {
                    {
                        kind = "OperationDefinition",
                        operation = "query",
                        selectionSet = {
                            kind = "SelectionSet",
                            selections = {{kind = "FragmentSpread", name = {kind = "Name", value = value}}},
                        },
                    },
                },
                a1.definitions
            ),
        }
    ))
end

function v1.createFragmentMap(a1) -- Line: 121; upvalues: Array (val)
    local u3 = {}
    Array.forEach(
        if a1 == nil then {} else a1,
        function(a1) -- Line: 124; upvalues: u3 (val)
            u3[a1.name.value] = a1
        end
    )

    return u3
end

function v1.getFragmentFromSelection(a1, a2) -- Line: 131; upvalues: invariant (val); types: a2: table?
    local v1
    local kind = a1.kind

    if kind == "InlineFragment" then
        return a1
    end

    if kind ~= "FragmentSpread" then
        return nil
    end

    invariant(if not a2 then a2 else a2[a1.name.value], ("No fragment named %s."):format(a1.name.value))

    return v1
end

return v1