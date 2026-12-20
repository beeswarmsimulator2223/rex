-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.validation.rules.NoFragmentCyclesRule
-- Decompile time: 3.61 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Array = (require(Parent.LuauPolyfill)).Array
local GraphQLError = (require(Parent_2.error.GraphQLError)).GraphQLError

return {
    NoFragmentCyclesRule = function(a1) -- Line: 18; upvalues: Array (val), GraphQLError (val)
        local detectCycleRecursive
        local u1 = {}
        local u2 = {}
        local u3 = {}

        function detectCycleRecursive(a1_2)
            -- Line: 31
            -- upvalues: u1 (val), a1 (val), u3 (val), u2 (val), detectCycleRecursive (val), Array (upval)
            -- upvalues: GraphQLError (upval)
            local v1, v2, v3, value_2

            if u1[a1_2.name.value] then
                return
            end

            local value = a1_2.name.value
            u1[value] = true
            local v4 = a1:getFragmentSpreads(a1_2.selectionSet)

            if #v4 == 0 then
                return
            end

            u3[value] = #u2

            for i, v in ipairs(v4) do
                value_2 = v.name.value
                v3 = u3[value_2]

                table.insert(u2, v)

                if v3 ~= nil then
                    v1 = Array.slice(u2, v3 + 1)
                    v2 = table.concat(
                        Array.map(
                            Array.slice(v1, 1, #v1),
                            function(a1) -- Line: 61
                                return "\"" .. a1.name.value .. "\""
                            end
                        ),
                        ", "
                    )

                    a1:reportError((GraphQLError.new((("Cannot spread fragment \"%s\" within itself"):format(value_2)) .. (not (v2 == "") and (" via %s."):format(v2) or "."), v1)))
                else
                    v1 = a1:getFragment(value_2)

                    if v1 then
                        detectCycleRecursive(v1)
                    end
                end

                table.remove(u2)
            end

            u3[value] = nil
        end

        return {
            OperationDefinition = function() -- Line: 82
                return false
            end,
            FragmentDefinition = function(a1, a2) -- Line: 85; upvalues: detectCycleRecursive (val)
                detectCycleRecursive(a2)
                return false
            end,
        }
    end,
}