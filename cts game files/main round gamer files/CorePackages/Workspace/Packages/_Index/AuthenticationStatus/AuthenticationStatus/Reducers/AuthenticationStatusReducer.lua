-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthenticationStatus.AuthenticationStatus.Reducers.AuthenticationStatusReducer
-- Decompile time: 1.11 ms

local AuthenticationStatus = script:FindFirstAncestor("AuthenticationStatus")
local Parent = AuthenticationStatus.Parent
local LoginStatus = require(Parent.RobloxAppEnums).LoginStatus
local SetAuthenticationStatus = require(AuthenticationStatus.Actions.SetAuthenticationStatus)
local Cryo = require(Parent.Cryo)

return function(a1, a2) -- Line: 7; upvalues: LoginStatus (val), SetAuthenticationStatus (val), Cryo (val)
    local v1 = a1 or {status = LoginStatus.UNKNOWN}

    if a2.type == SetAuthenticationStatus.name then
        v1 = Cryo.Dictionary.join(
            v1,
            {status = a2.status}
        )
    end

    return v1
end