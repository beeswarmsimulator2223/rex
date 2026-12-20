-- Script path: game:GetService("CorePackages").Packages._Index.RoduxNetworking.RoduxNetworking.makeActionCreator
-- Decompile time: 2.13 ms

local Action = require(script.Parent.Action)
return function(a1) -- Line: 5; upvalues: Action (val)
    local Name = if type(a1) ~= "string" then a1.Name else a1
    return {
        Succeeded = Action(
            Name .. "_Succeeded",
            function(a1, a2, a3, a4, a5) -- Line: 14
                local v1 = {ids = a1, responseBody = a2, namedIds = a3}
                v1.postBody = a4 and a4.postBody or nil
                v1.queryArgs = a4 and a4.queryArgs
                v1.additionalData = a5

                return v1
            end
        ),
        Failed = Action(
            Name .. "_Failed",
            function(a1, a2, a3, a4, a5) -- Line: 24
                local v1 = {ids = a1, error = a2, namedIds = a3}
                v1.postBody = a4 and a4.postBody or nil
                v1.queryArgs = a4 and a4.queryArgs or nil
                v1.additionalData = a5

                return v1
            end
        ),
    }
end