-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.selectionSets
-- Decompile time: 0.73 ms

local Parent_2 = script.Parent.Parent
local v1 = {}
local parse = (require(Parent_2.GraphQL)).parse

require(script.Parent.Interfaces)

function v1.parseSelectionSet(a1, a2) -- Line: 17; upvalues: parse (val); types: a1: string
    return parse(a1, a2).definitions[1].selectionSet
end

return v1