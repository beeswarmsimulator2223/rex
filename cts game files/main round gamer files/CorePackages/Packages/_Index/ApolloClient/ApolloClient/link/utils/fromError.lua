-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.link.utils.fromError
-- Decompile time: 0.65 ms

local v1 = {}
local Observable = require(script.Parent.Parent.Parent.utilities).Observable

function v1.fromError(a1) -- Line: 17; upvalues: Observable (val)
    return Observable.new(function(a1_2) -- Line: 18; upvalues: a1 (val)
        a1_2:error(a1)
    end)
end

return v1