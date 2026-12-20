-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ApolloLocalState.ApolloLocalState.typePolicies.utils.mergeListsWithoutDuplicates
-- Decompile time: 1.13 ms

local Parent = (script:FindFirstAncestor("ApolloLocalState")).Parent
local Cryo = require(Parent.Cryo)

return function(a1, a2, a3) -- Line: 5; upvalues: Cryo (val); types: a1: table?, a2: table?, a3: string?
    if a2 and #a2 ~= 0 then
        if a1 and #a1 ~= 0 then
            local u14 = Cryo.List.toSet(
                Cryo.List.map(
                    a1,
                    function(a1) -- Line: 13; upvalues: a3 (val)
                        if a3 then
                            return a1[a3]
                        end

                        return a1
                    end
                )
            )
            return Cryo.List.join(
                table.clone(a1),
                (Cryo.List.filter(
                    a2,
                    function(a1) -- Line: 18; upvalues: a3 (val), u14 (val)
                        return not u14[if not a3 then a1 else a1[a3]]
                    end
                ))
            )
        end

        return a2
    end

    return a1
end