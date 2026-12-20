-- Script path: game:GetService("CorePackages").Packages._Index.RoduxNetworking.RoduxNetworking.NetworkStatus
-- Decompile time: 0.73 ms

return function(a1) -- Line: 1
    return {
        getStatus = require(script.getStatus)(a1),
        setStatus = require(script.setStatus)(a1),
        installReducer = require(script.installReducer)(a1),
        Enum = {Status = require(script.EnumNetworkStatus)},
    }
end