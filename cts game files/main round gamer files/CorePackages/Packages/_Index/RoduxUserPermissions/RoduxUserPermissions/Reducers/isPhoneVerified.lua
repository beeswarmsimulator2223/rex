-- Script path: game:GetService("CorePackages").Packages._Index.RoduxUserPermissions.RoduxUserPermissions.Reducers.isPhoneVerified
-- Decompile time: 0.65 ms

local Parent = script.Parent.Parent.Parent
local Rodux = require(Parent.Rodux)

return function(a1) -- Line: 7; upvalues: Rodux (val)
    local networkingAccountInformation = a1.networkingAccountInformation
    local createReducer = Rodux.createReducer
    local v1 = {}

    v1[networkingAccountInformation.GetPhoneInformation.Succeeded.name] = function(a1, a2) -- Line: 11
        return a2.responseBody and a2.responseBody.isVerified
    end

    return createReducer(false, v1)
end