-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthenticationStatus.AuthenticationStatus.Stores.GetAuthenticationStatusStore.createAuthenticationStatusStore
-- Decompile time: 0.99 ms

local Parent = script:FindFirstAncestor("AuthenticationStatus").Parent
local Signals = require(Parent.Signals)
local UNKNOWN = (require(Parent.RobloxAppEnums)).LoginStatus.UNKNOWN

return function() -- Line: 9; upvalues: Signals (val), UNKNOWN (val)
    local v1, u4 = Signals.createSignal(UNKNOWN)
    return {
        getStatus = v1,
        setAuthenticationStatus = function(a1) -- Line: 12; upvalues: u4 (val)
            u4(a1)
        end,
        reset = function() -- Line: 16; upvalues: u4 (val), UNKNOWN (upval)
            u4(UNKNOWN)
        end,
    }
end