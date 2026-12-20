-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.concatAST
-- Decompile time: 0.77 ms

local Parent_3 = script.Parent.Parent.Parent
local Array = (require(Parent_3.LuauPolyfill)).Array

require(script.Parent.Parent.language.ast)

function concatAST(a1) -- Line: 23; upvalues: Array (val)
    local v1 = {}

    for i, v in ipairs(a1) do
        v1 = Array.concat(v1, v.definitions)
    end

    return {kind = "Document", definitions = v1}
end

return {concatAST = concatAST}