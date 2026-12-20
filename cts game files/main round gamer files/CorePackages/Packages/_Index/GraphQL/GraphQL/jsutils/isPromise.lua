-- Script path: game:GetService("CorePackages").Packages._Index.GraphQL.GraphQL.jsutils.isPromise
-- Decompile time: 0.37 ms

local Parent_2 = script.Parent.Parent.Parent
local Promise = require(Parent_2.Promise)

return {
    isPromise = function(a1) -- Line: 17; upvalues: Promise (val)
        return Promise.is(a1)
    end,
}