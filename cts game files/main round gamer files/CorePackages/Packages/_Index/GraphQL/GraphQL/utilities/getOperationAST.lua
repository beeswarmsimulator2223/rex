-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.utilities.getOperationAST
-- Decompile time: 1.25 ms

require(script.Parent.Parent.language.ast)

local Kind = require(script.Parent.Parent.language.kinds).Kind

return {
    getOperationAST = function(a1, a2) -- Line: 21; upvalues: Kind (val); types: a2: string?
        local v1 = nil

        for k, v in pairs(a1.definitions) do
            if v.kind == Kind.OPERATION_DEFINITION then
                if a2 == nil then
                    if v1 then
                        return nil
                    end

                    v1 = v
                elseif v.name and v.name.value == a2 then
                    return v
                end
            end
        end

        return v1
    end,
}