-- Script path: game:GetService("CorePackages").Packages._Index.RoduxAliases.RoduxAliases.Reducers.AliasesReducer
-- Decompile time: 1.11 ms

local Parent = script.Parent.Parent
local byUserId = require(Parent.Reducers.Aliases.byUserId)

require(Parent.RoduxAliasesTypes)

local u11 = {}

return function(a1) -- Line: 10; upvalues: u11 (val), byUserId (val)
    return function(a1_2, a2) -- Line: 11; upvalues: u11 (upval), byUserId (upval), a1 (val)
        return {byUserId = byUserId(a1)((a1_2 or u11).byUserId, a2)}
    end
end